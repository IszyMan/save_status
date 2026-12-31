import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:google_mobile_ads/google_mobile_ads.dart';

class AdsService extends ChangeNotifier {
  AdsService._();

  static final AdsService instance = AdsService._();

  // Keep Google's sample banner while testing consent.
  static const String bannerAdUnitId =
      'ca-app-pub-8948190790473049/8354903552';


  static const String _interstitialAdUnitId = kReleaseMode
      ? 'ca-app-pub-8948190790473049/5607450120'
      : 'ca-app-pub-3940256099942544/1033173712';

  InterstitialAd? _navigationAd;
  DateTime? _navigationAdLoadedAt;
  bool _loadingNavigationAd = false;
  bool _navigationAdShownThisSession = false;
  int _navigationAdGeneration = 0;


  static const String _samsungTestDeviceId =
      'C04C51AC1E64414B15E2B29D774D8E7C';

  // These flags have no effect in profile or release builds.
  static const bool _testEuropeanConsent =
      kDebugMode &&
          bool.fromEnvironment(
            'TEST_EEA_CONSENT',
            defaultValue: false,
          );

  static const bool _resetConsentForTesting =
      _testEuropeanConsent &&
          bool.fromEnvironment(
            'RESET_TEST_CONSENT',
            defaultValue: false,
          );

  Future<void>? _initializationFuture;

  bool _sdkInitialized = false;
  bool _canShowAds = false;
  bool _privacyOptionsRequired = false;
  bool _busy = false;

  bool get canShowAds => _canShowAds;
  bool get privacyOptionsRequired => _privacyOptionsRequired;
  bool get busy => _busy;

  bool get navigationAdReady =>
      _canShowAds &&
          !_busy &&
          !_navigationAdShownThisSession &&
          _navigationAd != null &&
          _navigationAdLoadedAt != null;

  bool get _supported =>
      !kIsWeb && defaultTargetPlatform == TargetPlatform.android;

  Future<void> initialize() {
    if (!_supported) {
      return Future<void>.value();
    }

    return _initializationFuture ??= _initialize();
  }

  Future<void> _initialize() async {
    _busy = true;
    _canShowAds = false;
    notifyListeners();

    try {
      if (kDebugMode) {
        await MobileAds.instance.updateRequestConfiguration(
          RequestConfiguration(
            testDeviceIds: [
              _samsungTestDeviceId,
            ],
          ),
        );
      }

      // Only reset when explicitly requested for a consent test.
      // Normal launches preserve the user's previous choices.
      if (_resetConsentForTesting) {
        await ConsentInformation.instance.reset();
      }

      final updated = await _updateConsentInformation();

      if (updated) {
        await _showConsentFormIfRequired();
      }

      // UMP may retain a usable previous decision if an update fails.
      await _refreshAdPermission();
    } catch (error) {
      _canShowAds = false;
      debugPrint('Ads initialization failed: $error');
    } finally {
      _busy = false;
      notifyListeners();
      preloadNavigationAd();
    }
  }

  ConsentRequestParameters _consentRequestParameters() {
    if (_testEuropeanConsent) {
      return ConsentRequestParameters(
        consentDebugSettings: ConsentDebugSettings(
          debugGeography: DebugGeography.debugGeographyEea,
          testIdentifiers: [
            _samsungTestDeviceId,
          ],
        ),
      );
    }

    return ConsentRequestParameters();
  }

  Future<bool> _updateConsentInformation() {
    final completer = Completer<bool>();

    ConsentInformation.instance.requestConsentInfoUpdate(
      _consentRequestParameters(),
          () {
        if (!completer.isCompleted) {
          completer.complete(true);
        }
      },
          (error) {
        debugPrint(
          'Consent update failed: '
              '${error.errorCode}: ${error.message}',
        );

        if (!completer.isCompleted) {
          completer.complete(false);
        }
      },
    );

    return completer.future;
  }

  Future<void> _showConsentFormIfRequired() {
    final completer = Completer<void>();

    ConsentForm.loadAndShowConsentFormIfRequired((error) {
      if (error != null) {
        debugPrint(
          'Consent form failed: '
              '${error.errorCode}: ${error.message}',
        );
      }

      if (!completer.isCompleted) {
        completer.complete();
      }
    });

    return completer.future;
  }

  Future<void> _refreshAdPermission() async {
    _canShowAds = false;

    final privacyStatus = await ConsentInformation.instance
        .getPrivacyOptionsRequirementStatus();

    _privacyOptionsRequired =
        privacyStatus == PrivacyOptionsRequirementStatus.required;

    final allowed = await ConsentInformation.instance.canRequestAds();

    if (kDebugMode) {
      debugPrint(
        'Ads consent: canRequestAds=$allowed, '
            'privacyOptionsRequired=$_privacyOptionsRequired, '
            'testEEA=$_testEuropeanConsent',
      );
    }

    if (!allowed) {
      return;
    }

    if (!_sdkInitialized) {
      await MobileAds.instance.initialize();
      _sdkInitialized = true;
    }

    _canShowAds = true;
  }


  void preloadNavigationAd() {
    if (!_supported ||
        !_canShowAds ||
        _busy ||
        _loadingNavigationAd ||
        _navigationAdShownThisSession ||
        _navigationAd != null ||
        _interstitialAdUnitId.isEmpty) {
      return;
    }

    _loadingNavigationAd = true;
    final generation = _navigationAdGeneration;

    unawaited(_loadNavigationAd(generation));
  }

  Future<void> _loadNavigationAd(int generation) async {
    try {
      await InterstitialAd.load(
        adUnitId: _interstitialAdUnitId,
        request: const AdRequest(),
        adLoadCallback: InterstitialAdLoadCallback(
          onAdLoaded: (ad) {
            if (generation != _navigationAdGeneration) {
              unawaited(ad.dispose());
              return;
            }

            _loadingNavigationAd = false;

            if (!_canShowAds || _navigationAdShownThisSession) {
              unawaited(ad.dispose());
              return;
            }

            _navigationAd = ad;
            _navigationAdLoadedAt = DateTime.now();
            notifyListeners();
          },
          onAdFailedToLoad: (error) {
            if (generation != _navigationAdGeneration) return;

            _loadingNavigationAd = false;
            debugPrint('Navigation interstitial load failed: $error');
          },
        ),
      );
    } catch (error) {
      if (generation != _navigationAdGeneration) return;

      _loadingNavigationAd = false;
      debugPrint('Unable to request navigation interstitial: $error');
    }
  }

  void _clearNavigationAd() {
    _navigationAdGeneration++;
    _loadingNavigationAd = false;

    final ad = _navigationAd;
    _navigationAd = null;
    _navigationAdLoadedAt = null;

    if (ad != null) unawaited(ad.dispose());
  }

  Future<void> showNavigationAdIfReady() async {
    if (!_canShowAds || _busy || _navigationAdShownThisSession) {
      return;
    }

    final ad = _navigationAd;
    final loadedAt = _navigationAdLoadedAt;

    if (ad == null || loadedAt == null) {
      preloadNavigationAd();
      return;
    }

    if (DateTime.now().difference(loadedAt) >= const Duration(minutes: 55)) {
      _clearNavigationAd();
      preloadNavigationAd();
      return;
    }

    _navigationAd = null;
    _navigationAdLoadedAt = null;
    _busy = true;
    notifyListeners();

    final completion = Completer<void>();

    void finish() {
      if (completion.isCompleted) return;

      completion.complete();
      unawaited(ad.dispose());
    }

    ad.fullScreenContentCallback = FullScreenContentCallback<InterstitialAd>(
      onAdShowedFullScreenContent: (_) {
        _navigationAdShownThisSession = true;
      },
      onAdDismissedFullScreenContent: (_) => finish(),
      onAdFailedToShowFullScreenContent: (_, error) {
        debugPrint('Navigation interstitial show failed: $error');
        finish();
      },
    );

    try {
      await ad.show();
      await completion.future;
    } catch (error) {
      debugPrint('Unable to show navigation interstitial: $error');
      finish();
    } finally {
      _busy = false;
      notifyListeners();
      preloadNavigationAd();
    }
  }

  Future<bool> showPrivacyOptions() async {
    if (!_supported || _busy || !_privacyOptionsRequired) {
      return false;
    }

    _busy = true;

    // Remove existing banners while privacy choices are edited.
    _canShowAds = false;
    _clearNavigationAd();
    notifyListeners();

    try {
      final completer = Completer<FormError?>();

      ConsentForm.showPrivacyOptionsForm((error) {
        if (!completer.isCompleted) {
          completer.complete(error);
        }
      });

      final error = await completer.future;

      if (error != null) {
        debugPrint(
          'Privacy options failed: '
              '${error.errorCode}: ${error.message}',
        );
      }

      await _refreshAdPermission();

      return error == null;
    } catch (error) {
      _canShowAds = false;
      debugPrint('Unable to show privacy options: $error');
      return false;
    } finally {
      _busy = false;
      notifyListeners();
      preloadNavigationAd();
    }
  }
}