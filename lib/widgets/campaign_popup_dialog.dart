import 'package:flutter/material.dart';

class CampaignPopupDialog extends StatelessWidget {
  final Map<String, dynamic> announcement;

  const CampaignPopupDialog({
    super.key,
    required this.announcement,
  });

  String _text(String key, String fallback) {
    final value = announcement[key]?.toString().trim() ?? '';

    return value.isEmpty ? fallback : value;
  }

  Color _color(String key, Color fallback) {
    final value = announcement[key]?.toString().trim() ?? '';

    if (!RegExp(r'^#[0-9a-fA-F]{6}$').hasMatch(value)) {
      return fallback;
    }

    return Color(
      int.parse('FF${value.substring(1)}', radix: 16),
    );
  }

  @override
  Widget build(BuildContext context) {
    final template = _text('template', 'gift_card');
    final hasGift = template != 'simple_card';
    final isFloatingGift = template == 'gift_float';

    final backgroundStart = _color('background_start', const Color(0xFFE0FCFC));
    final backgroundEnd = _color('background_end', const Color(0xFF99F3E9));
    final accent = _color('accent_color', const Color(0xFF00BFA5));
    final textColor = _color('text_color', const Color(0xFF173B36));
    final buttonTextColor = _color('button_text_color', Colors.white);

    final giftAlignment = switch (template) {
      'gift_corner_left' => Alignment.topLeft,
      'gift_corner_right' => Alignment.topRight,
      _ => Alignment.topCenter,
    };

    return Dialog(
      backgroundColor: Colors.transparent,
      elevation: 0,
      insetPadding: const EdgeInsets.symmetric(horizontal: 28, vertical: 24),
      child: ConstrainedBox(
        constraints: BoxConstraints(
          maxWidth: 320,
          maxHeight: MediaQuery.sizeOf(context).height * 0.85,
        ),
        child: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Stack(
                children: [
                  Positioned.fill(
                    top: hasGift ? 28 : 0,
                    bottom: isFloatingGift ? 23 : 0,
                    child: DecoratedBox(
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(24),
                        gradient: LinearGradient(
                          begin: Alignment.topLeft,
                          end: Alignment.bottomRight,
                          colors: [backgroundStart, backgroundEnd],
                        ),
                        border: Border.all(
                          color: Colors.white.withValues(alpha: 0.65),
                        ),
                        boxShadow: const [
                          BoxShadow(
                            color: Color(0x24000000),
                            blurRadius: 20,
                            offset: Offset(0, 8),
                          ),
                        ],
                      ),
                    ),
                  ),
                  Padding(
                    padding: EdgeInsets.fromLTRB(
                      20,
                      isFloatingGift ? 76 : (hasGift ? 66 : 22),
                      20,
                      isFloatingGift ? 0 : 20,
                    ),
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Text(
                          _text('heading', 'Rewards available!'),
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            color: textColor,
                            fontSize: isFloatingGift ? 24 : 21,
                            height: 1.2,
                            fontWeight: FontWeight.w900,
                          ),
                        ),
                        const SizedBox(height: 14),
                        Container(
                          width: double.infinity,
                          padding: const EdgeInsets.symmetric(
                            horizontal: 14,
                            vertical: 16,
                          ),
                          decoration: BoxDecoration(
                            color: Colors.white.withValues(alpha: 0.58),
                            borderRadius: BorderRadius.circular(16),
                          ),
                          child: Column(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Text(
                                _text('title', 'Complete tasks and earn rewards'),
                                textAlign: TextAlign.center,
                                style: TextStyle(
                                  color: textColor,
                                  fontSize: 19,
                                  height: 1.25,
                                  fontWeight: FontWeight.w800,
                                ),
                              ),
                              const SizedBox(height: 9),
                              Text(
                                _text(
                                  'message',
                                  'View the campaign requirements and available rewards.',
                                ),
                                textAlign: TextAlign.center,
                                style: TextStyle(
                                  color: textColor,
                                  fontSize: 13,
                                  height: 1.45,
                                ),
                              ),
                            ],
                          ),
                        ),
                        const SizedBox(height: 16),
                        Padding(
                          padding: EdgeInsets.symmetric(
                            horizontal: isFloatingGift ? 10 : 0,
                          ),
                          child: SizedBox(
                            width: double.infinity,
                            child: FilledButton(
                              onPressed: () => Navigator.of(context).pop(true),
                              style: FilledButton.styleFrom(
                                backgroundColor: accent,
                                foregroundColor: buttonTextColor,
                                minimumSize: Size(0, isFloatingGift ? 52 : 48),
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 16,
                                  vertical: 12,
                                ),
                                shape: const StadiumBorder(
                                  side: BorderSide(
                                    color: Colors.white,
                                    width: 1.2,
                                  ),
                                ),
                              ),
                              child: Text(
                                _text('button_label', 'View rewards'),
                                textAlign: TextAlign.center,
                                style: const TextStyle(
                                  fontSize: 16,
                                  fontWeight: FontWeight.w800,
                                ),
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                  if (hasGift)
                    Positioned(
                      top: 0,
                      left: 18,
                      right: 18,
                      child: Align(
                        alignment: giftAlignment,
                        child: _buildGift(template),
                      ),
                    ),
                ],
              ),
              SizedBox(height: isFloatingGift ? 18 : 14),
              Material(
                color: Colors.white.withValues(alpha: 0.12),
                shape: const CircleBorder(
                  side: BorderSide(color: Colors.white70),
                ),
                child: IconButton(
                  tooltip: 'Close announcement',
                  constraints: const BoxConstraints(
                    minWidth: 48,
                    minHeight: 48,
                  ),
                  onPressed: () => Navigator.of(context).pop(false),
                  icon: const Icon(
                    Icons.close_rounded,
                    color: Colors.white,
                    size: 26,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildGift(String template) {
    switch (template) {

      case 'gift_float':
        return const SizedBox(
          width: 70,
          height: 70,
          child: FittedBox(
            child: _GiftPackage(
              boxColor: Color(0xFF21AA84),
              lidColor: Color(0xFF38CFA3),
              ribbonColor: Color(0xFFFFC83D),
            ),
          ),
        );
      case 'gift_corner_left':
        return Transform.rotate(
          angle: -0.14,
          child: const _GiftPackage(
            boxColor: Color(0xFFFFC43A),
            lidColor: Color(0xFFFFD76D),
            ribbonColor: Color(0xFFE77922),
          ),
        );

      case 'gift_corner_right':
        return Transform.rotate(
          angle: 0.14,
          child: const _GiftPackage(
            boxColor: Color(0xFFF271A5),
            lidColor: Color(0xFFFFA2C4),
            ribbonColor: Color(0xFFFFE8A3),
          ),
        );

      case 'gift_seal':
        return Container(
          width: 62,
          height: 62,
          decoration: BoxDecoration(
            color: const Color(0xFFF2E9FF),
            shape: BoxShape.circle,
            border: Border.all(
              color: Colors.white,
              width: 3,
            ),
            boxShadow: const [
              BoxShadow(
                color: Color(0x18000000),
                blurRadius: 8,
                offset: Offset(0, 3),
              ),
            ],
          ),
          child: const Center(
            child: SizedBox(
              width: 42,
              height: 42,
              child: FittedBox(
                child: _GiftPackage(
                  boxColor: Color(0xFF9561DF),
                  lidColor: Color(0xFFB38AF0),
                  ribbonColor: Color(0xFFFFD56A),
                ),
              ),
            ),
          ),
        );

      default:
        return const ExcludeSemantics(
          child: SizedBox(
            height: 60,
            child: Center(
              child: Text(
                '🎁',
                style: TextStyle(fontSize: 48),
              ),
            ),
          ),
        );
    }
  }
}

class _GiftPackage extends StatelessWidget {
  final Color boxColor;
  final Color lidColor;
  final Color ribbonColor;

  const _GiftPackage({
    required this.boxColor,
    required this.lidColor,
    required this.ribbonColor,
  });

  @override
  Widget build(BuildContext context) {
    return ExcludeSemantics(
      child: SizedBox(
        width: 60,
        height: 60,
        child: Stack(
          alignment: Alignment.topCenter,
          children: [
            Positioned(top: 5, left: 12, child: _bow(-0.5)),
            Positioned(top: 5, right: 12, child: _bow(0.5)),
            Positioned(
              top: 24,
              left: 7,
              right: 7,
              bottom: 1,
              child: Container(
                decoration: BoxDecoration(
                  color: boxColor,
                  borderRadius: BorderRadius.circular(5),
                  boxShadow: const [
                    BoxShadow(
                      color: Color(0x20000000),
                      blurRadius: 6,
                      offset: Offset(0, 3),
                    ),
                  ],
                ),
              ),
            ),
            Positioned(
              top: 31,
              left: 7,
              right: 7,
              child: Container(height: 7, color: ribbonColor),
            ),
            Positioned(
              top: 18,
              left: 3,
              right: 3,
              child: Container(
                height: 12,
                decoration: BoxDecoration(
                  color: lidColor,
                  borderRadius: BorderRadius.circular(4),
                ),
              ),
            ),
            Positioned(
              top: 18,
              bottom: 1,
              child: Container(width: 9, color: ribbonColor),
            ),
          ],
        ),
      ),
    );
  }

  Widget _bow(double angle) {
    return Transform.rotate(
      angle: angle,
      child: Container(
        width: 21,
        height: 13,
        decoration: BoxDecoration(
          border: Border.all(
            color: ribbonColor,
            width: 4,
          ),
          borderRadius: BorderRadius.circular(20),
        ),
      ),
    );
  }
}