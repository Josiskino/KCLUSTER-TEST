import 'package:flutter/foundation.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:kcluster/config/firebase/firebase_config.dart';

void main() {
  test('uses the isolated emulator project and Android loopback bridge', () {
    final config = FirebaseConfig.fromEnvironment(const {
      'FIREBASE_USE_EMULATOR': 'true',
    }, platform: TargetPlatform.android);

    expect(config.options.projectId, 'demo-kcluster');
    expect(config.emulatorHost, '10.0.2.2');
  });

  test('accepts an explicit host for a second device', () {
    final config = FirebaseConfig.fromEnvironment(const {
      'FIREBASE_USE_EMULATOR': 'true',
      'FIREBASE_EMULATOR_HOST': '192.168.1.10',
    }, platform: TargetPlatform.iOS);

    expect(config.emulatorHost, '192.168.1.10');
    expect(config.options.appId, contains(':ios:'));
  });

  test('requires a complete set of public cloud options', () {
    expect(
      () => FirebaseConfig.fromEnvironment(const {
        'FIREBASE_PROJECT_ID': 'kcluster-example',
      }, platform: TargetPlatform.iOS),
      throwsFormatException,
    );
    final config = FirebaseConfig.fromEnvironment(const {
      'FIREBASE_PROJECT_ID': 'kcluster-example',
      'FIREBASE_API_KEY': 'public-api-key',
      'FIREBASE_APP_ID': '1:123:ios:abc123',
      'FIREBASE_MESSAGING_SENDER_ID': '123',
    }, platform: TargetPlatform.iOS);
    expect(config.options.projectId, 'kcluster-example');
    expect(config.emulatorHost, isNull);
  });
}
