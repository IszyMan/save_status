import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:google_mobile_ads/google_mobile_ads.dart';

class AdsService extends ChangeNotifier {
  AdsService._();

  static final AdsService instance = AdsService._();

  // Keep Google's sample banner while testing consent.
  static const String bannerAdUnitId =
      'ca-app-pub-8948190790473049/8354903552';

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

  Future<bool> showPrivacyOptions() async {
    if (!_supported || _busy || !_privacyOptionsRequired) {
      return false;
    }

    _busy = true;

    // Remove existing banners while privacy choices are edited.
    _canShowAds = false;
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
    }
  }
}