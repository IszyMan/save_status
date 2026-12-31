import 'dart:convert';

import 'package:flutter/foundation.dart';
import 'package:shared_preferences/shared_preferences.dart';

class RewardNotificationService {
  RewardNotificationService._();

  static final RewardNotificationService instance =
  RewardNotificationService._();

  @visibleForTesting
  RewardNotificationService.forTest();

  // ==========================================================
  // REDEEMABLE REWARD BADGES
  // ==========================================================

  final ValueNotifier<int> redeemableCount = ValueNotifier<int>(0);

  void updateRedeemableCount(dynamic value) {
    final count = int.tryParse(value?.toString() ?? '');

    if (count == null || count < 0) {
      return;
    }

    if (redeemableCount.value != count) {
      redeemableCount.value = count;
    }
  }

  // ==========================================================
  // REWARD REFRESH NOTIFICATIONS
  // ==========================================================

  final ValueNotifier<int> rewardRefreshVersion =
  ValueNotifier<int>(0);

  final Set<String> _confirmedNewRewardIds = <String>{};

  Set<String> get confirmedNewRewardIds =>
      Set<String>.unmodifiable(_confirmedNewRewardIds);

  bool get hasConfirmedNewRewards =>
      _confirmedNewRewardIds.isNotEmpty;

  void clearConfirmedRewardIds(
      Iterable<String> rewardIds,
      ) {
    _confirmedNewRewardIds.removeAll(rewardIds);
  }

  void requestRewardRefresh() {
    rewardRefreshVersion.value++;
  }

  // ==========================================================
  // HANDLE A SUCCESSFUL STATUS SAVE
  // ==========================================================

  void handleSaveResponse(
      Map<String, dynamic> response,
      ) {
    if (response['skipped'] == true) {
      return;
    }

    final previousCount = redeemableCount.value;

    if (response.containsKey('redeemable_rewards_count')) {
      updateRedeemableCount(
        response['redeemable_rewards_count'],
      );
    }

    final rewards = _asMapList(
      response['earned_rewards'],
    );

    var newRewardDetected = false;

    if (response['duplicate'] != true) {
      for (final reward in rewards) {
        final rewardId =
            reward['reward_id']?.toString().trim() ?? '';

        final status =
            reward['status']?.toString().trim().toLowerCase() ??
                '';

        if (rewardId.isEmpty) {
          continue;
        }

        if (status.isNotEmpty && status != 'earned') {
          continue;
        }

        if (_confirmedNewRewardIds.add(rewardId)) {
          newRewardDetected = true;
        }
      }
    }

    if (newRewardDetected ||
        previousCount != redeemableCount.value) {
      requestRewardRefresh();
    }
  }

  // ==========================================================
  // APP SESSION
  // ==========================================================

  // A reminder or campaign promotion can appear once
  // during the current app session.
  //
  // Congratulations also consumes this allowance so that
  // a reminder does not immediately follow it.

  bool _noticeUsed = false;

  // Congratulations has its own session allowance.
  //
  // A previous campaign promotion or reminder must not
  // prevent a newly earned reward from being celebrated.

  bool _congratulated = false;

  // Prevent multiple popup dialogs from opening together.

  bool _popupReserved = false;

  // Pending congratulations exist only in memory.
  //
  // Closing the application process removes them.
  // They are never restored from SharedPreferences.

  final Map<String, Set<String>> _pendingByDevice =
  <String, Set<String>>{};

  bool reservePopup({
    required bool congratulations,
  }) {
    if (_popupReserved) {
      return false;
    }

    if (congratulations && _congratulated) {
      return false;
    }

    if (!congratulations && _noticeUsed) {
      return false;
    }

    _popupReserved = true;

    return true;
  }

  void releasePopup() {
    _popupReserved = false;
  }

  void markPopupShown({
    required bool congratulations,
  }) {
    _noticeUsed = true;

    if (congratulations) {
      _congratulated = true;

      _pendingByDevice.clear();
    }
  }

  // ==========================================================
  // SAFE DATA CONVERSION
  // ==========================================================

  Map<String, dynamic> _asMap(dynamic value) {
    if (value is! Map) {
      return <String, dynamic>{};
    }

    return Map<String, dynamic>.from(value);
  }

  List<Map<String, dynamic>> _asMapList(dynamic value) {
    if (value is! List) {
      return <Map<String, dynamic>>[];
    }

    return value
        .whereType<Map>()
        .map((item) => Map<String, dynamic>.from(item))
        .toList();
  }

  bool _isEnabled(dynamic value) {
    return value == true ||
        value == 1 ||
        value == '1';
  }

  // ==========================================================
  // ADMIN DISPLAY DELAY
  // ==========================================================

  Duration displayDelay(Map<String, dynamic> popup) {
    final seconds = int.tryParse(
      popup['delay_seconds']?.toString() ?? '',
    );

    if (seconds == null || seconds < 0) {
      return const Duration(seconds: 2);
    }

    return Duration(seconds: seconds);
  }

  // ==========================================================
  // ADMIN SCREEN SELECTION
  // ==========================================================

  bool supportsScreen(
      Map<String, dynamic> popup,
      String screen,
      ) {
    final screens = popup['screens'];

    if (screens is List) {
      return screens.contains(screen);
    }

    // Preserve older campaign announcements created
    // before configurable screen selection was introduced.

    if (screens == null &&
        (popup['popup_type'] == 'campaign' ||
            popup['popup_type'] == null)) {
      return screen == 'saved';
    }

    return false;
  }

  // ==========================================================
  // DEVICE AND ENVIRONMENT STORAGE
  // ==========================================================

  String _storageKey({
    required String environment,
    required String deviceId,
  }) {
    return 'reward_notifications_v1_'
        '${environment}_$deviceId';
  }

  Future<Map<String, dynamic>?> _readState({
    required String environment,
    required String deviceId,
  }) async {
    final preferences = await SharedPreferences.getInstance();

    final key = _storageKey(
      environment: environment,
      deviceId: deviceId,
    );

    final stored = preferences.getString(key);

    if (stored == null || stored.isEmpty) {
      return null;
    }

    try {
      final decoded = jsonDecode(stored);

      if (decoded is Map<String, dynamic>) {
        return decoded;
      }
    } on FormatException {
      return null;
    }

    return null;
  }

  Future<void> _writeState({
    required String environment,
    required String deviceId,
    required Set<String> knownIds,
  }) async {
    final preferences = await SharedPreferences.getInstance();

    final key = _storageKey(
      environment: environment,
      deviceId: deviceId,
    );

    // Only persist previously discovered reward IDs.
    //
    // Pending congratulations must never survive
    // application termination.

    final saved = await preferences.setString(
      key,
      jsonEncode({
        'known_ids': knownIds.toList(),
      }),
    );

    if (!saved) {
      throw StateError(
        'Unable to save reward notification history.',
      );
    }
  }

  Set<String> _readIds(dynamic value) {
    if (value is! List) {
      return <String>{};
    }

    return value
        .whereType<String>()
        .where((id) => id.isNotEmpty)
        .toSet();
  }

  // ==========================================================
  // SYNCHRONIZE REWARDS WITH LARAVEL
  // ==========================================================

  Future<List<Map<String, dynamic>>> syncRewards({
    required Map<String, dynamic> response,
    required String environment,
    required String deviceId,
    Set<String> confirmedNewIds = const <String>{},
  }) async {
    if (response['rewards_available'] == false) {
      return <Map<String, dynamic>>[];
    }

    if (environment.isEmpty || deviceId.isEmpty) {
      throw ArgumentError(
        'Reward notification identity is missing.',
      );
    }

    final rawRewards = response['reward_notifications'];

    if (rawRewards is! List) {
      throw const FormatException(
        'Reward notifications are missing.',
      );
    }

    final rewards = _asMapList(rawRewards);

    final count = int.tryParse(
      response['redeemable_rewards_count']?.toString() ?? '',
    );

    final currentIds = rewards
        .map(
          (reward) =>
      reward['reward_id']?.toString().trim() ?? '',
    )
        .where((id) => id.isNotEmpty)
        .toSet();

    // Reject incomplete responses so an API problem
    // cannot incorrectly reset notification history.

    if (count == null ||
        count < 0 ||
        count != currentIds.length ||
        currentIds.length != rawRewards.length) {
      throw const FormatException(
        'Incomplete reward notification response.',
      );
    }

    updateRedeemableCount(count);

    final previous = await _readState(
      environment: environment,
      deviceId: deviceId,
    );

    final knownIds = _readIds(
      previous?['known_ids'],
    );

    final key = _storageKey(
      environment: environment,
      deviceId: deviceId,
    );

    // Pending congratulations are held in memory only.
    //
    // Older application versions stored pending_ids.
    // Those old pending IDs are deliberately ignored.

    final pendingIds = _pendingByDevice.putIfAbsent(
      key,
          () => <String>{},
    );

    // Remove rewards that have already been redeemed
    // or are no longer available.

    pendingIds.retainAll(currentIds);

    if (!_congratulated) {
      // --------------------------------------------------------
      // REWARDS EARNED THROUGH SAVING STATUSES
      // --------------------------------------------------------

      // Only celebrate rewards explicitly confirmed by
      // a successful save during the current session.

      pendingIds.addAll(
        confirmedNewIds.intersection(currentIds),
      );

      // --------------------------------------------------------
      // REWARDS EARNED THROUGH REFERRALS
      // --------------------------------------------------------

      // A friend may qualify while the inviter is offline.
      //
      // A previously synchronized device can therefore
      // discover a genuinely new referral reward when
      // the app is opened again.

      if (previous != null) {
        for (final reward in rewards) {
          final id =
              reward['reward_id']?.toString().trim() ?? '';

          final taskType =
              reward['task_type']?.toString().trim() ?? '';

          if (id.isEmpty) {
            continue;
          }

          if (taskType == 'referrals' &&
              !knownIds.contains(id)) {
            pendingIds.add(id);
          }
        }
      }
    }

    // --------------------------------------------------------
    // RESPECT ADMIN CONGRATULATIONS SETTINGS
    // --------------------------------------------------------

    final automaticPopups = _asMap(
      response['automatic_popups'],
    );

    final congratulations = _asMap(
      automaticPopups['congratulations'],
    );

    if (congratulations.containsKey('enabled') &&
        !_isEnabled(congratulations['enabled'])) {
      if (pendingIds.isNotEmpty) {
        _noticeUsed = true;
      }

      pendingIds.clear();
    }

    // Remember discovered reward IDs across sessions.

    await _writeState(
      environment: environment,
      deviceId: deviceId,
      knownIds: knownIds.union(currentIds),
    );

    return rewards.where((reward) {
      final id =
          reward['reward_id']?.toString().trim() ?? '';

      return pendingIds.contains(id);
    }).toList();
  }

  // ==========================================================
  // DYNAMIC ADMIN PLACEHOLDERS
  // ==========================================================

  String _replacePlaceholders({
    required String text,
    required String campaignName,
    required int rewardCount,
  }) {
    final rewardWord =
    rewardCount == 1 ? 'reward' : 'rewards';

    return text.replaceAllMapped(
      RegExp(r'\{(campaign_name|reward_count|reward_word)\}'),
          (match) {
        return switch (match.group(1)) {
          'campaign_name' => campaignName,
          'reward_count' => rewardCount.toString(),
          'reward_word' => rewardWord,
          _ => match.group(0)!,
        };
      },
    );
  }

  Map<String, dynamic> _preparePopup({
    required Map<String, dynamic> popup,
    required String campaignName,
    required int rewardCount,
  }) {
    final prepared = Map<String, dynamic>.from(popup);

    for (final field in [
      'heading',
      'title',
      'message',
      'button_label',
    ]) {
      final original = prepared[field];

      if (original is! String) {
        continue;
      }

      prepared[field] = _replacePlaceholders(
        text: original,
        campaignName: campaignName,
        rewardCount: rewardCount,
      );
    }

    return prepared;
  }

  // ==========================================================
  // POPUP PRIORITY AND SELECTION
  // ==========================================================

  Map<String, dynamic>? selectPopup({
    required Map<String, dynamic> response,
    required String screen,
    required List<Map<String, dynamic>> newRewards,
  }) {
    if (_congratulated ||
        _popupReserved ||
        response['rewards_available'] == false) {
      return null;
    }

    final count = int.tryParse(
      response['redeemable_rewards_count']?.toString() ?? '',
    );

    if (count == null || count < 0) {
      return null;
    }

    final automatic = _asMap(
      response['automatic_popups'],
    );

    // ========================================================
    // PRIORITY 1 — CONGRATULATIONS
    // ========================================================

    // A newly earned reward can still be celebrated
    // after a promotion or reminder has already appeared.

    if (newRewards.isNotEmpty && count > 0) {
      final popup = _asMap(
        automatic['congratulations'],
      );

      if (_isEnabled(popup['enabled'])) {
        if (!supportsScreen(popup, screen)) {
          return null;
        }

        final latestReward = newRewards.first;

        final campaignName =
            latestReward['campaign_name']
                ?.toString()
                .trim() ??
                '';

        final prepared = _preparePopup(
          popup: popup,
          campaignName: campaignName.isEmpty
              ? 'your campaign'
              : campaignName,
          rewardCount: count,
        );

        return {
          ...prepared,
          'popup_type': 'congratulations',
          'destination': 'available_rewards',
          'notification_reward_ids': newRewards
              .map((reward) => reward['reward_id'].toString())
              .toList(),
        };
      }

      return null;
    }

    // ========================================================
    // SESSION LIMIT FOR REMINDERS AND PROMOTIONS
    // ========================================================

    if (_noticeUsed) {
      return null;
    }

    // ========================================================
    // PRIORITY 2 — REWARD REMINDER
    // ========================================================

    if (count > 0) {
      final popup = _asMap(
        automatic['reward_reminder'],
      );

      if (!_isEnabled(popup['enabled'])) {
        return null;
      }

      if (!supportsScreen(popup, screen)) {
        return null;
      }

      final rewards = _asMapList(
        response['reward_notifications'],
      );

      final campaignName = rewards.isEmpty
          ? 'your campaign'
          : rewards.first['campaign_name']
          ?.toString()
          .trim() ??
          'your campaign';

      final prepared = _preparePopup(
        popup: popup,
        campaignName: campaignName,
        rewardCount: count,
      );

      return {
        ...prepared,
        'popup_type': 'reward_reminder',
        'destination': 'available_rewards',
      };
    }

    // ========================================================
    // PRIORITY 3 — CAMPAIGN PROMOTION
    // ========================================================

    final announcements = _asMapList(
      response['campaign_announcements'],
    );

    for (final announcement in announcements) {
      if (announcement.containsKey('enabled') &&
          !_isEnabled(announcement['enabled'])) {
        continue;
      }

      if (!supportsScreen(announcement, screen)) {
        continue;
      }

      final campaignCode =
          announcement['campaign_code']
              ?.toString()
              .trim() ??
              '';

      if (campaignCode.isEmpty) {
        continue;
      }

      return {
        ...announcement,
        'popup_type': 'campaign',
        'destination': 'campaign_details',
      };
    }

    return null;
  }
}