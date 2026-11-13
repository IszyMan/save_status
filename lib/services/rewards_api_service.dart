import 'dart:convert';

import 'package:flutter/services.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:http/http.dart' as http;

class RewardsApiService {
  // Existing USB-connected Laravel API configuration.
  static const String _baseUrl = 'http://127.0.0.1:8000/api';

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

  /// Captures installation attribution and registers the device.
  ///
  /// Call during app startup with appropriate error handling.
  /// Authenticated requests also initialize automatically.
  Future<void> initialize() async {
    await _getValidToken();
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
    final referralCode = await _getInstallReferralCode();
    final androidId = await _getAndroidId();

    final response = await http
        .post(
      Uri.parse('$_baseUrl/rewards/devices/register'),
      headers: {
        'Accept': 'application/json',
        'Content-Type': 'application/json',
      },
      body: jsonEncode({
        'android_id': androidId,
        'install_referral_code': ?referralCode,
      }),
    )
        .timeout(_requestTimeout);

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

    return _decodeResponse(response);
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

    return _decodeResponse(response);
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

    return _decodeResponse(response);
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