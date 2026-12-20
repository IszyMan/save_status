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

  AppActivityService.instance.appOpened();

  if (AppFeatures.rewardsEnabled) {
    unawaited(_initializeRewards());
  }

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