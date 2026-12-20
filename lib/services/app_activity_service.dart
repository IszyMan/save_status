import 'dart:async';
import 'dart:convert';
import 'dart:math';

import 'package:flutter/foundation.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:http/http.dart' as http;
import 'package:flutter/services.dart';

class AppActivityService {
  AppActivityService._();

  static final instance = AppActivityService._();

  // Use the same HTTPS API base as RewardsApiService, including /api.
  static const _apiBase = 'https://statusly-api.savetikvideo.com/api';


  static const _storage = FlutterSecureStorage();
  static const _storageKey = 'statusly_activity_installation_key';

  Future<String>? _keyFuture;
  String? _lastScreen;

  Future<String> _loadInstallationKey() async {
    final existing = await _storage.read(key: _storageKey);
    if (existing != null && existing.isNotEmpty) return existing;

    final random = Random.secure();
    final key = List.generate(32, (_) => random.nextInt(256))
        .map((byte) => byte.toRadixString(16).padLeft(2, '0'))
        .join();

    await _storage.write(key: _storageKey, value: key);
    return key;
  }

  void appOpened() {
    unawaited(_recordAppOpened());
  }

  Future<void> _recordAppOpened() async {
    final event = <String, String>{
      'event': 'app_opened',
      'occurred_at': DateTime.now().toUtc().toIso8601String(),
    };

    try {
      const channel = MethodChannel('com.iszyman.statusly/status');

      final details = await channel.invokeMapMethod<String, String>(
        'getAppActivityDeviceInfo',
      );

      if (kDebugMode) {
        debugPrint('App activity device info: $details');
      }

      for (final field in ['device_name', 'device_model', 'app_version']) {
        final value = details?[field]?.trim();
        if (value != null && value.isNotEmpty) {
          event[field] = value;
        }
      }
    } catch (error) {
      if (kDebugMode) {
        debugPrint('Could not read app activity device info: $error');
      }
    }

    await _send(event);
  }

  void screenViewed(String screen) {
    if (_lastScreen == screen) return;
    _lastScreen = screen;

    _record('screen_viewed', screen: screen);
  }

  void statusSaved({required bool isVideo}) {
    _record(
      'status_saved',
      screen: 'status_preview',
      mediaType: isVideo ? 'video' : 'image',
    );
  }

  void recordEditorActivity(String event) {
    _record(event, screen: 'video_editor', mediaType: 'video');
  }

  void recordRewardsActivity(String event) {
    _record(event, screen: 'rewards');
  }

  void _record(String event, {String? screen, String? mediaType}) {
    final occurredAt = DateTime.now().toUtc().toIso8601String();

    unawaited(_send({
      'event': event,
      'occurred_at': occurredAt,
      'screen': ?screen,
      'media_type': ?mediaType,
    }));
  }

  Future<void> _send(Map<String, String> event) async {
    try {
      final key = await (_keyFuture ??= _loadInstallationKey());

      final response = await http
          .post(
        Uri.parse('$_apiBase/app-activity'),
        headers: {
          'Accept': 'application/json',
          'Content-Type': 'application/json',
          'X-Statusly-Installation-Key': key,
        },
        body: jsonEncode(event),
      )
          .timeout(const Duration(seconds: 8));

      if (kDebugMode && response.statusCode != 204) {
        debugPrint('App activity response: ${response.statusCode}');
      }
    } catch (_) {
      if (kDebugMode) debugPrint('Could not send app activity.');
    }
  }
}