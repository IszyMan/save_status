import 'dart:convert';

import 'package:flutter/services.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:http/http.dart' as http;
import '../config/app_features.dart';
import 'app_activity_service.dart';
import 'reward_notification_service.dart';

class RewardsApiService {
  // Existing USB-connected Laravel API configuration.
  static const String _baseUrl = 'https://statusly-api.savetikvideo.com/api';

  static const MethodChannel _channel = MethodChannel(
    'com.iszyman.statusly/status',
  );

  static const FlutterSecureStorage _secureStorage =
  FlutterSecureStorage();

  static const String _tokenKey = 'rewards_device_token';

  static const Duration _requestTimeout = Duration(seconds: 20);
  static const Duration _saveTimeout = Duration(seconds: 15);
  static const Duration _redemptionTimeout = Duration(seconds: 30);

  // Shared across RewardsApiService instances.
  static Future<String>? _registrationFuture;
  static String? _sessionToken;



  static Future<Map<String, dynamic>>? _availabilityFuture;
  static Map<String, dynamic>? _cachedAvailability;
  static DateTime? _availabilityCheckedAt;

  static const Duration _availabilityCacheDuration =
  Duration(minutes: 5);


  void _requireRewardsEnabled() {
    if (!AppFeatures.rewardsEnabled) {
      throw StateError(
        'Rewards are disabled in this app version.',
      );
    }
  }

  /// Captures installation attribution and registers the device.
  ///
  /// Call during app startup with appropriate error handling.
  /// Authenticated requests also initialize automatically.
  /// Checks country availability before registering a rewards device.
  Future<void> initialize() async {
    if (!AppFeatures.rewardsEnabled) return;

    if (!await isRewardsAvailable()) return;

    await _getValidToken();
  }


  /// Calls the public endpoint without device registration.
  ///
  /// Failed requests are not cached as a country decision.
  Future<Map<String, dynamic>> getRewardsAvailability({
    bool forceRefresh = false,
  }) async {
    if (!AppFeatures.rewardsEnabled) {
      return <String, dynamic>{
        'rewards_available': false,
        'reason': 'rewards_disabled',
      };
    }

    final pending = _availabilityFuture;

    if (pending != null) {
      return pending;
    }

    final cached = _cachedAvailability;
    final checkedAt = _availabilityCheckedAt;

    if (!forceRefresh &&
        cached != null &&
        checkedAt != null &&
        DateTime.now().difference(checkedAt) <
            _availabilityCacheDuration) {
      return Map<String, dynamic>.from(cached);
    }

    final future = _fetchRewardsAvailability();
    _availabilityFuture = future;

    try {
      return await future;
    } finally {
      if (identical(_availabilityFuture, future)) {
        _availabilityFuture = null;
      }
    }
  }

  Future<Map<String, dynamic>> _fetchRewardsAvailability() async {
    final response = await http.get(
      Uri.parse('$_baseUrl/rewards/availability'),
      headers: {
        'Accept': 'application/json',
      },
    ).timeout(_requestTimeout);

    final data = _decodeResponse(response);

    if (data['rewards_available'] is! bool) {
      throw Exception(
        'The rewards API returned invalid availability information.',
      );
    }

    // Unknown country is temporary, so allow the next call to retry.
    if (data['reason'] != 'country_unavailable') {
      _cachedAvailability = Map<String, dynamic>.from(data);
      _availabilityCheckedAt = DateTime.now();
    } else {
      _cachedAvailability = null;
      _availabilityCheckedAt = null;
    }

    return data;
  }

  Future<bool> isRewardsAvailable({
    bool forceRefresh = false,
  }) async {
    final availability = await getRewardsAvailability(
      forceRefresh: forceRefresh,
    );

    return availability['rewards_available'] == true;
  }

  Future<void> _requireRewardsAvailability() async {
    _requireRewardsEnabled();
    final availability = await getRewardsAvailability();

    if (availability['rewards_available'] == true) return;

    throw Exception(
      availability['reason'] == 'country_unavailable'
          ? 'We could not verify rewards availability. Please try again.'
          : 'Reward offers are currently available only in Nigeria.',
    );
  }


  /// Controls the Settings entry without registering new devices
  /// outside eligible countries.
  Future<String> getRewardsEntryMode() async {
    final available = await isRewardsAvailable();

    return available ? 'offers' : 'hidden';
  }

  /// Retrieves the stable Android ID through the native channel.
  Future<String> _getAndroidId() async {
    final androidId = await _channel.invokeMethod<String>(
      'getRewardsAndroidId',
    );

    if (androidId == null || androidId.trim().isEmpty) {
      throw Exception(
        'Could not retrieve the Android device ID.',
      );
    }

    return androidId.trim();
  }

  /// Reads the referral code captured by the Android implementation.
  ///
  /// A successful lookup without a code means no referral was found.
  /// Temporary native errors propagate so a later request can retry
  /// before recording a save or campaign enrolment.
  Future<String?> _getInstallReferralCode() async {
    final response =
    await _channel.invokeMapMethod<String, dynamic>(
      'getPlayInstallReferrer',
    );

    if (response == null) {
      throw Exception(
        'Could not read installation attribution. Please retry.',
      );
    }

    final status = response['status']?.toString();

    if (status == 'unsupported') {
      return null;
    }

    if (status != 'ok') {
      throw Exception(
        'Installation attribution is temporarily unavailable. '
            'Please retry.',
      );
    }

    final code = response['referral_code']
        ?.toString()
        .trim()
        .toUpperCase();

    if (code == null || code.isEmpty) {
      return null;
    }

    if (!RegExp(r'^[A-Z0-9]{6}$').hasMatch(code)) {
      return null;
    }

    return code;
  }

  /// Registers the device and includes installation attribution.
  ///
  /// Laravel records attribution through the existing referral
  /// service. Qualifying saves and referral credit remain backend
  /// responsibilities.
  Future<String> _performRegistration() async {

    _requireRewardsEnabled();

    final availability = await getRewardsAvailability();
    final available = availability['rewards_available'] == true;

    if (!available) {
      final previousToken = await _secureStorage.read(
        key: _tokenKey,
      );

      if (previousToken == null || previousToken.isEmpty) {
        throw Exception(
          'Reward offers are currently available only in Nigeria.',
        );
      }
    }

    // Existing users outside Nigeria can refresh authentication
    // without reading or submitting installation attribution.
    final referralCode =
    available ? await _getInstallReferralCode() : null;

    final androidId = await _getAndroidId();

    final response = await http.post(
      Uri.parse('$_baseUrl/rewards/devices/register'),
      headers: {
        'Accept': 'application/json',
        'Content-Type': 'application/json',
      },
      body: jsonEncode({
        'android_id': androidId,
        'install_referral_code': ?referralCode,
      }),
    ).timeout(_requestTimeout);

    final data = _decodeResponse(response);
    final token = data['token'];

    if (token is! String || token.isEmpty) {
      throw Exception(
        'The rewards API did not return a device token.',
      );
    }

    await _secureStorage.write(
      key: _tokenKey,
      value: token,
    );

    _sessionToken = token;

    return token;
  }

  /// Shares one registration between simultaneous requests.
  Future<String> _registerDevice() async {
    final existing = _registrationFuture;

    if (existing != null) {
      return existing;
    }

    final future = _performRegistration();
    _registrationFuture = future;

    try {
      return await future;
    } finally {
      if (identical(_registrationFuture, future)) {
        _registrationFuture = null;
      }
    }
  }

  /// Initializes registration once per app process.
  ///
  /// The previous stored token is deliberately not reused at startup:
  /// registration sends any captured install attribution before
  /// the first authenticated rewards request.
  Future<String> _getValidToken() async {
    final token = _sessionToken;

    if (token != null && token.isNotEmpty) {
      return token;
    }

    return _registerDevice();
  }

  /// Retries authentication once after an HTTP 401 response.
  ///
  /// Network errors and timeouts are not automatically retried here.
  Future<http.Response> _authenticatedRequest(
      Future<http.Response> Function(String token) request,
      ) async {
    _requireRewardsEnabled();
    var token = await _getValidToken();
    var response = await request(token);

    if (response.statusCode == 401) {
      final currentToken = _sessionToken;

      if (currentToken != null && currentToken != token) {
        // Another request has already refreshed authentication.
        token = currentToken;
      } else {
        _sessionToken = null;
        token = await _registerDevice();
      }

      response = await request(token);
    }

    return response;
  }

  Map<String, String> _headers(
      String token, {
        bool jsonBody = false,
      }) {
    return {
      'Accept': 'application/json',
      'Authorization': 'Bearer $token',
      if (jsonBody) 'Content-Type': 'application/json',
    };
  }

  /// Retrieves the authenticated device profile.
  Future<Map<String, dynamic>> getDeviceProfile() async {
    final response = await _authenticatedRequest(
          (token) => http
          .get(
        Uri.parse('$_baseUrl/rewards/device'),
        headers: _headers(token),
      )
          .timeout(_requestTimeout),
    );

    return _decodeResponse(response);
  }

  /// Loads active campaigns published by the Laravel admin.
  Future<Map<String, dynamic>> getCampaigns() async {
    if (!await isRewardsAvailable()) {
      return {
        'campaigns': <Map<String, dynamic>>[],

        // Preserve existing campaign announcements.
        'saved_announcements': <Map<String, dynamic>>[],
        'campaign_announcements': <Map<String, dynamic>>[],

        // Automatic reward notifications.
        'automatic_popups': <String, dynamic>{},
        'reward_notifications': <Map<String, dynamic>>[],
        'redeemable_rewards_count': 0,

        // Existing pagination and availability.
        'current_page': 1,
        'last_page': 1,
        'rewards_available': false,
      };
    }

    final response = await _authenticatedRequest(
          (token) => http
          .get(
        Uri.parse('$_baseUrl/rewards/campaigns'),
        headers: _headers(token),
      )
          .timeout(_requestTimeout),
    );

    return _decodeResponse(response);
  }

  /// Loads joined campaigns, task progress and reward records.
  Future<Map<String, dynamic>> getEnrolments() async {
    final response = await _authenticatedRequest(
          (token) => http
          .get(
        Uri.parse('$_baseUrl/rewards/enrolments'),
        headers: _headers(token),
      )
          .timeout(_requestTimeout),
    );

    return _decodeResponse(response);
  }

  /// Joins a campaign after device registration and attribution.
  Future<Map<String, dynamic>> joinCampaign(
      String campaignCode,
      ) async {
    await _requireRewardsAvailability();
    final encodedCode = Uri.encodeComponent(campaignCode);

    final response = await _authenticatedRequest(
          (token) => http
          .post(
        Uri.parse(
          '$_baseUrl/rewards/campaigns/$encodedCode/join',
        ),
        headers: _headers(token),
      )
          .timeout(_requestTimeout),
    );

    final result = _decodeResponse(response);

    AppActivityService.instance.recordRewardsActivity(
      'rewards_campaign_joined',
    );

    return result;
  }

  /// Records a successfully saved status for rewards progress.
  ///
  /// Laravel handles duplicate content hashes and referral
  /// qualification. This method does not award rewards locally.
  Future<Map<String, dynamic>> recordSave({
    required String contentHash,
    required String mediaType,
    required String source,
    required int sizeBytes,
  }) async {
    // Preserve the existing rewards availability check.
    if (!await isRewardsAvailable()) {
      return {
        'accepted': false,
        'duplicate': false,
        'skipped': true,
        'reason': 'rewards_unavailable',
        'credited_tasks': <dynamic>[],
        'earned_rewards': <dynamic>[],
      };
    }

    // Preserve authenticated status save reporting.
    final response = await _authenticatedRequest(
          (token) => http
          .post(
        Uri.parse('$_baseUrl/rewards/saves'),
        headers: _headers(
          token,
          jsonBody: true,
        ),
        body: jsonEncode({
          'content_hash': contentHash,
          'media_type': mediaType,
          'source': source,
          'size_bytes': sizeBytes,
        }),
      )
          .timeout(_saveTimeout),
    );

    final result = _decodeResponse(response);

    // Inform the notification service of newly earned
    // rewards and the latest redeemable reward count.
    //
    // A notification failure must never invalidate a
    // successfully recorded status save.
    try {
      RewardNotificationService.instance
          .handleSaveResponse(result);
    } catch (_) {
      // The next reward synchronization can recover
      // the latest reward information from Laravel.
    }

    return result;
  }

  /// Submits a reward redemption request.
  Future<Map<String, dynamic>> redeemReward({
    required String rewardId,
    required String network,
    required String phone,
  }) async {
    final encodedRewardId = Uri.encodeComponent(rewardId);

    final response = await _authenticatedRequest(
          (token) => http
          .post(
        Uri.parse(
          '$_baseUrl/rewards/rewards/$encodedRewardId/redeem',
        ),
        headers: _headers(
          token,
          jsonBody: true,
        ),
        body: jsonEncode({
          'network': network,
          'phone': phone,
        }),
      )
          .timeout(_redemptionTimeout),
    );

    final result = _decodeResponse(response);

    AppActivityService.instance.recordRewardsActivity(
      'rewards_redemption_response',
    );

    return result;
  }

  /// Checks the status of an existing reward redemption.
  Future<Map<String, dynamic>> checkRewardRedemption({
    required String rewardId,
  }) async {
    final encodedRewardId = Uri.encodeComponent(rewardId);

    final response = await _authenticatedRequest(
          (token) => http
          .post(
        Uri.parse(
          '$_baseUrl/rewards/rewards/$encodedRewardId/check',
        ),
        headers: _headers(token),
      )
          .timeout(_redemptionTimeout),
    );

    return _decodeResponse(response);
  }

  /// Decodes successful JSON responses and reports API errors.
  Map<String, dynamic> _decodeResponse(
      http.Response response,
      ) {
    final dynamic decoded;

    try {
      decoded = jsonDecode(response.body);
    } on FormatException {
      throw Exception(
        'The rewards API returned an invalid response '
            '(HTTP ${response.statusCode}).',
      );
    }

    if (response.statusCode < 200 ||
        response.statusCode >= 300) {
      final message = decoded is Map<String, dynamic>
          ? decoded['message']?.toString()
          : null;

      throw Exception(
        message ??
            'Rewards API request failed '
                '(HTTP ${response.statusCode}).',
      );
    }

    if (decoded is! Map<String, dynamic>) {
      throw Exception(
        'The rewards API returned an unexpected response.',
      );
    }

    return decoded;
  }
}