import 'dart:async';
import 'dart:io';

import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:video_player/video_player.dart';

import '../l10n/generated/app_localizations.dart';
import '../services/app_activity_service.dart';

enum _EditorAction { save, share, repost }

enum _EditorTool { trim, filters, text }

enum _TextTool { caption, font, size, color }

enum _EditorFilter {
  original(null),
  warm(
    ColorFilter.matrix([
      1.10,
      0,
      0,
      0,
      0,
      0,
      1,
      0,
      0,
      0,
      0,
      0,
      0.85,
      0,
      0,
      0,
      0,
      0,
      1,
      0,
    ]),
  ),
  monochrome(
    ColorFilter.matrix([
      0.213,
      0.715,
      0.072,
      0,
      0,
      0.213,
      0.715,
      0.072,
      0,
      0,
      0.213,
      0.715,
      0.072,
      0,
      0,
      0,
      0,
      0,
      1,
      0,
    ]),
  ),
  cool(
    ColorFilter.matrix([
      0.90, 0, 0, 0, 0,
      0, 1.00, 0, 0, 0,
      0, 0, 1.16, 0, 0,
      0, 0, 0, 1, 0,
    ]),
  ),
  rose(
    ColorFilter.matrix([
      1.12, 0, 0, 0, 0,
      0, 0.91, 0, 0, 0,
      0, 0, 1.04, 0, 0,
      0, 0, 0, 1, 0,
    ]),
  ),
  dusk(
    ColorFilter.matrix([
      0.86, 0, 0, 0, 0,
      0, 0.80, 0, 0, 0,
      0, 0, 0.94, 0, 0,
      0, 0, 0, 1, 0,
    ]),
  );

  const _EditorFilter(this.effect);

  final ColorFilter? effect;

  Widget wrap(Widget child) {
    final filter = effect;
    return filter == null
        ? child
        : ColorFiltered(colorFilter: filter, child: child);
  }
}

enum _CaptionFont {
  classic('sans-serif'),
  serif('serif'),
  mono('monospace'),
  condensed('sans-serif-condensed'),
  light('sans-serif-light'),
  script('cursive');

  const _CaptionFont(this.family);

  final String family;
}

typedef _EditSettings = ({
  int startMs,
  int endMs,
  _EditorFilter filter,
  String caption,
  _CaptionFont font,
  Color color,
  bool bold,
  double captionSize,
  Alignment captionAlignment,
  bool muted,
});

class StatusVideoEditor extends StatefulWidget {
  const StatusVideoEditor({super.key, required this.filePath, this.onNewSave,});

  final String filePath;
  final VoidCallback? onNewSave;

  @override
  State<StatusVideoEditor> createState() => _StatusVideoEditorState();
}

class _StatusVideoEditorState extends State<StatusVideoEditor> {
  static const _channel = MethodChannel('com.iszyman.statusly/status');
  static const _background = Color(0xFF0B0F14);
  static const _panel = Color(0xFF191E24);
  static const _button = Color(0xFF252A30);
  static const _mint = Color(0xFF79F5A8);

  static const _white = Color(0xFFFFFFFF);
  static const _yellow = Color(0xFFFFDF57);
  static const _blue = Color(0xFF66CCF5);

  static const _baseColors = [_white, _mint, _yellow, _blue];
  static const _palette = [
    ..._baseColors,
    Color(0xFFFF7979),
    Color(0xFFFFA552),
    Color(0xFFF58BC1),
    Color(0xFFC2A4FF),
    Color(0xFFA6E85B),
    Color(0xFF58E0DB),
    Color(0xFFF5D7B8),
    Color(0xFF111111),
  ];

  late final VideoPlayerController _player;
  final _captionController = TextEditingController();
  final _captionFocus = FocusNode();

  RangeValues? _range;
  Uint8List? _filterFrame;
  _EditSettings? _exportedSettings;
  String? _exportPath;
  Timer? _audioNoticeTimer;

  _EditorTool _tool = _EditorTool.trim;
  _TextTool _textTool = _TextTool.caption;
  _EditorFilter _filter = _EditorFilter.original;
  _CaptionFont _font = _CaptionFont.classic;
  Color _captionColor = _white;
  Alignment _captionAlignment = Alignment.center;
  double _captionSize = 22;
  bool _captionBold = false;
  int? _captionDragPointer;

  bool _muted = false;
  bool _showAudioNotice = false;
  bool _previewing = false;
  bool _changingPlayback = false;
  bool _changingAudio = false;
  bool _exporting = false;
  bool _failed = false;
  bool _requestedFilterFrame = false;

  bool get _busy => _changingPlayback || _changingAudio || _exporting;
  String get _caption => _captionController.text.trim();

  @override
  void initState() {
    super.initState();
    AppActivityService.instance.recordEditorActivity('editor_opened');
    _player = VideoPlayerController.file(File(widget.filePath));
    _player.addListener(_checkPlayback);
    unawaited(_initialize());
  }

  Future<void> _initialize() async {
    try {
      await _player.initialize();
      if (!mounted) return;

      final duration = _player.value.duration.inMilliseconds;
      if (duration <= 0) throw StateError('Empty video');

      setState(() => _range = RangeValues(0, duration.toDouble()));
    } catch (error) {
      debugPrint('Statusly editor initialization failed: $error');
      if (mounted) setState(() => _failed = true);
    }
  }

  void _checkPlayback() {
    final range = _range;
    if (!_previewing || range == null) return;

    final value = _player.value;
    if (!value.isCompleted &&
        value.position.inMilliseconds < range.end.round()) {
      return;
    }

    setState(() => _previewing = false);
    unawaited(_pauseAtEnd());
  }

  Future<void> _pauseAtEnd() async {
    try {
      await _player.pause();
    } catch (error) {
      debugPrint('Statusly could not pause trim preview: $error');
    }
  }

  Future<void> _togglePreview() async {
    final range = _range;
    if (_busy || range == null) return;

    final wasPlaying = _previewing;
    setState(() {
      _changingPlayback = true;
      _previewing = false;
    });

    try {
      await _player.pause();
      if (wasPlaying || !mounted) return;

      await _player.seekTo(Duration(milliseconds: range.start.round()));
      if (!mounted) return;

      setState(() => _previewing = true);
      await _player.play();
    } catch (error) {
      debugPrint('Statusly trim preview failed: $error');
      if (!mounted) return;

      setState(() => _previewing = false);
      _showMessage(AppLocalizations.of(context)!.videoEditorError);
    } finally {
      if (mounted) setState(() => _changingPlayback = false);
    }
  }

  Future<void> _toggleMute() async {
    if (_busy) return;

    final nextMuted = !_muted;
    setState(() => _changingAudio = true);

    try {
      await _player.setVolume(nextMuted ? 0.0 : 1.0);
      if (!mounted) return;

      _audioNoticeTimer?.cancel();
      setState(() {
        _muted = nextMuted;
        _showAudioNotice = true;
      });

      _audioNoticeTimer = Timer(const Duration(milliseconds: 1500), () {
        if (mounted) setState(() => _showAudioNotice = false);
      });
    } catch (error) {
      debugPrint('Statusly editor volume change failed: $error');
      if (mounted) {
        _showMessage(AppLocalizations.of(context)!.videoEditorError);
      }
    } finally {
      if (mounted) setState(() => _changingAudio = false);
    }
  }

  void _selectTool(_EditorTool tool) {
    if (tool != _EditorTool.text) _captionFocus.unfocus();

    setState(() {
      _tool = tool;
      _captionDragPointer = null;
    });

    if (tool == _EditorTool.filters && !_requestedFilterFrame) {
      _requestedFilterFrame = true;
      unawaited(_loadFilterFrame());
    }
  }

  void _selectTextTool(_TextTool tool) {
    if (tool != _TextTool.caption) {
      _captionFocus.unfocus();
    }

    setState(() => _textTool = tool);
  }

  Future<void> _loadFilterFrame() async {
    try {
      final frame = await _channel.invokeMethod<Uint8List>(
        'getStatusEditorFrame',
        {'filePath': widget.filePath, 'positionMs': _range?.start.round() ?? 0},
      );

      if (mounted && frame != null && frame.isNotEmpty) {
        setState(() => _filterFrame = frame);
      }
    } catch (error) {
      debugPrint('Statusly filter thumbnail unavailable: $error');
    }
  }

  void _showMessage(String message) {
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(SnackBar(content: Text(message)));
  }

  Future<String> _getExport(_EditSettings settings) async {
    final cachedPath = _exportPath;

    if (_exportedSettings == settings &&
        cachedPath != null &&
        await File(cachedPath).exists()) {
      return cachedPath;
    }

    final path = await _channel.invokeMethod<String>('exportStatusTrim', {
      'filePath': widget.filePath,
      'startMs': settings.startMs,
      'endMs': settings.endMs,
      'filter': settings.filter.name,
      'caption': settings.caption,
      'captionFont': settings.font.name,
      'captionColor': settings.color.toARGB32(),
      'captionBold': settings.bold,
      'captionSize': settings.captionSize,
      'captionX': settings.captionAlignment.x,
      'captionY': settings.captionAlignment.y,
      'muted': settings.muted,
    });

    if (path == null || path.isEmpty) {
      throw StateError('Missing edited video');
    }

    _exportedSettings = settings;
    _exportPath = path;
    _exportPath = path;
    AppActivityService.instance.recordEditorActivity('editor_exported');
    return path;
  }

  Future<void> _run(_EditorAction action) async {
    final range = _range;
    if (_busy || range == null || range.end.round() <= range.start.round()) {
      return;
    }

    final l10n = AppLocalizations.of(context)!;
    final settings = (
      startMs: range.start.round(),
      endMs: range.end.round(),
      filter: _filter,
      caption: _caption,
      font: _font,
      color: _captionColor,
      bold: _captionBold,
      captionSize: _captionSize,
      captionAlignment: _captionAlignment,
      muted: _muted,
    );

    _captionFocus.unfocus();

    setState(() {
      _exporting = true;
      _previewing = false;
      _captionDragPointer = null;
    });

    try {
      await _player.pause();
      final path = await _getExport(settings);
      if (!mounted) return;

      final uri = await _channel.invokeMethod<String>('getStatusEditUri', {
        'filePath': path,
      });

      if (uri == null || uri.isEmpty) {
        throw StateError('Missing edited video URI');
      }
      if (!mounted) return;

      final media = {
        'uri': uri,
        'name': File(path).uri.pathSegments.last,
        'mimeType': 'video/mp4',
      };

      switch (action) {
        case _EditorAction.save:
          final result = await _channel.invokeMapMethod<String, dynamic>(
            'saveStatus',
            media,
          );

          if (result == null || result['uri'] == null) {
            throw StateError('Missing saved video URI');
          }

          if (result['alreadySaved'] != true) {
            AppActivityService.instance.recordEditorActivity('editor_saved');

            if (mounted) {
              widget.onNewSave?.call();
            }
          }

          if (mounted) {
            _showMessage(
              result['alreadySaved'] == true
                  ? l10n.alreadySavedToGallery
                  : l10n.folderStatusSaved,
            );
          }

        case _EditorAction.share:
          final shareOpened = await _channel.invokeMethod<bool>('shareStatus', media);

          if (shareOpened == true) {
            AppActivityService.instance.recordEditorActivity('editor_share_opened');
          }

        case _EditorAction.repost:
          final repostOpened = await _channel.invokeMethod<bool>('repostStatus', media);

          if (repostOpened == true) {
            AppActivityService.instance.recordEditorActivity('editor_repost_opened');
          }
      }
    } catch (error) {
      debugPrint('Statusly editor export/action failed: $error');
      if (mounted) _showMessage(l10n.videoEditorError);
    } finally {
      if (mounted) setState(() => _exporting = false);
    }
  }

  String _time(double milliseconds) {
    final seconds = milliseconds.round() ~/ 1000;
    return '${seconds ~/ 60}:${(seconds % 60).toString().padLeft(2, '0')}';
  }

  String _filterLabel(AppLocalizations l10n, _EditorFilter filter) {
    return switch (filter) {
      _EditorFilter.original => l10n.videoEditorOriginal,
      _EditorFilter.warm => l10n.videoEditorWarm,
      _EditorFilter.monochrome => l10n.videoEditorMonochrome,
      _EditorFilter.cool => l10n.videoEditorFilterCool,
      _EditorFilter.rose => l10n.videoEditorFilterRose,
      _EditorFilter.dusk => l10n.videoEditorFilterDusk,
    };
  }

  String _fontLabel(AppLocalizations l10n, _CaptionFont font) {
    return switch (font) {
      _CaptionFont.classic => l10n.videoEditorClassic,
      _CaptionFont.serif => l10n.videoEditorSerif,
      _CaptionFont.mono => l10n.videoEditorMono,
      _CaptionFont.condensed => l10n.videoEditorCondensed,
      _CaptionFont.light => l10n.videoEditorLight,
      _CaptionFont.script => l10n.videoEditorScript,
    };
  }

  String _colorLabel(AppLocalizations l10n, Color color) {
    return switch (color.toARGB32()) {
      0xFFFFFFFF => l10n.videoEditorWhite,
      0xFF79F5A8 => l10n.videoEditorMint,
      0xFFFFDF57 => l10n.videoEditorYellow,
      0xFF66CCF5 => l10n.videoEditorBlue,
      0xFFFF7979 => l10n.videoEditorCoral,
      _ =>
        '#${(color.toARGB32() & 0xFFFFFF).toRadixString(16).padLeft(6, '0').toUpperCase()}',
    };
  }

  Widget _captionOverlay() {
    return LayoutBuilder(
      builder: (context, constraints) {
        const inset = 4.0;
        final width = constraints.maxWidth - inset * 2;
        final height = constraints.maxHeight - inset * 2;

        if (width <= 0 || height <= 0) {
          return const SizedBox.shrink();
        }

        final caption = FittedBox(
          fit: BoxFit.scaleDown,
          child: DecoratedBox(
            decoration: BoxDecoration(
              color: Colors.black54,
              borderRadius: BorderRadius.circular(8),
            ),
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 9, vertical: 4),
              child: Text(
                _caption,
                maxLines: 1,
                style: TextStyle(
                  color: _captionColor,
                  fontFamily: _font.family,
                  fontSize: _captionSize,
                  fontWeight: _captionBold
                      ? FontWeight.bold
                      : FontWeight.normal,
                ),
              ),
            ),
          ),
        );

        void endDrag(PointerEvent event) {
          if (_captionDragPointer == event.pointer) {
            _captionDragPointer = null;
          }
        }

        final canDrag = _tool == _EditorTool.text && !_busy;

        return Padding(
          padding: const EdgeInsets.all(inset),
          child: Align(
            alignment: _captionAlignment,
            child: canDrag
                ? Listener(
                    behavior: HitTestBehavior.opaque,
                    onPointerDown: (event) {
                      _captionDragPointer ??= event.pointer;
                    },
                    onPointerMove: (event) {
                      if (_captionDragPointer != event.pointer) return;

                      final x =
                          _captionAlignment.x + 2 * event.delta.dx / width;
                      final y =
                          _captionAlignment.y + 2 * event.delta.dy / height;

                      setState(() {
                        _captionAlignment = Alignment(
                          x.clamp(-1.0, 1.0).toDouble(),
                          y.clamp(-1.0, 1.0).toDouble(),
                        );
                      });
                    },
                    onPointerUp: endDrag,
                    onPointerCancel: endDrag,
                    child: RawGestureDetector(
                      behavior: HitTestBehavior.opaque,
                      gestures: {
                        EagerGestureRecognizer:
                            GestureRecognizerFactoryWithHandlers<
                              EagerGestureRecognizer
                            >(EagerGestureRecognizer.new, (_) {}),
                      },
                      child: caption,
                    ),
                  )
                : caption,
          ),
        );
      },
    );
  }

  Widget _videoButton({
    required String tooltip,
    required IconData icon,
    required VoidCallback onPressed,
  }) {
    return IconButton(
      tooltip: tooltip,
      onPressed: _busy ? null : onPressed,
      style: IconButton.styleFrom(
        backgroundColor: Colors.black54,
        foregroundColor: Colors.white,
      ),
      icon: Icon(icon),
    );
  }

  Widget _buildVideo(AppLocalizations l10n, {required bool keyboardOpen}) {
    final audioIcon = _muted
        ? Icons.volume_off_rounded
        : Icons.volume_up_rounded;

    return ClipRRect(
      borderRadius: BorderRadius.circular(18),
      child: ColoredBox(
        color: Colors.black,
        child: Stack(
          fit: StackFit.expand,
          children: [
            Center(
              child: AspectRatio(
                aspectRatio: _player.value.aspectRatio,
                child: Stack(
                  fit: StackFit.expand,
                  children: [
                    _filter.wrap(VideoPlayer(_player)),
                    if (_caption.isNotEmpty) _captionOverlay(),
                  ],
                ),
              ),
            ),
            if (!keyboardOpen) ...[
              Positioned(
                bottom: 6,
                left: 0,
                right: 0,
                child: Center(
                  child: _videoButton(
                    tooltip: _previewing
                        ? l10n.videoEditorPause
                        : l10n.videoEditorPreview,
                    icon: _previewing
                        ? Icons.pause_rounded
                        : Icons.play_arrow_rounded,
                    onPressed: _togglePreview,
                  ),
                ),
              ),
              PositionedDirectional(
                bottom: 6,
                end: 8,
                child: _videoButton(
                  tooltip: _muted
                      ? l10n.videoEditorUnmute
                      : l10n.videoEditorMute,
                  icon: audioIcon,
                  onPressed: _toggleMute,
                ),
              ),
            ],
            if (_showAudioNotice)
              Positioned(
                top: 8,
                left: 8,
                right: 8,
                child: IgnorePointer(
                  child: Center(
                    child: Semantics(
                      liveRegion: true,
                      child: DecoratedBox(
                        decoration: BoxDecoration(
                          color: const Color(0xE6191E24),
                          borderRadius: BorderRadius.circular(24),
                        ),
                        child: Padding(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 12,
                            vertical: 7,
                          ),
                          child: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Icon(audioIcon, size: 16, color: Colors.white),
                              const SizedBox(width: 7),
                              Flexible(
                                child: Text(
                                  _muted
                                      ? l10n.videoEditorMuted
                                      : l10n.videoEditorSoundRestored,
                                  style: const TextStyle(color: Colors.white),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }

  Widget _toolButton({
    required String label,
    required bool selected,
    required VoidCallback onPressed,
    IconData? icon,
  }) {
    return Expanded(
      child: Semantics(
        selected: selected,
        child: TextButton(
          onPressed: _busy ? null : onPressed,
          style: TextButton.styleFrom(
            minimumSize: const Size(0, 44),
            padding: const EdgeInsets.symmetric(horizontal: 2, vertical: 6),
            backgroundColor: selected ? _mint : null,
            foregroundColor: selected ? _background : Colors.white,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12),
            ),
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              if (icon != null) ...[
                Icon(icon, size: 19),
                const SizedBox(height: 3),
              ],
              Text(
                label,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                textAlign: TextAlign.center,
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _toolRow(List<Widget> children) {
    return DecoratedBox(
      decoration: BoxDecoration(
        color: _panel,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Padding(
        padding: const EdgeInsets.all(4),
        child: Row(children: children),
      ),
    );
  }

  Widget _buildMainTools(AppLocalizations l10n) {
    return _toolRow([
      _toolButton(
        label: l10n.videoEditorTrim,
        selected: _tool == _EditorTool.trim,
        icon: Icons.content_cut_rounded,
        onPressed: () => _selectTool(_EditorTool.trim),
      ),
      _toolButton(
        label: l10n.videoEditorFilters,
        selected: _tool == _EditorTool.filters,
        icon: Icons.filter_vintage_outlined,
        onPressed: () => _selectTool(_EditorTool.filters),
      ),
      _toolButton(
        label: l10n.videoEditorText,
        selected: _tool == _EditorTool.text,
        icon: Icons.title_rounded,
        onPressed: () => _selectTool(_EditorTool.text),
      ),
    ]);
  }

  Widget _buildTextTools(AppLocalizations l10n) {
    final labels = {
      _TextTool.caption: l10n.videoEditorAddText,
      _TextTool.font: l10n.videoEditorFont,
      _TextTool.size: l10n.videoEditorSize,
      _TextTool.color: l10n.videoEditorColor,
    };

    return _toolRow([
      for (final entry in labels.entries)
        _toolButton(
          label: entry.value,
          selected: _textTool == entry.key,
          onPressed: () => _selectTextTool(entry.key),
        ),
    ]);
  }

  Widget _buildTrim(RangeValues range) {
    return RangeSlider(
      values: range,
      max: _player.value.duration.inMilliseconds.toDouble(),
      activeColor: _mint,
      inactiveColor: _button,
      labels: RangeLabels(_time(range.start), _time(range.end)),
      onChanged: _busy || _previewing
          ? null
          : (value) {
              if (value.end.round() > value.start.round()) {
                setState(() => _range = value);
              }
            },
    );
  }

  Widget _buildFilters(AppLocalizations l10n) {
    final frame = _filterFrame;

    return ListView.separated(
      key: const PageStorageKey('status-editor-filter-strip'),
      scrollDirection: Axis.horizontal,
      padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 5),
      itemCount: _EditorFilter.values.length,
      separatorBuilder: (_, _) => const SizedBox(width: 8),
      itemBuilder: (context, index) {
        final filter = _EditorFilter.values[index];
        final selected = _filter == filter;
        final label = _filterLabel(l10n, filter);

        return SizedBox(
          width: 76,
          child: Semantics(
            selected: selected,
            child: TextButton(
              onPressed: _busy
                  ? null
                  : () => setState(() => _filter = filter),
              style: TextButton.styleFrom(
                padding: EdgeInsets.zero,
                foregroundColor: selected ? _mint : Colors.white,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(8),
                ),
              ),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Container(
                    height: 44,
                    width: double.infinity,
                    clipBehavior: Clip.antiAlias,
                    decoration: BoxDecoration(
                      color: _button,
                      borderRadius: BorderRadius.circular(8),
                      border: Border.all(
                        color: selected ? _mint : Colors.transparent,
                        width: 2,
                      ),
                    ),
                    child: frame == null
                        ? const Icon(Icons.image_outlined, size: 19)
                        : filter.wrap(
                      Image.memory(
                        frame,
                        fit: BoxFit.cover,
                        excludeFromSemantics: true,
                      ),
                    ),
                  ),
                  const SizedBox(height: 3),
                  Flexible(
                    child: Text(
                      label,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(fontSize: 12),
                    ),
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }

  Widget _buildCaptionField(AppLocalizations l10n) {
    return Row(
      children: [
        Expanded(
          child: TextField(
            controller: _captionController,
            focusNode: _captionFocus,
            enabled: !_busy,
            maxLength: 20,
            maxLengthEnforcement: MaxLengthEnforcement.enforced,
            textInputAction: TextInputAction.done,
            style: const TextStyle(color: Colors.white),
            decoration: InputDecoration(
              hintText: l10n.videoEditorCaptionHint,
              counterText: '',
              isDense: true,
              filled: true,
              fillColor: _button,
              border: const OutlineInputBorder(),
            ),
            onChanged: (_) => setState(() {}),
            onSubmitted: (_) => _captionFocus.unfocus(),
          ),
        ),
        IconButton(
          tooltip: MaterialLocalizations.of(context).okButtonLabel,
          onPressed: _busy ? null : _captionFocus.unfocus,
          icon: const Icon(Icons.check_rounded, color: _mint),
        ),
      ],
    );
  }

  Widget _buildFonts(AppLocalizations l10n) {
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      padding: const EdgeInsets.symmetric(horizontal: 6),
      child: Row(
        children: [
          for (final font in _CaptionFont.values)
            Padding(
              padding: const EdgeInsetsDirectional.only(end: 6),
              child: ChoiceChip(
                label: Text(
                  _fontLabel(l10n, font),
                  style: TextStyle(
                    fontFamily: font.family,
                    color: _font == font ? _background : Colors.white,
                  ),
                ),
                selected: _font == font,
                showCheckmark: false,
                selectedColor: _mint,
                backgroundColor: _button,
                onSelected: _busy
                    ? null
                    : (_) => setState(() => _font = font),
              ),
            ),
          FilterChip(
            avatar: Icon(
              Icons.format_bold_rounded,
              size: 18,
              color: _captionBold ? _background : Colors.white,
            ),
            label: Text(
              l10n.videoEditorBold,
              style: TextStyle(
                color: _captionBold ? _background : Colors.white,
              ),
            ),
            selected: _captionBold,
            showCheckmark: false,
            selectedColor: _mint,
            backgroundColor: _button,
            onSelected: _busy
                ? null
                : (value) => setState(() => _captionBold = value),
          ),
        ],
      ),
    );
  }

  Widget _swatch(Color color, {bool selected = false}) {
    return Container(
      width: 22,
      height: 22,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        color: color,
        border: Border.all(
          color: selected ? Colors.white : Colors.white38,
          width: selected ? 2 : 1,
        ),
      ),
      child: selected
          ? Icon(
              Icons.check_rounded,
              size: 15,
              color: color.computeLuminance() > 0.5
                  ? Colors.black
                  : Colors.white,
            )
          : null,
    );
  }

  Widget _buildColors(AppLocalizations l10n) {
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      padding: const EdgeInsets.symmetric(horizontal: 6),
      child: Row(
        children: [
          for (final color in _palette)
            Semantics(
              selected: _captionColor == color,
              child: IconButton(
                tooltip: _colorLabel(l10n, color),
                onPressed: _busy
                    ? null
                    : () => setState(() => _captionColor = color),
                icon: _swatch(
                  color,
                  selected: _captionColor == color,
                ),
              ),
            ),
        ],
      ),
    );
  }

  Widget _buildSize(AppLocalizations l10n) {
    return Row(
      children: [
        Expanded(
          child: Slider(
            value: _captionSize,
            min: 14,
            max: 48,
            divisions: 34,
            activeColor: _mint,
            inactiveColor: _button,
            label: '${_captionSize.round()}',
            semanticFormatterCallback: (value) =>
                '${l10n.videoEditorSize}: ${value.round()}',
            onChanged: _busy
                ? null
                : (value) => setState(() => _captionSize = value),
          ),
        ),
        SizedBox(
          width: 30,
          child: Text(
            '${_captionSize.round()}',
            style: const TextStyle(color: Colors.white),
          ),
        ),
      ],
    );
  }

  Widget _buildPanel(AppLocalizations l10n, RangeValues range) {
    final controls = switch (_tool) {
      _EditorTool.trim => _buildTrim(range),
      _EditorTool.filters => _buildFilters(l10n),
      _EditorTool.text => switch (_textTool) {
        _TextTool.caption => _buildCaptionField(l10n),
        _TextTool.font => _buildFonts(l10n),
        _TextTool.size => _buildSize(l10n),
        _TextTool.color => _buildColors(l10n),
      },
    };

    return SizedBox(
      key: const ValueKey('status-editor-control-panel'),
      height: _tool == _EditorTool.filters ? 78 : 60,
      child: DecoratedBox(
        decoration: BoxDecoration(
          color: _panel,
          borderRadius: BorderRadius.circular(14),
        ),
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 6),
          child: Center(child: controls),
        ),
      ),
    );
  }

  Widget _buildActions(AppLocalizations l10n) {
    return Row(
      children: [
        Expanded(
          child: FilledButton.icon(
            onPressed: _busy ? null : () => _run(_EditorAction.save),
            style: FilledButton.styleFrom(
              backgroundColor: _mint,
              foregroundColor: _background,
              minimumSize: const Size(0, 48),
            ),
            icon: const Icon(Icons.download_rounded),
            label: Text(l10n.videoEditorSave),
          ),
        ),
        const SizedBox(width: 8),
        Material(
          color: _button,
          shape: const CircleBorder(),
          child: SizedBox.square(
            dimension: 48,
            child: PopupMenuButton<_EditorAction>(
              enabled: !_busy,
              tooltip: l10n.videoEditorShareOptions,
              icon: const Icon(Icons.ios_share_rounded, size: 20),
              onSelected: (action) => unawaited(_run(action)),
              itemBuilder: (_) => [
                PopupMenuItem(
                  value: _EditorAction.share,
                  child: Row(
                    children: [
                      const Icon(Icons.ios_share_rounded),
                      const SizedBox(width: 12),
                      Text(l10n.share),
                    ],
                  ),
                ),
                PopupMenuItem(
                  value: _EditorAction.repost,
                  child: Row(
                    children: [
                      const Icon(Icons.repeat_rounded),
                      const SizedBox(width: 12),
                      Text(l10n.repost),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildEditor(AppLocalizations l10n, RangeValues range) {
    final keyboardOpen = MediaQuery.viewInsetsOf(context).bottom > 0;

    return Stack(
      fit: StackFit.expand,
      children: [
        Padding(
          padding: const EdgeInsets.fromLTRB(12, 4, 12, 8),
          child: Column(
            children: [
              Expanded(
                child: _buildVideo(l10n, keyboardOpen: keyboardOpen),
              ),

              // Keep this slot in the Column while the keyboard is open.
              keyboardOpen
                  ? const SizedBox.shrink()
                  : Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  const SizedBox(height: 5),
                  Text(
                    '${_time(range.start)} – ${_time(range.end)}',
                    style: const TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  const SizedBox(height: 6),
                  _buildMainTools(l10n),
                  if (_tool == _EditorTool.text) ...[
                    const SizedBox(height: 5),
                    _buildTextTools(l10n),
                  ],
                ],
              ),

              const SizedBox(height: 6),
              _buildPanel(l10n, range),

              keyboardOpen
                  ? const SizedBox.shrink()
                  : Padding(
                padding: const EdgeInsets.only(top: 6),
                child: _buildActions(l10n),
              ),
            ],
          ),
        ),

        if (_exporting) ...[
          const ModalBarrier(
            dismissible: false,
            color: Colors.black54,
          ),
          Center(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Card(
                color: _panel,
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      const SizedBox.square(
                        dimension: 22,
                        child: CircularProgressIndicator(
                          color: _mint,
                          strokeWidth: 2.5,
                        ),
                      ),
                      const SizedBox(width: 12),
                      Flexible(child: Text(l10n.videoEditorPreparing)),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ],
      ],
    );
  }

  @override
  void dispose() {
    _audioNoticeTimer?.cancel();
    _captionFocus.dispose();
    _captionController.dispose();
    _player.removeListener(_checkPlayback);
    unawaited(_player.dispose());
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final range = _range;
    final theme = Theme.of(context);

    return Theme(
      data: theme.copyWith(
        brightness: Brightness.dark,
        colorScheme: ColorScheme.fromSeed(
          seedColor: _mint,
          brightness: Brightness.dark,
        ),
        textTheme: ThemeData.dark().textTheme,
      ),
      child: PopScope(
        canPop: !_busy,
        child: Scaffold(
          backgroundColor: _background,
          appBar: AppBar(
            title: Text(l10n.videoEditorTitle),
            backgroundColor: _background,
            foregroundColor: Colors.white,
          ),
          body: SafeArea(
            top: false,
            child: _failed
                ? Center(
                    child: Text(
                      l10n.videoEditorError,
                      style: const TextStyle(color: Colors.white),
                    ),
                  )
                : range == null
                ? const Center(child: CircularProgressIndicator(color: _mint))
                : _buildEditor(l10n, range),
          ),
        ),
      ),
    );
  }
}
