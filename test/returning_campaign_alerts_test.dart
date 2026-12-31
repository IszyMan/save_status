import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'package:status_saver/services/returning_campaign_alerts.dart';
import 'package:status_saver/services/reward_notification_service.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  setUp(() {
    SharedPreferences.setMockInitialValues({});
  });

  // ==========================================================
  // SIMULATED CAMPAIGN API RESPONSE
  // ==========================================================

  Future<Map<String, dynamic>> load({
    String device = 'a',
    int day = 1,
    int cycle = 2,
    int count = 0,
    int priority = 10,
    bool available = true,
    bool enabled = true,
  }) async {
    return ReturningCampaignAlerts.prepare(
      {
        'rewards_available': available,

        'redeemable_rewards_count': count,

        'automatic_popups': {
          'reward_reminder': {
            'enabled': true,
            'screens': ['status_home', 'saved', 'settings'],
            'heading': 'Your rewards are waiting!',
            'title': 'You have rewards to redeem',
            'message': 'Redeem your available rewards.',
            'button_label': 'Redeem rewards',
            'template': 'gift_card',
            'delay_seconds': 2,
          },
          'congratulations': {
            'enabled': true,
            'screens': ['status_home', 'saved', 'settings'],
            'heading': 'Congratulations!',
            'title': 'You earned a reward',
            'message': 'Your reward is ready.',
            'button_label': 'Redeem now',
            'template': 'gift_float',
            'delay_seconds': 2,
          },
        },

        'reward_notifications': <dynamic>[],

        'campaign_announcements': [
          {
            'campaign_code': 'new',
            'priority': priority,
            'enabled': true,
            'screens': ['status_home', 'saved', 'settings'],
            'delay_seconds': 2,
          },
        ],

        'returning_announcements': [
          {
            'campaign_code': 'joined',
            'cycle_key': '23:$cycle',
            'progress_id': 23,
            'notification_day': '2027-01-0$day',
            'priority': 10,
            'enabled': enabled,
            'screens': ['status_home', 'saved', 'settings'],
            'delay_seconds': 2,
          },
        ],
      },
      'live',
      device,
    );
  }

  // ==========================================================
  // SIMULATE POPUP SELECTION
  // ==========================================================

  Map<String, dynamic>? select(
    RewardNotificationService service,
    Map<String, dynamic> response, {
    String screen = 'status_home',
  }) {
    return service.selectPopup(
      response: response,
      screen: screen,
      newRewards: <Map<String, dynamic>>[],
    );
  }

  // ==========================================================
  // TEST 1
  // ==========================================================

  test('Fetching an announcement does not consume its allowance', () async {
    final service = RewardNotificationService.forTest();

    await load();

    final response = await load();

    final popup = select(service, response);

    expect(popup?['campaign_code'], 'joined');
  });

  // ==========================================================
  // TEST 2
  // ==========================================================

  test('Returning campaign appears only once per session', () async {
    final service = RewardNotificationService.forTest();

    final response = await load();

    final first = select(service, response);

    expect(first?['campaign_code'], 'joined');

    service.markPopupShown(congratulations: false);

    await ReturningCampaignAlerts.shown(first!);

    final second = select(service, await load());

    expect(second, isNull);
  });

  // ==========================================================
  // TEST 3
  // ==========================================================

  test(
    'Same campaign appears again in a new session on the same day',
    () async {
      final firstSession = RewardNotificationService.forTest();

      final first = select(firstSession, await load());

      expect(first?['campaign_code'], 'joined');

      firstSession.markPopupShown(congratulations: false);

      await ReturningCampaignAlerts.shown(first!);

      // Simulate a fresh application session.

      final secondSession = RewardNotificationService.forTest();

      final second = select(secondSession, await load());

      expect(second?['campaign_code'], 'joined');
    },
  );

  // ==========================================================
  // TEST 4
  // ==========================================================

  test('Same cycle can appear again in a new session the next day', () async {
    final firstSession = RewardNotificationService.forTest();

    final first = select(firstSession, await load(day: 1, cycle: 2));

    expect(first?['campaign_code'], 'joined');

    firstSession.markPopupShown(congratulations: false);

    await ReturningCampaignAlerts.shown(first!);

    final secondSession = RewardNotificationService.forTest();

    final second = select(secondSession, await load(day: 2, cycle: 2));

    expect(second?['campaign_code'], 'joined');
  });

  // ==========================================================
  // TEST 5
  // ==========================================================

  test('Changing tabs does not repeat a campaign popup', () async {
    final service = RewardNotificationService.forTest();

    final response = await load();

    final first = select(service, response, screen: 'status_home');

    expect(first?['campaign_code'], 'joined');

    service.markPopupShown(congratulations: false);

    final saved = select(service, response, screen: 'saved');

    final settings = select(service, response, screen: 'settings');

    expect(saved, isNull);
    expect(settings, isNull);
  });

  // ==========================================================
  // TEST 6
  // ==========================================================

  test('Higher campaign promotion priority wins', () async {
    final service = RewardNotificationService.forTest();

    final response = await load(priority: 20);

    final popup = select(service, response);

    expect(popup?['campaign_code'], 'new');
  });

  // ==========================================================
  // TEST 7
  // ==========================================================

  test('Redeemable rewards take priority over campaign promotions', () async {
    final service = RewardNotificationService.forTest();

    final response = await load(count: 1);

    final popup = select(service, response);

    expect(popup?['popup_type'], 'reward_reminder');
  });

  // ==========================================================
  // TEST 8
  // ==========================================================

  test('Disabled returning campaigns are skipped', () async {
    final service = RewardNotificationService.forTest();

    final response = await load(enabled: false);

    final popup = select(service, response);

    expect(popup?['campaign_code'], 'new');
  });

  // ==========================================================
  // TEST 9
  // ==========================================================

  test('Unavailable rewards prevent campaign notifications', () async {
    final service = RewardNotificationService.forTest();

    final response = await load(available: false);

    final popup = select(service, response);

    expect(popup, isNull);
  });

  // ==========================================================
  // TEST 10
  // ==========================================================

  test('Old stored daily and cycle history is ignored', () async {
    SharedPreferences.setMockInitialValues({
      'returning_v1_live_a_joined': '{"day":"2027-01-01","23":"23:2"}',
    });

    final service = RewardNotificationService.forTest();

    final response = await load();

    final popup = select(service, response);

    expect(popup?['campaign_code'], 'joined');
  });

  // ==========================================================
  // TEST 11
  // ==========================================================

  test('A new cycle does not repeat a promotion in the same session', () async {
    final service = RewardNotificationService.forTest();

    final first = select(service, await load(cycle: 2));

    expect(first?['campaign_code'], 'joined');

    service.markPopupShown(congratulations: false);

    final second = select(service, await load(cycle: 3));

    expect(second, isNull);
  });

  // ==========================================================
  // TEST 12
  // ==========================================================

  test('Congratulations can appear after a campaign promotion', () async {
    final service = RewardNotificationService.forTest();

    final promotion = select(service, await load());

    expect(promotion?['campaign_code'], 'joined');

    service.markPopupShown(congratulations: false);

    final congratulations = service.selectPopup(
      response: await load(count: 1),
      screen: 'status_home',
      newRewards: [
        {
          'reward_id': 'test-reward-1',
          'campaign_name': 'Save 2 statuses',
          'campaign_code': 'joined',
          'cycle_number': 2,
        },
      ],
    );

    expect(congratulations?['popup_type'], 'congratulations');

    service.markPopupShown(congratulations: true);

    final repeated = service.selectPopup(
      response: await load(count: 1),
      screen: 'status_home',
      newRewards: [
        {'reward_id': 'test-reward-2', 'campaign_name': 'Save 2 statuses'},
      ],
    );

    expect(repeated, isNull);
  });
}
