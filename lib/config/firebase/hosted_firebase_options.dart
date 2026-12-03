import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/foundation.dart';

import '../../flavors.dart';

/// Public client options for the KCLUSTER Firebase project.
abstract final class HostedFirebaseOptions {
  static const _projectId = 'kcluster-f460f';
  static const _messagingSenderId = '720300316624';

  static FirebaseOptions forPlatform(TargetPlatform platform, Flavor flavor) =>
      switch ((platform, flavor)) {
        (TargetPlatform.android, Flavor.development) => const FirebaseOptions(
          apiKey: 'AIzaSyAozYpZfb1KSmohg0SAQ4A29W34OAdXiTA',
          appId: '1:720300316624:android:3f522cf587303ae9060bd5',
          messagingSenderId: _messagingSenderId,
          projectId: _projectId,
        ),
        (TargetPlatform.iOS, Flavor.development) => const FirebaseOptions(
          apiKey: 'AIzaSyDcP80qYrQBvVAuJylhMqWTM29kLd9mcuw',
          appId: '1:720300316624:ios:d52f2a052d8c4417060bd5',
          messagingSenderId: _messagingSenderId,
          projectId: _projectId,
          iosBundleId: 'com.josiskino.kcluster.dev',
        ),
        (TargetPlatform.android, Flavor.staging) => const FirebaseOptions(
          apiKey: 'AIzaSyAozYpZfb1KSmohg0SAQ4A29W34OAdXiTA',
          appId: '1:720300316624:android:f6700b1f3f8193ec060bd5',
          messagingSenderId: _messagingSenderId,
          projectId: _projectId,
        ),
        (TargetPlatform.iOS, Flavor.staging) => const FirebaseOptions(
          apiKey: 'AIzaSyDcP80qYrQBvVAuJylhMqWTM29kLd9mcuw',
          appId: '1:720300316624:ios:357016387d1ea6df060bd5',
          messagingSenderId: _messagingSenderId,
          projectId: _projectId,
          iosBundleId: 'com.josiskino.kcluster.stg',
        ),
        (TargetPlatform.android, Flavor.production) => const FirebaseOptions(
          apiKey: 'AIzaSyAozYpZfb1KSmohg0SAQ4A29W34OAdXiTA',
          appId: '1:720300316624:android:58ed6e0d88a19d72060bd5',
          messagingSenderId: _messagingSenderId,
          projectId: _projectId,
        ),
        (TargetPlatform.iOS, Flavor.production) => const FirebaseOptions(
          apiKey: 'AIzaSyDcP80qYrQBvVAuJylhMqWTM29kLd9mcuw',
          appId: '1:720300316624:ios:0bcff56252448621060bd5',
          messagingSenderId: _messagingSenderId,
          projectId: _projectId,
          iosBundleId: 'com.josiskino.kcluster',
        ),
        _ => throw UnsupportedError(
          'Firebase is configured for Android and iOS.',
        ),
      };
}
