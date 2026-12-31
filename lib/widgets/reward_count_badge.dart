import 'package:flutter/material.dart';

import '../config/app_features.dart';
import '../services/reward_notification_service.dart';

class RewardCountBadge extends StatelessWidget {
  final Widget? child;
  final bool standalone;

  const RewardCountBadge({
    super.key,
    required this.child,
  }) : standalone = false;

  const RewardCountBadge.standalone({
    super.key,
  })  : child = null,
        standalone = true;

  @override
  Widget build(BuildContext context) {
    if (!AppFeatures.rewardsEnabled) {
      return child ?? const SizedBox.shrink();
    }

    return ValueListenableBuilder<int>(
      valueListenable:
      RewardNotificationService.instance.redeemableCount,

      child: child,

      builder: (context, count, child) {
        // Hide the notification when there are
        // no rewards available for redemption.
        if (count <= 0) {
          return child ?? const SizedBox.shrink();
        }

        final label = count > 99 ? '99+' : '$count';

        // Standalone notification inside Settings.
        if (standalone) {
          return Semantics(
            label: '$count rewards available',
            excludeSemantics: true,
            child: Container(
              width: 22,
              height: 22,
              alignment: Alignment.center,
              decoration: BoxDecoration(
                color: const Color(0xFFDC2626),
                shape: BoxShape.circle,
                border: Border.all(
                  color: Colors.white,
                  width: 1.5,
                ),
              ),
              child: Padding(
                padding: const EdgeInsets.all(2),
                child: FittedBox(
                  fit: BoxFit.scaleDown,
                  child: Text(
                    label,
                    style: const TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.w800,
                      fontSize: 11,
                      height: 1,
                    ),
                  ),
                ),
              ),
            ),
          );
        }

        // Notification attached to the Settings
        // navigation icon.
        return Badge(
          backgroundColor: const Color(0xFFDC2626),
          textColor: Colors.white,
          largeSize: 18,
          padding: const EdgeInsets.symmetric(
            horizontal: 5,
          ),
          alignment: AlignmentDirectional.topEnd,
          offset: const Offset(5, -4),
          textStyle: const TextStyle(
            fontSize: 10,
            fontWeight: FontWeight.w800,
          ),
          label: Text(label),
          child: child,
        );
      },
    );
  }
}