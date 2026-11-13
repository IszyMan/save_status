import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'app/app.dart';
import 'services/rewards_api_service.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();

  runApp(
    const ProviderScope(
      child: StatusSaverApp(),
    ),
  );

  unawaited(_initializeRewards());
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