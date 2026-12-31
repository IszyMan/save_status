import 'package:flutter/material.dart';

import '../l10n/generated/app_localizations.dart';
import '../theme/app_theme.dart';

class MediaFilterBar extends StatelessWidget {
  final String selectedFilter;
  final ValueChanged<String> onChanged;

  final int imagesCount;
  final int videosCount;

  final bool showFolders;
  final int foldersCount;

  const MediaFilterBar({
    super.key,
    required this.selectedFilter,
    required this.onChanged,
    required this.imagesCount,
    required this.videosCount,
    this.showFolders = false,
    this.foldersCount = 0,
  });

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;

    final selectedIndex = selectedFilter == 'folders' && showFolders
        ? 2
        : selectedFilter == 'videos'
        ? 1
        : 0;

    final chips = <Widget>[
      _MediaFilterChip(
        icon: Icons.photo_rounded,
        label: l10n.images,
        count: imagesCount,
        value: 'images',
        selected: selectedFilter == 'images',
        onSelected: onChanged,
        compact: showFolders,
      ),

      _MediaFilterChip(
        icon: Icons.videocam_rounded,
        label: l10n.videos,
        count: videosCount,
        value: 'videos',
        selected: selectedFilter == 'videos',
        onSelected: onChanged,
        compact: showFolders,
      ),

      if (showFolders)
        _MediaFilterChip(
          icon: Icons.folder_rounded,
          label: l10n.folderTab,
          count: foldersCount,
          value: 'folders',
          selected: selectedFilter == 'folders',
          onSelected: onChanged,
          compact: true,
        ),
    ];

    return Material(
      color: AppColors.surface,

      child: Stack(
        children: [

          // ================================================
          // MEDIA TABS
          // ================================================

          Row(
            children: [
              for (final chip in chips)
                Expanded(
                  child: chip,
                ),
            ],
          ),

          // ================================================
          // VERTICAL DIVIDERS
          // ================================================

          for (var i = 1; i < chips.length; i++)
            Positioned.fill(
              child: IgnorePointer(
                child: Align(
                  alignment: Alignment(
                    (2 * i / chips.length) - 1,
                    0,
                  ),

                  child: Container(
                    width: 1,
                    height: 22,
                    color: AppColors.divider,
                  ),
                ),
              ),
            ),

          // ================================================
          // BOTTOM BORDER
          // ================================================

          Positioned(
            left: 0,
            right: 0,
            bottom: 0,

            child: Container(
              height: 1,
              color: AppColors.divider,
            ),
          ),

          // ================================================
          // ANIMATED ACTIVE TAB INDICATOR
          // ================================================

          Positioned(
            left: 0,
            right: 0,
            bottom: 0,

            child: IgnorePointer(
              child: AnimatedAlign(
                duration: const Duration(
                  milliseconds: 220,
                ),

                curve: Curves.easeOutCubic,

                alignment: AlignmentDirectional(
                  (2 * selectedIndex / (chips.length - 1)) - 1,
                  0,
                ),

                child: FractionallySizedBox(
                  widthFactor: 1 / chips.length,

                  child: Container(
                    height: 3,
                    color: AppColors.primaryDark,
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

// ==========================================================
// INDIVIDUAL MEDIA FILTER TAB
// ==========================================================

class _MediaFilterChip extends StatelessWidget {
  final IconData icon;
  final String label;
  final int count;
  final String value;
  final bool selected;
  final ValueChanged<String> onSelected;
  final bool compact;

  const _MediaFilterChip({
    required this.icon,
    required this.label,
    required this.count,
    required this.value,
    required this.selected,
    required this.onSelected,
    this.compact = false,
  });

  @override
  Widget build(BuildContext context) {
    final contentColor = selected
        ? AppColors.primaryDark
        : const Color(0xFF6B7280);

    final badgeColor = selected
        ? const Color(0xFFCBF8DE)
        : const Color(0xFFEEF1F0);

    return Semantics(
      selected: selected,
      button: true,

      child: InkWell(
        onTap: () => onSelected(value),

        splashColor: AppColors.primary.withValues(
          alpha: 0.10,
        ),

        highlightColor: AppColors.primary.withValues(
          alpha: 0.05,
        ),

        child: Container(
          height: 54,

          alignment: Alignment.center,

          padding: EdgeInsets.symmetric(
            horizontal: compact ? 5 : 10,
          ),

          child: FittedBox(
            fit: BoxFit.scaleDown,

            child: Row(
              mainAxisSize: MainAxisSize.min,

              children: [

                // ==========================================
                // TAB ICON
                // ==========================================

                Icon(
                  icon,
                  size: compact ? 18 : 21,
                  color: contentColor,
                ),

                SizedBox(
                  width: compact ? 4 : 7,
                ),

                // ==========================================
                // TAB LABEL
                // ==========================================

                Text(
                  label,

                  maxLines: 1,

                  style: TextStyle(
                    color: contentColor,

                    fontSize: compact ? 13 : 15,

                    fontWeight: selected
                        ? FontWeight.w700
                        : FontWeight.w600,
                  ),
                ),

                SizedBox(
                  width: compact ? 5 : 8,
                ),

                // ==========================================
                // MEDIA COUNT BADGE
                // ==========================================

                AnimatedContainer(
                  duration: const Duration(
                    milliseconds: 200,
                  ),

                  constraints: BoxConstraints(
                    minWidth: compact ? 21 : 24,
                  ),

                  padding: EdgeInsets.symmetric(
                    horizontal: compact ? 6 : 7,
                    vertical: 3,
                  ),

                  decoration: BoxDecoration(
                    color: badgeColor,

                    borderRadius: BorderRadius.circular(30),
                  ),

                  child: Text(
                    count.toString(),

                    textAlign: TextAlign.center,

                    style: TextStyle(
                      color: contentColor,

                      fontSize: compact ? 11 : 12,

                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}