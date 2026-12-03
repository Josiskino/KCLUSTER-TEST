import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/foundation.dart';

import '../../flavors.dart';
import 'hosted_firebase_options.dart';

final class FirebaseConfig {
  const FirebaseConfig._({required this.options, this.emulatorHost});

  final FirebaseOptions options;
  final String? emulatorHost;

  factory FirebaseConfig.forBuild({Flavor flavor = Flavor.production}) =>
      FirebaseConfig.fromEnvironment(
        const {
          'FIREBASE_USE_EMULATOR': String.fromEnvironment(
            'FIREBASE_USE_EMULATOR',
          ),
          'FIREBASE_EMULATOR_HOST': String.fromEnvironment(
            'FIREBASE_EMULATOR_HOST',
          ),
          'FIREBASE_PROJECT_ID': String.fromEnvironment('FIREBASE_PROJECT_ID'),
          'FIREBASE_API_KEY': String.fromEnvironment('FIREBASE_API_KEY'),
          'FIREBASE_APP_ID': String.fromEnvironment('FIREBASE_APP_ID'),
          'FIREBASE_MESSAGING_SENDER_ID': String.fromEnvironment(
            'FIREBASE_MESSAGING_SENDER_ID',
          ),
        },
        platform: defaultTargetPlatform,
        flavor: flavor,
      );

  factory FirebaseConfig.fromEnvironment(
    Map<String, String> environment, {
    required TargetPlatform platform,
    Flavor flavor = Flavor.production,
  }) {
    if (environment['FIREBASE_USE_EMULATOR'] == 'true') {
      final host = environment['FIREBASE_EMULATOR_HOST']?.trim();
      final android = platform == TargetPlatform.android;
      return FirebaseConfig._(
        emulatorHost: host == null || host.isEmpty
            ? (android ? '10.0.2.2' : '127.0.0.1')
            : host,
        options: FirebaseOptions(
          apiKey: 'demo-kcluster-api-key',
          appId: '1:1234567890:${android ? 'android' : 'ios'}:abcdef0123456789',
          messagingSenderId: '1234567890',
          projectId: 'demo-kcluster',
        ),
      );
    }

    const overrideKeys = [
      'FIREBASE_API_KEY',
      'FIREBASE_APP_ID',
      'FIREBASE_MESSAGING_SENDER_ID',
      'FIREBASE_PROJECT_ID',
    ];
    if (overrideKeys.every(
      (key) => environment[key]?.trim().isNotEmpty != true,
    )) {
      return FirebaseConfig._(
        options: HostedFirebaseOptions.forPlatform(platform, flavor),
      );
    }

    String requiredOption(String key) {
      final value = environment[key]?.trim();
      if (value == null || value.isEmpty) {
        throw FormatException('Missing Firebase build option: $key.');
      }
      return value;
    }

    return FirebaseConfig._(
      options: FirebaseOptions(
        apiKey: requiredOption('FIREBASE_API_KEY'),
        appId: requiredOption('FIREBASE_APP_ID'),
        messagingSenderId: requiredOption('FIREBASE_MESSAGING_SENDER_ID'),
        projectId: requiredOption('FIREBASE_PROJECT_ID'),
      ),
    );
  }
}
