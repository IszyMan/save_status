class ReturningCampaignAlerts {
  // ==========================================================
  // RETURNING CAMPAIGN IDENTITY
  // ==========================================================

  // Preserve the existing identity used to distinguish
  // returning campaigns from new campaign promotions.

  static String _key(String environment, String device, String code) {
    return 'returning_v1_${environment}_${device}_$code';
  }

  // ==========================================================
  // PREPARE RETURNING CAMPAIGN ANNOUNCEMENTS
  // ==========================================================

  static Future<Map<String, dynamic>> prepare(
    Map<String, dynamic> response,
    String environment,
    String device,
  ) async {
    final raw = response['returning_announcements'];

    // Preserve existing eligibility and reward checks.

    if (raw is! List ||
        raw.isEmpty ||
        response['rewards_available'] == false ||
        response['redeemable_rewards_count'] != 0) {
      return response;
    }

    final candidates = <Map<String, dynamic>>[];

    // ========================================================
    // RETURNING CAMPAIGNS
    // ========================================================

    for (final item in raw.whereType<Map>()) {
      final code = item['campaign_code'];

      final day = item['notification_day'];

      final cycle = item['cycle_key'];

      final task = item['progress_id']?.toString();

      // Preserve existing API response validation.

      if (code is! String ||
          code.isEmpty ||
          day is! String ||
          day.isEmpty ||
          cycle is! String ||
          cycle.isEmpty ||
          task == null ||
          task.isEmpty ||
          item['enabled'] == false) {
        continue;
      }

      final key = _key(environment, device, code);

      // Returning campaigns can appear in every new
      // application session while the user remains eligible.
      //
      // There is no daily or task-cycle display restriction.
      //
      // RewardNotificationService manages the shared
      // once-per-session popup allowance.

      candidates.add({
        ...Map<String, dynamic>.from(item),
        '_returningKey': key,
      });
    }

    // ========================================================
    // PRESERVE ORIGINAL CAMPAIGN PROMOTIONS
    // ========================================================

    final promos = response['campaign_announcements'];

    if (promos is List) {
      candidates.addAll(
        promos.whereType<Map>().map((item) => Map<String, dynamic>.from(item)),
      );
    }

    // ========================================================
    // RESPECT ADMINISTRATOR PRIORITY
    // ========================================================

    int priority(Map<String, dynamic> item) {
      return int.tryParse(item['priority']?.toString() ?? '') ?? 0;
    }

    final sorted = <Map<String, dynamic>>[];

    for (final item in candidates) {
      final position = sorted.indexWhere(
        (existing) => priority(existing) < priority(item),
      );

      sorted.insert(position < 0 ? sorted.length : position, item);
    }

    // Returning campaigns win equal-priority ties.
    // Higher-priority new campaigns can still appear first.

    return {...response, 'campaign_announcements': sorted};
  }

  // ==========================================================
  // SUCCESSFULLY DISPLAYED RETURNING ALERT
  // ==========================================================

  // Retain this method for compatibility with existing
  // popup display code in status_home_page.dart.
  //
  // Display history is no longer saved permanently.
  // RewardNotificationService.markPopupShown() handles
  // the current application's session allowance.

  static Future<void> shown(Map<String, dynamic> popup) async {
    // No persistent notification history is required.
  }
}
