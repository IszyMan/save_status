import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'app/app.dart';
import 'services/rewards_api_service.dart';
import 'config/app_features.dart';
import 'services/app_activity_service.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();

  runApp(
    const ProviderScope(
      child: StatusSaverApp(),
    ),
  );

  // Preserve application activity reporting.
  AppActivityService.instance.appOpened();

  // Initialize rewards once without waiting
  // for network requests before startup.
  if (AppFeatures.rewardsEnabled) {
    unawaited(_initializeRewards());
  }
}

Future<void> _initializeRewards() async {
  try {
    await RewardsApiService().initialize();
  } catch (error) {
    // Allow normal app startup.
    // The next rewards request will retry initialization.
    debugPrint('Rewards initialization failed: $error');
  }
}