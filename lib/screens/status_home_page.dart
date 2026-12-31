import 'dart:async';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:status_saver/screens/status_view.dart';

import '../l10n/generated/app_localizations.dart';
import '../services/status_service.dart';
import '../theme/app_theme.dart';
import '../widgets/media_filter_bar.dart';
import '../widgets/status_icon.dart';
import '../widgets/status_thumbnail.dart';
import '../screens/settings.dart';
import '../widgets/status_access_setup.dart';
import 'status_source_setup_screen.dart';
import 'saved_library_page.dart';
import '../widgets/saved_folder_picker.dart';
import 'package:flutter/foundation.dart';
import 'package:in_app_update/in_app_update.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../services/rewards_api_service.dart';
import 'rewards_screen.dart';
import '../widgets/campaign_popup_dialog.dart';
import '../services/ads_service.dart';
import '../widgets/statusly_ads_banner.dart';
import '../config/app_features.dart';
import '../services/app_activity_service.dart';
import '../services/saved_folder_store.dart';

import '../services/reward_notification_service.dart';
import 'earned_rewards_screen.dart';
import '../widgets/reward_count_badge.dart';
import '../services/returning_campaign_alerts.dart';
import 'campaign_progress_screen.dart';

// ============================================================================
// STATUS HOME PAGE
// ============================================================================

class StatusHomePage extends StatefulWidget {
  final ValueChanged<Locale> onLanguageChanged;

  const StatusHomePage({super.key, required this.onLanguageChanged});

  @override
  State<StatusHomePage> createState() => _StatusHomePageState();
}

class _StatusHomePageState extends State<StatusHomePage>
    with WidgetsBindingObserver {
  final StatusService _statusService = StatusService();

  // ==========================================================================
  // APP STATE
  // ==========================================================================

  bool _whatsappInstalled = false;
  bool _businessInstalled = false;

  bool _whatsappConfigured = false;
  bool _businessConfigured = false;

  String? _lastSelectedSource;
  String? _selectedSource;

  bool _loadingAppState = true;

  // 0 = Statuses
  // 1 = Saved
  // 2 = Settings
  int _currentTab = 0;
  final PageController _pageController = PageController();

  // Five swipe pages:
  // 0: Status photos
  // 1: Status videos
  // 2: Saved photos
  // 3: Saved videos
  // 4: Settings
  int _currentPage = 0;

  // Only two filters.
  // Images is the default.
  String _statusFilter = 'images';
  String _savedFilter = 'images';
  String? _pendingSavedFilter;

  List<Map<String, dynamic>> _statuses = [];
  List<Map<String, dynamic>> _savedStatuses = [];

  bool _loadingStatuses = false;

  final Map<String, Uint8List> _thumbnailCache = {};

  // Statuses that the user has already opened inside StatusMonkey.
  final Set<String> _openedStatusUris = {};

  // Statuses that have already been downloaded/saved.
  final Set<String> _downloadedStatusUris = {};

  // Playstore update alert
  bool _checkingForUpdate = false;
  bool _installingUpdate = false;

  ScaffoldFeatureController<SnackBar, SnackBarClosedReason>? _updateSnackBar;

  static const String _updatePromptVersionKey = 'update_prompt_version';

  static const String _updatePromptTimeKey = 'update_prompt_time';

  static const Duration _updateReminderInterval = Duration(hours: 24);

  // Campaign Popup
  // ==========================================================
  // REWARD NOTIFICATIONS AND CAMPAIGN POPUPS
  // ==========================================================

  final RewardsApiService _campaignApi = RewardsApiService();

  final RewardNotificationService _rewardNotifications =
      RewardNotificationService.instance;

  // Retained for existing navigation advertisements
  // and application update protections.
  bool _campaignPopupBusy = false;

  // Prevent overlapping reward synchronization requests.
  bool _rewardSyncBusy = false;

  bool _rewardRefreshPending = false;

  bool _rewardNotificationsReady = false;

  bool _statusViewerOpen = false;

  Timer? _rewardPopupTimer;

  int _rewardPopupGeneration = 0;

  String? _rewardDeviceId;

  String? _rewardEnvironment;

  Map<String, dynamic>? _rewardPopupResponse;

  List<Map<String, dynamic>> _newRewardNotifications = [];

  DateTime? _lastRewardPopupRefresh;

  static const Duration _campaignRefreshInterval = Duration(minutes: 5);

  // Remember whether a new reward was detected during
  // this session while congratulations was disabled.
  static bool _suppressRewardReminderThisSession = false;

  static bool _newStatusSavedThisSession = false;
  bool _tabTransitionBusy = false;

  double _navigationSwipeDistance = 0;

  // ==========================================================================
  // INIT
  // ==========================================================================

  @override
  void initState() {
    super.initState();

    WidgetsBinding.instance.addObserver(this);

    // Listen for newly earned rewards and changes
    // in the number of redeemable rewards.
    _rewardNotifications.rewardRefreshVersion.addListener(
      _onRewardNotificationChanged,
    );

    // Preserve existing saved status initialization.
    _loadSavedStatuses();

    _loadAppState().whenComplete(() {
      if (!mounted) return;

      WidgetsBinding.instance.addPostFrameCallback((_) async {
        if (!mounted) return;

        // Preserve existing app activity tracking.
        _recordCurrentScreen();

        // Allow consent and advertising initialization
        // to complete before displaying reward popups.
        await AdsService.instance.initialize();

        if (!mounted) return;

        // Preserve application update priority.
        await _checkForAppUpdate();

        if (!mounted) return;

        _rewardNotificationsReady = true;

        if (AppFeatures.rewardsEnabled) {
          unawaited(_refreshRewardNotifications(force: true));
        }
      });
    });
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);

    _rewardNotifications.rewardRefreshVersion.removeListener(
      _onRewardNotificationChanged,
    );

    _cancelRewardPopupTimer();

    _pageController.dispose();

    super.dispose();
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (!mounted) return;

    if (state != AppLifecycleState.resumed) {
      // Cancel a pending popup when the app leaves
      // the foreground.
      _cancelRewardPopupTimer();

      return;
    }

    // Returning to the foreground does not reset
    // the once-per-session popup restriction.
    unawaited(_handleRewardAppResume());
  }

  Future<void> _handleRewardAppResume() async {
    if (!mounted) return;

    // Preserve the existing application update check.
    await _checkForAppUpdate();

    if (!mounted ||
        !_rewardNotificationsReady ||
        !AppFeatures.rewardsEnabled ||
        _statusViewerOpen ||
        _campaignPopupBusy) {
      return;
    }

    // A referral reward may have been earned while
    // the user was outside the application.
    await _refreshRewardNotifications(force: true);
  }

  bool get _canShowUpdatePrompt {
    return mounted &&
        !AdsService.instance.busy &&
        WidgetsBinding.instance.lifecycleState == AppLifecycleState.resumed &&
        ModalRoute.of(context)?.isCurrent == true;
  }

  Future<void> _checkForAppUpdate() async {
    if (kIsWeb ||
        defaultTargetPlatform != TargetPlatform.android ||
        _checkingForUpdate ||
        _installingUpdate ||
        _campaignPopupBusy ||
        !_canShowUpdatePrompt) {
      return;
    }

    _checkingForUpdate = true;

    try {
      final info = await InAppUpdate.checkForUpdate();

      if (!_canShowUpdatePrompt) return;

      // A previous session may already have downloaded the update.
      if (info.installStatus == InstallStatus.downloaded) {
        _showUpdateReady();
        return;
      }

      if (info.updateAvailability != UpdateAvailability.updateAvailable ||
          !info.flexibleUpdateAllowed) {
        return;
      }

      // Avoid starting a second download.
      if (info.installStatus == InstallStatus.downloading ||
          info.installStatus == InstallStatus.pending ||
          info.installStatus == InstallStatus.installing) {
        return;
      }

      final preferences = await SharedPreferences.getInstance();

      final version = info.availableVersionCode;

      final previousVersion = preferences.getInt(_updatePromptVersionKey);

      final previousPromptTime = preferences.getInt(_updatePromptTimeKey);

      if (version != null &&
          previousVersion == version &&
          previousPromptTime != null) {
        final elapsed = DateTime.now().difference(
          DateTime.fromMillisecondsSinceEpoch(previousPromptTime),
        );

        if (elapsed < _updateReminderInterval) {
          return;
        }
      }

      if (!_canShowUpdatePrompt) return;

      // Record the attempt so dismissing Google's prompt does not
      // immediately show it again when the app resumes.
      if (version != null) {
        await preferences.setInt(_updatePromptVersionKey, version);
      }

      await preferences.setInt(
        _updatePromptTimeKey,
        DateTime.now().millisecondsSinceEpoch,
      );

      if (!_canShowUpdatePrompt) return;

      // Google Play displays the update consent UI.
      // The download continues while the user uses StatusMonkey.
      final result = await InAppUpdate.startFlexibleUpdate();

      if (!mounted) return;

      if (result == AppUpdateResult.success) {
        _showUpdateReady();
      }
    } catch (error) {
      // Update availability must not prevent normal app use.
      // Local USB-installed builds may not support Play updates.
      debugPrint('Unable to check or download app update: $error');
    } finally {
      _checkingForUpdate = false;
    }
  }

  void _showUpdateReady() {
    if (!_canShowUpdatePrompt || _updateSnackBar != null) {
      return;
    }

    final controller = ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: const Text(
          'An update is ready. Restart StatusMonkey to install it.',
        ),
        duration: const Duration(seconds: 30),
        action: SnackBarAction(
          label: 'Restart app',
          onPressed: () {
            _completeAppUpdate();
          },
        ),
      ),
    );

    _updateSnackBar = controller;

    controller.closed.then((_) {
      if (identical(_updateSnackBar, controller)) {
        _updateSnackBar = null;

        if (mounted && _rewardNotificationsReady && !_installingUpdate) {
          unawaited(_scheduleCampaignPopup(_currentTab));
        }
      }
    });
  }

  // ==========================================================
  // REWARD NOTIFICATIONS AND CAMPAIGN POPUPS
  // ==========================================================

  bool _canShowCampaignPopup(int expectedTab) {
    return AppFeatures.rewardsEnabled &&
        mounted &&
        _rewardNotificationsReady &&
        !_statusViewerOpen &&
        _currentTab == expectedTab &&
        !AdsService.instance.busy &&
        !_tabTransitionBusy &&
        !_loadingAppState &&
        !_checkingForUpdate &&
        !_installingUpdate &&
        _updateSnackBar == null &&
        WidgetsBinding.instance.lifecycleState == AppLifecycleState.resumed &&
        ModalRoute.of(context)?.isCurrent == true;
  }

  // ==========================================================
  // SCREEN IDENTIFICATION
  // ==========================================================

  String? _rewardPopupScreen(int tab) {
    return switch (tab) {
      0 => 'status_home',
      1 => 'saved',
      2 => 'settings',
      _ => null,
    };
  }

  // ==========================================================
  // CANCEL PENDING POPUP
  // ==========================================================

  void _cancelRewardPopupTimer() {
    _rewardPopupGeneration++;

    _rewardPopupTimer?.cancel();

    _rewardPopupTimer = null;
  }

  // ==========================================================
  // HANDLE NEWLY EARNED REWARDS
  // ==========================================================

  void _onRewardNotificationChanged() {
    if (!mounted || !AppFeatures.rewardsEnabled || !_rewardNotificationsReady) {
      return;
    }

    // Prevent an old campaign promotion or reminder
    // from appearing after a new reward is earned.
    _cancelRewardPopupTimer();

    unawaited(_refreshRewardNotifications(force: true));
  }

  // ==========================================================
  // AUTHENTICATED REWARD DEVICE IDENTITY
  // ==========================================================

  Future<bool> _loadRewardDeviceIdentity() async {
    if (_rewardDeviceId != null &&
        _rewardDeviceId!.isNotEmpty &&
        _rewardEnvironment != null &&
        _rewardEnvironment!.isNotEmpty) {
      return true;
    }

    final profile = await _campaignApi.getDeviceProfile();

    if (!mounted) return false;

    final device = profile['device'];

    if (device is! Map) return false;

    final deviceId = device['id']?.toString().trim() ?? '';

    final environment = profile['environment']?.toString().trim() ?? '';

    if (deviceId.isEmpty || environment.isEmpty) {
      return false;
    }

    _rewardDeviceId = deviceId;
    _rewardEnvironment = environment;

    return true;
  }

  // ==========================================================
// SYNCHRONIZE REWARDS WITH LARAVEL
// ==========================================================

  Future<void> _refreshRewardNotifications({
    bool force = false,
  }) async {
    if (!mounted ||
        !AppFeatures.rewardsEnabled ||
        !_rewardNotificationsReady) {
      return;
    }

    // Queue a forced refresh if another synchronization
    // or popup is currently running.

    if (_rewardSyncBusy || _campaignPopupBusy) {
      if (force) {
        _rewardRefreshPending = true;
      }

      return;
    }

    final lastRefresh = _lastRewardPopupRefresh;

    // Reuse recent campaign information during ordinary
    // tab changes. Newly earned rewards bypass this cache.

    if (!force &&
        _rewardPopupResponse != null &&
        lastRefresh != null &&
        DateTime.now().difference(lastRefresh) <
            _campaignRefreshInterval) {
      _prepareRewardPopup(_currentTab);

      return;
    }

    _rewardSyncBusy = true;

    _cancelRewardPopupTimer();

    try {
      final available = await _campaignApi.isRewardsAvailable();

      if (!mounted) {
        return;
      }

      if (!available) {
        _rewardPopupResponse = null;
        _newRewardNotifications = [];

        _rewardNotifications.updateRedeemableCount(0);

        return;
      }

      final identified = await _loadRewardDeviceIdentity();

      if (!mounted || !identified) {
        return;
      }

      final confirmedIds =
          _rewardNotifications.confirmedNewRewardIds;

      final response = await _campaignApi.getCampaigns();

      if (!mounted) {
        return;
      }

      if (response['rewards_available'] == false) {
        _rewardPopupResponse = null;
        _newRewardNotifications = [];

        _rewardNotifications.updateRedeemableCount(0);

        return;
      }

      final environment =
          response['environment']?.toString().trim() ??
              _rewardEnvironment!;

      // Avoid mixing notification history from the
      // live and sandbox environments.

      if (environment != _rewardEnvironment) {
        _rewardDeviceId = null;
        _rewardEnvironment = null;
        _rewardPopupResponse = null;
        _lastRewardPopupRefresh = null;

        return;
      }

      final newRewards =
      await _rewardNotifications.syncRewards(
        response: response,
        environment: environment,
        deviceId: _rewardDeviceId!,
        confirmedNewIds: confirmedIds,
      );

      if (!mounted) {
        return;
      }

      final automaticPopups = response['automatic_popups'];

      if (automaticPopups is Map) {
        final congratulations =
        automaticPopups['congratulations'];

        if (confirmedIds.isNotEmpty &&
            congratulations is Map &&
            (congratulations['enabled'] == false ||
                congratulations['enabled'] == 0 ||
                congratulations['enabled'] == '0')) {
          _suppressRewardReminderThisSession = true;
        }
      }

      // Clear only IDs included in this synchronization.

      _rewardNotifications.clearConfirmedRewardIds(
        confirmedIds,
      );

      /*
 * Combine eligible returning campaign alerts
 * with the original campaign promotions.
 */

      try {
        _rewardPopupResponse =
        await ReturningCampaignAlerts.prepare(
          response,
          environment,
          _rewardDeviceId!,
        );
      } catch (_) {
        // Preserve original campaign notifications if
        // local notification history cannot be retrieved.

        _rewardPopupResponse = response;
      }

      if (!mounted) {
        return;
      }

      _newRewardNotifications = newRewards;

      _lastRewardPopupRefresh = DateTime.now();

      // A previous promotion or reminder must not prevent
      // newly earned rewards from being celebrated.

      if (_rewardRefreshPending) {
        return;
      }

      _prepareRewardPopup(_currentTab);
    } catch (_) {
      // Network failures must never interrupt normal
      // status browsing or saving.

      _rewardPopupResponse = null;
      _lastRewardPopupRefresh = null;
    } finally {
      _rewardSyncBusy = false;

      if (mounted && _rewardRefreshPending) {
        _rewardRefreshPending = false;

        unawaited(
          _refreshRewardNotifications(force: true),
        );
      }
    }
  }

  // ==========================================================
// SELECT THE CORRECT POPUP
// ==========================================================

  void _prepareRewardPopup(int expectedTab) {
    if (!mounted ||
        _campaignPopupBusy ||
        !_canShowCampaignPopup(expectedTab)) {
      return;
    }

    final response = _rewardPopupResponse;

    if (response == null) {
      return;
    }

    final screen = _rewardPopupScreen(expectedTab);

    if (screen == null) {
      return;
    }

    final popup = _rewardNotifications.selectPopup(
      response: response,
      screen: screen,
      newRewards: _newRewardNotifications,
    );

    if (popup == null) {
      return;
    }

    final type = popup['popup_type']?.toString();

    // Prevent a newly earned reward from immediately
    // displaying a reminder if congratulations has
    // been disabled from the admin.

    if (type == 'reward_reminder' &&
        _suppressRewardReminderThisSession) {
      return;
    }

    _cancelRewardPopupTimer();

    final generation = _rewardPopupGeneration;

    final delay = _rewardNotifications.displayDelay(
      popup,
    );

    _rewardPopupTimer = Timer(delay, () {
      if (!mounted ||
          generation != _rewardPopupGeneration) {
        return;
      }

      _rewardPopupTimer = null;

      unawaited(
        _displayRewardPopup(
          expectedTab: expectedTab,
          generation: generation,
          popup: popup,
        ),
      );
    });
  }

  // ==========================================================
// DISPLAY THE SELECTED POPUP
// ==========================================================

  Future<void> _displayRewardPopup({
    required int expectedTab,
    required int generation,
    required Map<String, dynamic> popup,
  }) async {
    if (!mounted ||
        generation != _rewardPopupGeneration ||
        _campaignPopupBusy ||
        _rewardSyncBusy ||
        !_canShowCampaignPopup(expectedTab)) {
      return;
    }

    final screen = _rewardPopupScreen(expectedTab);

    if (screen == null) {
      return;
    }

    if (!_rewardNotifications.supportsScreen(
      popup,
      screen,
    )) {
      return;
    }

    final type = popup['popup_type']?.toString();

    final congratulations = type == 'congratulations';

    final isAutomatic =
        congratulations || type == 'reward_reminder';

    // Never display a campaign promotion while
    // redeemable rewards are available.

    if (!isAutomatic &&
        _rewardNotifications.redeemableCount.value > 0) {
      return;
    }

    // Avoid showing automatic reward notifications
    // when no redeemable rewards remain.

    if (isAutomatic &&
        _rewardNotifications.redeemableCount.value <= 0) {
      return;
    }

    // Reserve the appropriate session allowance.

    if (!_rewardNotifications.reservePopup(
      congratulations: congratulations,
    )) {
      return;
    }

    _campaignPopupBusy = true;

    try {
      if (!mounted ||
          generation != _rewardPopupGeneration ||
          !_canShowCampaignPopup(expectedTab)) {
        return;
      }

      final dialogResult = showDialog<bool>(
        context: context,
        barrierColor: Colors.black54,
        builder: (_) => CampaignPopupDialog(
          announcement: popup,
        ),
      );

      // The dialog has been successfully opened.

      _rewardNotifications.markPopupShown(
        congratulations: congratulations,
      );

      // Congratulations has now been displayed.
      // Clear the current in-memory reward queue.

      if (congratulations) {
        _newRewardNotifications = [];
      }


      /*
     * Register a returning campaign alert only after
     * its popup has actually been opened.
     */

          if (popup['_returningKey'] != null) {
            try {
              await ReturningCampaignAlerts.shown(
                popup,
              );
            } catch (_) {
              debugPrint(
                'Unable to save returning campaign alert history.',
              );
            }
          }

      final openRewards = await dialogResult;

      if (!mounted ||
          openRewards != true ||
          _currentTab != expectedTab ||
          ModalRoute.of(context)?.isCurrent != true) {
        return;
      }

      // Congratulations and reminders open
      // available earned rewards directly.

      /*
 * Congratulations and reward reminders.
 */

      if (isAutomatic) {
        await Navigator.of(context).push(
          MaterialPageRoute(
            builder: (_) => const EarnedRewardsScreen(),
          ),
        );
      }

    /*
     * Returning participant campaign notification.
     */

      else if (popup['_returningKey'] != null) {
        Widget destination = const RewardsScreen();

        try {
          final data = await _campaignApi.getEnrolments();

          final profile = await _campaignApi.getDeviceProfile();

          final entries = data['enrolments'];

          final device = profile['device'];

          if (entries is List &&
              device is Map &&
              device['id']?.toString() == _rewardDeviceId) {
            for (final item in entries.whereType<Map>()) {
              if (item['campaign_code'] != popup['campaign_code']) {
                continue;
              }

              destination = CampaignProgressScreen(
                enrolment: Map<String, dynamic>.from(item),

                referralCode: device['referral_code']?.toString(),
              );

              break;
            }
          }
        } catch (_) {
          // Fall back to the general Rewards screen.

          debugPrint(
            'Could not load campaign progress. Opening Rewards.',
          );
        }

        if (!mounted ||
                _currentTab != expectedTab ||
                ModalRoute.of(context)?.isCurrent != true) {
              return;
            }

            await Navigator.of(context).push(
              MaterialPageRoute(
                builder: (_) => destination,
              ),
            );
          }

    /*
     * Original new participant campaign promotion.
     */

          else {
            await Navigator.of(context).push(
              MaterialPageRoute(
                builder: (_) => const RewardsScreen(),
              ),
            );
          }

      if (!mounted) {
        return;
      }

      // Update badge information when the user returns.

      await _refreshRewardNotifications(
        force: true,
      );
    } catch (_) {
      // Popup failures must not interrupt normal app use.
    } finally {
      _campaignPopupBusy = false;

      _rewardNotifications.releasePopup();

      // Process any reward that arrived while another
      // dialog or rewards screen was open.

      if (mounted && _rewardRefreshPending) {
        _rewardRefreshPending = false;

        unawaited(
          _refreshRewardNotifications(force: true),
        );
      }
    }
  }


  // ==========================================================
// HANDLE HOME, SAVED AND SETTINGS TAB CHANGES
// ==========================================================

  Future<void> _scheduleCampaignPopup(int tab) async {
    _cancelRewardPopupTimer();

    if (!mounted ||
        !_rewardNotificationsReady ||
        !AppFeatures.rewardsEnabled ||
        _currentTab != tab) {
      return;
    }

    await _refreshRewardNotifications();
  }

  Future<void> _completeAppUpdate() async {
    if (_installingUpdate) return;

    _installingUpdate = true;

    try {
      await InAppUpdate.completeFlexibleUpdate();
    } catch (error) {
      debugPrint('Unable to install app update: $error');

      if (!mounted) return;

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text(
            'Could not install the update. Please try again later.',
          ),
        ),
      );
    } finally {
      _installingUpdate = false;
    }
  }

  // ==========================================================================
  // LOAD APP STATE
  // ==========================================================================

  Future<void> _loadAppState() async {
    try {
      final data = await _statusService.getAppState();

      if (data == null) {
        return;
      }

      if (!mounted) return;

      setState(() {
        _whatsappInstalled = data['whatsappInstalled'] == true;

        _businessInstalled = data['businessInstalled'] == true;

        _whatsappConfigured = data['whatsappConfigured'] == true;

        _businessConfigured = data['businessConfigured'] == true;

        _lastSelectedSource = data['lastSelectedSource']?.toString();
      });

      await _selectInitialSource();
    } catch (e) {
      debugPrint('Unable to load app state: $e');
    } finally {
      if (mounted) {
        setState(() {
          _loadingAppState = false;
        });
      }
    }
  }

  // ==========================================================================
  // SELECT INITIAL SOURCE
  // ==========================================================================

  Future<void> _selectInitialSource() async {
    final configuredSources = _configuredSources;

    if (configuredSources.isEmpty) {
      if (!mounted) return;

      setState(() {
        _selectedSource = null;
      });

      return;
    }

    if (_lastSelectedSource != null &&
        configuredSources.contains(_lastSelectedSource)) {
      if (!mounted) return;

      setState(() {
        _selectedSource = _lastSelectedSource;
      });

      await _loadStatuses(_lastSelectedSource!);

      return;
    }

    final source = configuredSources.first;

    if (!mounted) return;

    setState(() {
      _selectedSource = source;
    });

    await _loadStatuses(source);
  }

  bool _isConfigured(String source) {
    if (source == 'business') {
      return _businessConfigured;
    }

    return _whatsappConfigured;
  }

  String _sourceName(String source) {
    if (source == 'business') {
      return 'WhatsApp Business';
    }

    return 'WhatsApp';
  }

  List<String> get _configuredSources {
    final sources = <String>[];

    if (_whatsappInstalled && _whatsappConfigured) {
      sources.add('whatsapp');
    }

    if (_businessInstalled && _businessConfigured) {
      sources.add('business');
    }

    return sources;
  }

  // ==========================================================================
  // OPEN WHATSAPP
  // ==========================================================================

  Future<void> _openWhatsApp() async {
    final l10n = AppLocalizations.of(context)!;

    final source = _selectedSource;

    if (source == null) {
      return;
    }

    try {
      final opened = await _statusService.openWhatsApp(source);

      if (!mounted) return;

      if (!opened) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(l10n.sourceNotInstalled(_sourceName(source))),
            behavior: SnackBarBehavior.floating,
          ),
        );
      }
    } catch (e) {
      debugPrint('Unable to open WhatsApp: $e');

      if (!mounted) return;

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(l10n.unableToOpenWhatsApp),
          behavior: SnackBarBehavior.floating,
        ),
      );
    }
  }

  // ==========================================================================
  // SETUP SOURCE
  // ==========================================================================

  Future<void> _setupSource(String source) async {
    final l10n = AppLocalizations.of(context)!;

    try {
      final success = await StatusAccessSetup.show(
        context: context,
        statusService: _statusService,
        source: source,
      );

      if (!mounted) {
        return;
      }

      if (success) {
        await _loadAppState();

        if (!mounted) {
          return;
        }

        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(l10n.sourceStatusAccessReady(_sourceName(source))),
            behavior: SnackBarBehavior.floating,
          ),
        );
      } else {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(l10n.pleaseSelectStatusesFolder),
            behavior: SnackBarBehavior.floating,
          ),
        );
      }
    } catch (e) {
      if (!mounted) {
        return;
      }

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(l10n.unableToSetUpStatusAccess(e.toString())),
          behavior: SnackBarBehavior.floating,
        ),
      );
    }
  }

  // ==========================================================================
  // LOAD STATUSES
  // ==========================================================================

  Future<void> _loadStatuses(String source) async {
    if (!_isConfigured(source)) {
      return;
    }

    if (mounted) {
      setState(() {
        _loadingStatuses = true;
      });
    }

    try {
      final statuses = await _statusService.getStatuses(source);

      statuses.sort((a, b) {
        final aTime = int.tryParse(a['lastModified']?.toString() ?? '') ?? 0;

        final bTime = int.tryParse(b['lastModified']?.toString() ?? '') ?? 0;

        return bTime.compareTo(aTime);
      });

      final openedUris = await _statusService.getOpenedStatusUris(source);

      final downloadedUris = await _statusService.getDownloadedStatusUris(
        source,
      );

      if (!mounted) return;

      setState(() {
        _statuses = statuses;

        _openedStatusUris
          ..clear()
          ..addAll(openedUris);

        _downloadedStatusUris
          ..clear()
          ..addAll(downloadedUris);
      });
    } catch (e) {
      debugPrint('Unable to load statuses: $e');
    } finally {
      if (mounted) {
        setState(() {
          _loadingStatuses = false;
        });
      }
    }
  }

  // ==========================================================================
  // LOAD SAVED STATUSES
  // ==========================================================================

  Future<void> _loadSavedStatuses() async {
    try {
      await SavedFolderStore.instance.initialize();

      final saved = await _statusService.getSavedStatuses();

      if (!mounted) return;

      setState(() {
        _savedStatuses = saved;
      });

      SavedLibraryPage.refreshMedia();
    } catch (error) {
      debugPrint('Unable to load saved statuses: $error');
    }
  }

  // ==========================================================================
  // SELECT SOURCE
  // ==========================================================================

  Future<void> _selectSource(String source) async {
    if (!_configuredSources.contains(source)) {
      return;
    }

    if (!mounted) return;

    setState(() {
      _selectedSource = source;
    });

    try {
      await _statusService.setLastSelectedSource(source);
    } catch (e) {
      debugPrint('Unable to save selected source: $e');
    }

    await _loadStatuses(source);
  }

  Future<void> _handleSettingsSource(String source) async {
    if (_isConfigured(source)) {
      await _selectSource(source);
      return;
    }

    await _setupSource(source);
  }

  void _onNavigationSwipeStart(DragStartDetails details) {
    _navigationSwipeDistance = 0;
  }

  void _onNavigationSwipeUpdate(DragUpdateDetails details) {
    _navigationSwipeDistance += details.delta.dx;
  }

  void _onNavigationSwipeEnd(DragEndDetails details) {
    final distance = _navigationSwipeDistance;
    final velocity = details.primaryVelocity ?? 0;

    _navigationSwipeDistance = 0;

    if (!mounted || !_pageController.hasClients) return;
    if (_tabTransitionBusy) return;

    final isFastSwipe = velocity.abs() >= 500;
    final isLongSwipe = distance.abs() >= 60;

    // Ignore small or incomplete gestures.
    if (!isFastSwipe && !isLongSwipe) return;

    final direction = isFastSwipe ? velocity : distance;

    final isRtl = Directionality.of(context) == TextDirection.rtl;

    final moveForward = isRtl ? direction > 0 : direction < 0;

    final targetPage = moveForward ? _currentPage + 1 : _currentPage - 1;

    if (targetPage < 0 || targetPage > 5) return;

    _goToPage(targetPage);
  }

  // ==========================================================================
  // BOTTOM NAVIGATION
  // ==========================================================================

  Future<void> _goToPage(int page) async {
    if (!mounted || !_pageController.hasClients) return;
    if (_tabTransitionBusy) return;
    if (page < 0 || page > 5) return;

    final actualPage = _pageController.page ?? _currentPage.toDouble();

    // Ignore taps on the currently selected page.
    if ((actualPage - page).abs() < 0.01) return;

    // Show an interstitial at an eligible navigation
    // transition after a successful new save.
    if (_newStatusSavedThisSession &&
        !_campaignPopupBusy &&
        !_checkingForUpdate &&
        !_installingUpdate &&
        WidgetsBinding.instance.lifecycleState == AppLifecycleState.resumed &&
        ModalRoute.of(context)?.isCurrent == true) {
      _tabTransitionBusy = true;

      try {
        await AdsService.instance.showNavigationAdIfReady();
      } catch (error) {
        debugPrint('Navigation ad error: $error');
      } finally {
        _tabTransitionBusy = false;
      }

      if (!mounted || !_pageController.hasClients) return;
      if (ModalRoute.of(context)?.isCurrent != true) return;
    }

    // Continue to the requested destination.
    final currentPage = _pageController.page ?? _currentPage.toDouble();

    if ((currentPage - page).abs() > 1.01) {
      _pageController.jumpToPage(page);
    } else {
      await _pageController.animateToPage(
        page,
        duration: const Duration(milliseconds: 280),
        curve: Curves.easeInOutCubic,
      );
    }
  }

  void _recordCurrentScreen() {
    final screen = switch (_currentTab) {
      0 => 'status_home',
      1 => 'saved',
      2 => 'settings',
      _ => null,
    };

    if (screen != null) {
      AppActivityService.instance.screenViewed(screen);
    }
  }

  void _onSwipePageChanged(int page) {
    if (!mounted) return;

    final previousTab = _currentTab;

    SavedLibraryPage.dismissSelection();

    setState(() {
      _currentPage = page;

      if (page <= 1) {
        _currentTab = 0;
        _statusFilter = page == 0 ? 'images' : 'videos';
      } else if (page <= 4) {
        _currentTab = 1;

        _savedFilter = page == 2
            ? 'images'
            : page == 3
            ? 'videos'
            : 'folders';
      } else {
        _currentTab = 2;
      }
    });

    if (_currentTab != previousTab) {
      _recordCurrentScreen();
      _scheduleCampaignPopup(_currentTab);
    }
  }

  Future<void> _changeTab(int index) async {
    if (_tabTransitionBusy) return;

    switch (index) {
      case 0:
        // Returning from Saved or Settings preserves
        // the previous filter.
        // Tapping Statuses while already there
        // returns to Photos.
        final page = _currentTab == 0 ? 0 : (_statusFilter == 'videos' ? 1 : 0);

        await _goToPage(page);
        break;

      case 1:
        final filter = _pendingSavedFilter ?? _savedFilter;

        _pendingSavedFilter = null;

        final page = switch (filter) {
          'videos' => 3,
          'folders' => 4,
          _ => 2,
        };

        await _goToPage(page);
        break;

      case 2:
        await _goToPage(5);
        break;
    }
  }

  // ==========================================================================
  // FILTER
  // ==========================================================================

  List<Map<String, dynamic>> _filterMedia(
    List<Map<String, dynamic>> items,
    String filter,
  ) {
    return items.where((status) {
      final mime = (status['mimeType'] ?? '').toString().toLowerCase();

      if (filter == 'videos') {
        return mime.startsWith('video/') || _isVideo(status);
      }

      if (filter == 'images') {
        return mime.startsWith('image/');
      }

      return false;
    }).toList();
  }

  // ==========================================================================
  // VIDEO CHECK
  // ==========================================================================

  bool _isVideo(Map<String, dynamic> status) {
    final mime = (status['mimeType'] ?? '').toString().toLowerCase();

    if (mime.startsWith('video/')) {
      return true;
    }

    final name = (status['name'] ?? '').toString().toLowerCase();

    return name.endsWith('.mp4') ||
        name.endsWith('.3gp') ||
        name.endsWith('.mkv') ||
        name.endsWith('.webm') ||
        name.endsWith('.mov');
  }

  // ==========================================================================
  // STATUS OPENED CHECK
  // ==========================================================================

  bool _isStatusNew(Map<String, dynamic> status) {
    final uri = status['uri']?.toString() ?? '';

    if (uri.isEmpty) {
      return false;
    }

    return !_openedStatusUris.contains(uri);
  }

  // ==========================================================================
  // STATUS DOWNLOADED CHECK
  // ==========================================================================

  bool _isStatusDownloaded(Map<String, dynamic> status) {
    final uri = status['uri']?.toString() ?? '';

    if (uri.isEmpty) {
      return false;
    }

    return _downloadedStatusUris.contains(uri);
  }

  // ==========================================================================
  // MARK STATUS DOWNLOADED
  // ==========================================================================

  Future<void> _markStatusDownloaded(Map<String, dynamic> status) async {
    final source = _selectedSource;

    final uri = status['uri']?.toString() ?? '';

    if (source == null || uri.isEmpty) {
      return;
    }

    await _statusService.markStatusDownloaded(source: source, uri: uri);

    if (!mounted) {
      return;
    }

    setState(() {
      _downloadedStatusUris.add(uri);
    });
  }

  // ==========================================================================
  // OPEN STATUS
  // ==========================================================================

  Future<void> _openStatus(
    Map<String, dynamic> status, {
    bool isSavedItem = false,
  }) async {
    final l10n = AppLocalizations.of(context)!;

    // Cancel any pending popup before opening a status.
    _cancelRewardPopupTimer();

    _statusViewerOpen = true;

    try {
      final path = await _statusService.prepareStatus(
        uri: status['uri'],
        name: status['name'],
      );

      if (path == null || path.isEmpty) {
        throw Exception('Unable to prepare status');
      }

      final source = _selectedSource;

      if (source == null) {
        throw Exception('No WhatsApp source selected');
      }

      final uri = status['uri']?.toString() ?? '';

      if (uri.isNotEmpty) {
        await _statusService.markStatusOpened(source: source, uri: uri);

        if (mounted) {
          setState(() {
            _openedStatusUris.add(uri);
          });
        }
      }

      if (!mounted) return;

      await Navigator.of(context).push(
        MaterialPageRoute(
          builder: (_) => StatusView(
            filePath: path,
            status: status,
            isVideo: _isVideo(status),
            isSavedItem: isSavedItem,
            source: source,
            onSaved: () {
              _markStatusDownloaded(status);
            },
            onNewSave: () {
              if (!mounted) return;

              setState(() {
                _newStatusSavedThisSession = true;

                _pendingSavedFilter = _isVideo(status) ? 'videos' : 'images';
              });

              AdsService.instance.preloadNavigationAd();
            },
          ),
        ),
      );

      await _loadSavedStatuses();
    } catch (e) {
      debugPrint('Unable to open status: $e');

      if (!mounted) return;

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(l10n.unableToOpenStatus(e.toString())),
          behavior: SnackBarBehavior.floating,
        ),
      );
    } finally {
      _statusViewerOpen = false;

      if (mounted && _rewardNotificationsReady && AppFeatures.rewardsEnabled) {
        if (_rewardNotifications.hasConfirmedNewRewards) {
          unawaited(_refreshRewardNotifications(force: true));
        } else {
          unawaited(_scheduleCampaignPopup(_currentTab));
        }
      }
    }
  }

  // ==========================================================================
  // THUMBNAIL CACHE
  // ==========================================================================

  void _cacheThumbnail(String uri, Uint8List bytes) {
    if (_thumbnailCache.length >= 100 && !_thumbnailCache.containsKey(uri)) {
      _thumbnailCache.remove(_thumbnailCache.keys.first);
    }

    _thumbnailCache[uri] = bytes;
  }

  // ==========================================================================
  // SETUP CONTENT
  // ==========================================================================

  Widget _buildSetupContent() {
    final l10n = AppLocalizations.of(context)!;

    return Center(
      child: FilledButton.icon(
        icon: const Icon(Icons.folder_open),
        label: Text(l10n.setUpStatusAccess),
        onPressed: () async {
          await Navigator.of(context).push(
            MaterialPageRoute<void>(
              builder: (setupContext) => StatusSourceSetupScreen(
                onComplete: () {
                  Navigator.of(setupContext).pop();
                },
              ),
            ),
          );

          if (!mounted) return;

          await _loadAppState();
        },
      ),
    );
  }

  // ==========================================================================
  // SOURCE SELECTOR
  // ==========================================================================

  Widget _buildSourceSelector() {
    final source = _selectedSource;
    final configuredSources = _configuredSources;

    if (source == null || !configuredSources.contains(source)) {
      return const SizedBox.shrink();
    }

    // Only one source is configured.
    if (configuredSources.length == 1) {
      return Padding(
        padding: const EdgeInsets.only(right: 4),
        child: Center(
          child: Text(
            source == 'business' ? 'Business' : 'WhatsApp',
            style: const TextStyle(
              color: Colors.white,
              fontWeight: FontWeight.w700,
            ),
          ),
        ),
      );
    }

    // Both WhatsApp and WhatsApp Business are configured.
    return Padding(
      padding: const EdgeInsets.only(right: 4),
      child: PopupMenuButton<String>(
        onSelected: _selectSource,
        itemBuilder: (context) {
          return configuredSources.map((item) {
            final selected = item == _selectedSource;

            return PopupMenuItem<String>(
              value: item,
              child: Row(
                children: [
                  const Icon(
                    Icons.chat_rounded,
                    size: 20,
                    color: AppColors.primaryDark,
                  ),

                  const SizedBox(width: 10),

                  Expanded(
                    child: Text(item == 'business' ? 'Business' : 'WhatsApp'),
                  ),

                  if (selected)
                    const Icon(
                      Icons.check,
                      size: 20,
                      color: AppColors.primaryDark,
                    ),
                ],
              ),
            );
          }).toList();
        },
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 7),
          decoration: BoxDecoration(
            color: Colors.white.withValues(alpha: 0.18),
            borderRadius: BorderRadius.circular(10),
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                source == 'business' ? 'Business' : 'WhatsApp',
                style: const TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.w700,
                ),
              ),

              const SizedBox(width: 3),

              const Icon(
                Icons.keyboard_arrow_down,
                color: Colors.white,
                size: 20,
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildRefreshButton() {
    final source = _selectedSource;

    if (source == null || !_isConfigured(source)) {
      return const SizedBox.shrink();
    }

    return IconButton(
      onPressed: _loadingStatuses
          ? null
          : () {
              _loadStatuses(source);
            },
      icon: _loadingStatuses
          ? const SizedBox(
              width: 20,
              height: 20,
              child: CircularProgressIndicator(
                strokeWidth: 2,
                valueColor: AlwaysStoppedAnimation<Color>(Colors.white),
              ),
            )
          : const Icon(Icons.refresh, color: Colors.white),
    );
  }

  // ==========================================================================
  // MEDIA GRID
  // ==========================================================================

  Widget _buildMediaGrid({
    required List<Map<String, dynamic>> items,
    required bool loading,
    required Future<void> Function() onRefresh,
    required String emptyTitle,
    required String emptyMessage,
    bool showStatusInstructions = false,
    bool showDownloadButton = true,
    bool isSavedItem = false,
  }) {
    if (items.isEmpty) {
      if (loading) {
        return const SizedBox.expand();
      }

      return _buildEmptyMediaState(
        onRefresh: onRefresh,
        title: emptyTitle,
        message: emptyMessage,
        showStatusInstructions: showStatusInstructions,
      );
    }

    return RefreshIndicator(
      color: AppColors.primaryDark,
      onRefresh: onRefresh,
      child: GridView.builder(
        physics: const AlwaysScrollableScrollPhysics(),
        padding: const EdgeInsets.fromLTRB(16, 8, 16, 24),
        cacheExtent: 800,
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2,
          crossAxisSpacing: 10,
          mainAxisSpacing: 10,
          childAspectRatio: 1.05,
        ),
        itemCount: items.length,
        itemBuilder: (context, index) {
          final status = items[index];

          final uri = status['uri']?.toString() ?? 'status_$index';

          return KeyedSubtree(
            key: ValueKey(uri),
            child: _buildMediaTile(
              status,
              showDownloadButton: showDownloadButton,
              isSavedItem: isSavedItem,
            ),
          );
        },
      ),
    );
  }

  // ==========================================================================
  // MEDIA TILE
  // ==========================================================================

  Widget _buildMediaTile(
    Map<String, dynamic> status, {
    bool showDownloadButton = true,
    bool isSavedItem = false,
  }) {
    final uri = status['uri']?.toString() ?? '';

    final isVideo = _isVideo(status);

    return GestureDetector(
      onTap: () {
        _openStatus(status, isSavedItem: isSavedItem);
      },
      child: ClipRRect(
        borderRadius: BorderRadius.circular(16),
        child: Stack(
          fit: StackFit.expand,
          children: [
            StatusThumbnail(
              status: status,
              cachedBytes: _thumbnailCache[uri],
              statusService: _statusService,
              onLoaded: (bytes) {
                _cacheThumbnail(uri, bytes);
              },
            ),

            if (isVideo)
              Center(
                child: Container(
                  width: 50,
                  height: 50,
                  decoration: BoxDecoration(
                    color: Colors.black.withValues(alpha: 0.55),
                    shape: BoxShape.circle,
                  ),
                  child: const Icon(
                    Icons.play_arrow,
                    color: Colors.white,
                    size: 30,
                  ),
                ),
              ),

            if (showDownloadButton)
              Positioned(
                bottom: 10,
                right: 10,
                child: Material(
                  color: _isStatusDownloaded(status)
                      ? AppColors.primary
                      : AppColors.primaryDark,
                  shape: const CircleBorder(),
                  elevation: 3,
                  shadowColor: Colors.black.withValues(alpha: 0.25),
                  child: InkWell(
                    customBorder: const CircleBorder(),
                    onTap: () {
                      _openStatus(status, isSavedItem: isSavedItem);
                    },
                    child: SizedBox(
                      width: 35,
                      height: 35,
                      child: Icon(
                        _isStatusDownloaded(status)
                            ? Icons.check_rounded
                            : Icons.download_rounded,
                        color: Colors.white,
                        size: 22,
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

  // ==========================================================================
  // EMPTY STATE
  // ==========================================================================

  Widget _buildEmptyMediaState({
    required Future<void> Function() onRefresh,
    required String title,
    required String message,
    bool showStatusInstructions = false,
  }) {
    final l10n = AppLocalizations.of(context)!;

    final isBusiness = _selectedSource == 'business';

    final whatsappName = isBusiness ? 'WhatsApp Business' : 'WhatsApp';

    return RefreshIndicator(
      color: AppColors.primaryDark,
      onRefresh: onRefresh,
      child: ListView(
        physics: const AlwaysScrollableScrollPhysics(),
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 32),
        children: [
          const SizedBox(height: 20),

          Icon(
            Icons.photo_library_outlined,
            size: 58,
            color: AppColors.primary,
          ),

          const SizedBox(height: 16),

          Text(
            title,
            textAlign: TextAlign.center,
            style: const TextStyle(fontSize: 19, fontWeight: FontWeight.w700),
          ),

          const SizedBox(height: 8),

          Text(
            message,
            textAlign: TextAlign.center,
            style: const TextStyle(color: AppColors.textSecondary, height: 1.4),
          ),

          if (showStatusInstructions) ...[
            const SizedBox(height: 28),

            Container(
              padding: const EdgeInsets.all(18),
              decoration: BoxDecoration(
                color: AppColors.surface,
                borderRadius: BorderRadius.circular(16),
                border: Border.all(color: AppColors.divider),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    l10n.howToSaveAStatus,
                    style: const TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w700,
                      color: Colors.black,
                    ),
                  ),

                  const SizedBox(height: 18),

                  _buildInstructionStep(
                    number: '1',
                    title: l10n.viewAStatusOn(whatsappName),
                    description: l10n.openSourceAndViewStatus(whatsappName),
                  ),

                  const SizedBox(height: 18),

                  _buildInstructionStep(
                    number: '2',
                    title: l10n.openSaveStatusly,
                    description: l10n.returnToSaveStatuslyAfterViewing,
                  ),

                  const SizedBox(height: 18),

                  _buildInstructionStep(
                    number: '3',
                    title: l10n.saveOrDownloadTheStatus,
                    description: l10n.viewedStatusWillAppearHere,
                  ),
                ],
              ),
            ),

            const SizedBox(height: 22),

            SizedBox(
              width: double.infinity,
              child: FilledButton.icon(
                onPressed: _openWhatsApp,
                icon: const Icon(Icons.open_in_new),
                label: Text(l10n.openSource(whatsappName)),
                style: FilledButton.styleFrom(
                  backgroundColor: AppColors.primary,
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(vertical: 14),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
              ),
            ),
          ],
        ],
      ),
    );
  }

  Widget _buildInstructionStep({
    required String number,
    required String title,
    required String description,
  }) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          width: 30,
          height: 30,
          alignment: Alignment.center,
          decoration: BoxDecoration(
            color: AppColors.primary,
            shape: BoxShape.circle,
          ),
          child: Text(
            number,
            style: const TextStyle(
              color: Colors.white,
              fontWeight: FontWeight.w700,
            ),
          ),
        ),

        const SizedBox(width: 12),

        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                title,
                style: const TextStyle(
                  fontSize: 14.5,
                  fontWeight: FontWeight.w700,
                  color: AppColors.textPrimary,
                ),
              ),

              const SizedBox(height: 4),

              Text(
                description,
                style: const TextStyle(
                  fontSize: 13,
                  color: AppColors.textSecondary,
                  height: 1.4,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  // ==========================================================================
  // STATUSES TAB
  // ==========================================================================

  Widget _buildStatusesTab(String filter) {
    final l10n = AppLocalizations.of(context)!;

    if (_loadingAppState) {
      return const Center(child: CircularProgressIndicator());
    }

    final source = _selectedSource;

    if (source == null || !_isConfigured(source)) {
      return _buildSetupContent();
    }

    final showingVideos = filter == 'videos';

    return _buildMediaGrid(
      items: _filterMedia(_statuses, filter),
      loading: _loadingStatuses,
      onRefresh: () => _loadStatuses(source),
      emptyTitle: showingVideos ? l10n.noVideosFound : l10n.noImagesFound,
      emptyMessage: showingVideos
          ? l10n.videoStatusesWillAppearHere
          : l10n.imageStatusesWillAppearHere,
      showStatusInstructions: true,
    );
  }

  // ==========================================================================
  // SAVED TAB
  // ==========================================================================

  Widget _buildSavedTab(String filter) {
    return SavedLibraryPage(
      key: ValueKey('saved_$filter'),
      filter: filter,
      onMediaChanged: _loadSavedStatuses,
    );
  }

  // ==========================================================================
  // CONFIRM EXIT
  // ==========================================================================

  Future<bool> _confirmExit() async {
    final l10n = AppLocalizations.of(context)!;

    final shouldExit = await showDialog<bool>(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: Text(
            l10n.exitStatusly,
            style: const TextStyle(fontWeight: FontWeight.w700),
          ),
          content: Text(l10n.areYouSureYouWantToCloseTheApp),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.of(context).pop(false);
              },
              child: Text(l10n.cancel),
            ),
            FilledButton(
              onPressed: () {
                Navigator.of(context).pop(true);
              },
              child: Text(l10n.exit),
            ),
          ],
        );
      },
    );

    return shouldExit ?? false;
  }

  // ==========================================================================
  // BUILD
  // ==========================================================================

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;

    final showingStatuses = _currentTab == 0;

    final showingSaved = _currentTab == 1;

    return PopScope(
      canPop: false,
      onPopInvokedWithResult: (didPop, result) async {
        if (didPop) return;

        // Back first closes selection rather than exiting the app.
        if (SavedLibraryPage.dismissSelection()) return;

        final shouldExit = await _confirmExit();

        if (shouldExit) {
          SystemNavigator.pop();
        }
      },
      child: Scaffold(
        // ======================================================================
        // APP BAR
        // ======================================================================
        appBar: AppBar(
          centerTitle: false,
          titleSpacing: 10,

          title: showingStatuses
              ? Semantics(
                  label: l10n.appName,
                  excludeSemantics: true,
                  child: FittedBox(
                    fit: BoxFit.scaleDown,
                    alignment: Alignment.centerLeft,
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        // Monkey mascot
                        Image.asset(
                          'assets/images/appbar_monkey.png',
                          width: 57,
                          height: 38,
                          fit: BoxFit.contain,
                        ),

                        const SizedBox(width: 7),

                        // StatusMonkey brand name
                        const Column(
                          mainAxisSize: MainAxisSize.min,
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'STATUS',
                              style: TextStyle(
                                color: Colors.white,
                                fontSize: 12,
                                fontWeight: FontWeight.w800,
                                letterSpacing: 2.8,
                                height: 1.1,
                              ),
                            ),

                            Text(
                              'Monkey',
                              style: TextStyle(
                                color: Color(0xFF8DF5A5),
                                fontSize: 21,
                                fontWeight: FontWeight.w900,
                                letterSpacing: -0.6,
                                height: 1.1,
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                )
              : Text(
                  showingSaved ? l10n.savedStatusesTitle : l10n.settings,
                  style: const TextStyle(fontWeight: FontWeight.w700),
                ),

          actions: [
            if (showingStatuses) ...[
              _buildSourceSelector(),

              _buildRefreshButton(),

              IconButton(
                tooltip: l10n.openWhatsAppTooltip,
                onPressed: _openWhatsApp,
                icon: const Icon(Icons.mark_chat_unread),
              ),

              const SizedBox(width: 4),
            ],
          ],
        ),

        // ======================================================================
        // BODY
        // ======================================================================
        body: Column(
          children: [
            if (_currentTab == 1)
              ListenableBuilder(
                listenable: SavedFolderStore.instance,
                builder: (context, _) {
                  final folderStore = SavedFolderStore.instance;
                  var imagesCount = 0;
                  var videosCount = 0;

                  for (final item in _savedStatuses) {
                    final uri = item['uri']?.toString() ?? '';

                    if (folderStore.folderFor(uri) != null) continue;

                    if (_isVideo(item)) {
                      videosCount++;
                    } else {
                      imagesCount++;
                    }
                  }

                  return SavedFilterBar(
                    selected: _savedFilter == 'folders'
                        ? 2
                        : _savedFilter == 'videos'
                        ? 1
                        : 0,
                    imagesCount: imagesCount,
                    videosCount: videosCount,
                    onChanged: (index) {
                      _goToPage(index + 2);
                    },
                  );
                },
              )
            else if (_currentTab == 0 &&
                !_loadingAppState &&
                _selectedSource != null &&
                _isConfigured(_selectedSource!)) ...[
              const SizedBox(height: 8),

              MediaFilterBar(
                selectedFilter: _statusFilter,
                onChanged: (value) {
                  _goToPage(value == 'videos' ? 1 : 0);
                },
                imagesCount: _filterMedia(
                  _statuses.where(_isStatusNew).toList(),
                  'images',
                ).length,
                videosCount: _filterMedia(
                  _statuses.where(_isStatusNew).toList(),
                  'videos',
                ).length,
              ),

              const SizedBox(height: 4),
            ],

            Expanded(
              child: ListenableBuilder(
                listenable: AdsService.instance,
                builder: (context, child) {
                  final interceptSwipe =
                      _newStatusSavedThisSession &&
                      AdsService.instance.navigationAdReady &&
                      !_campaignPopupBusy &&
                      !_checkingForUpdate &&
                      !_installingUpdate;

                  return GestureDetector(
                    behavior: HitTestBehavior.translucent,

                    onHorizontalDragStart: interceptSwipe
                        ? _onNavigationSwipeStart
                        : null,

                    onHorizontalDragUpdate: interceptSwipe
                        ? _onNavigationSwipeUpdate
                        : null,

                    onHorizontalDragEnd: interceptSwipe
                        ? _onNavigationSwipeEnd
                        : null,

                    onHorizontalDragCancel: interceptSwipe
                        ? () {
                            _navigationSwipeDistance = 0;
                          }
                        : null,

                    child: PageView(
                      controller: _pageController,

                      physics: interceptSwipe
                          ? const NeverScrollableScrollPhysics()
                          : const PageScrollPhysics(),

                      onPageChanged: _onSwipePageChanged,

                      children: [
                        _buildStatusesTab('images'),
                        _buildStatusesTab('videos'),

                        _buildSavedTab('images'),
                        _buildSavedTab('videos'),
                        _buildSavedTab('folders'),

                        SettingsScreen(
                          statusService: _statusService,
                          whatsappInstalled: _whatsappInstalled,
                          businessInstalled: _businessInstalled,
                          whatsappConfigured: _whatsappConfigured,
                          businessConfigured: _businessConfigured,
                          onSelectSource: _handleSettingsSource,
                          onOpenWhatsApp: _openWhatsApp,
                          onLanguageChanged: widget.onLanguageChanged,
                        ),
                      ],
                    ),
                  );
                },
              ),
            ),
          ],
        ),

        // ======================================================================
        // BOTTOM NAVIGATION
        // ======================================================================
        bottomNavigationBar: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            if (_currentTab == 0 || _currentTab == 1 || _currentTab == 2)
              const StatuslyBanner(),

            NavigationBar(
              selectedIndex: _currentTab,
              onDestinationSelected: _changeTab,
              destinations: [
                NavigationDestination(
                  icon: const StatusIcon(),
                  selectedIcon: const StatusIcon(selected: true),
                  label: l10n.statuses,
                ),
                NavigationDestination(
                  icon: const Icon(Icons.download_outlined, size: 37),
                  selectedIcon: const Icon(Icons.download, size: 37),
                  label: l10n.saved,
                ),
                NavigationDestination(
                  icon: const RewardCountBadge(
                    child: Icon(Icons.settings_outlined),
                  ),
                  selectedIcon: const RewardCountBadge(
                    child: Icon(Icons.settings),
                  ),
                  label: l10n.settings,
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
