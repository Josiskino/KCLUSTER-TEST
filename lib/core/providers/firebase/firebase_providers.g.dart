// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'firebase_providers.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(firebaseConfig)
final firebaseConfigProvider = FirebaseConfigProvider._();

final class FirebaseConfigProvider
    extends $FunctionalProvider<FirebaseConfig, FirebaseConfig, FirebaseConfig>
    with $Provider<FirebaseConfig> {
  FirebaseConfigProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'firebaseConfigProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$firebaseConfigHash();

  @$internal
  @override
  $ProviderElement<FirebaseConfig> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  FirebaseConfig create(Ref ref) {
    return firebaseConfig(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(FirebaseConfig value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<FirebaseConfig>(value),
    );
  }
}

String _$firebaseConfigHash() => r'140ef65aadcef7d0c7f8d0da3b9a9d1d22eabc5f';

@ProviderFor(firebaseApp)
final firebaseAppProvider = FirebaseAppProvider._();

final class FirebaseAppProvider
    extends
        $FunctionalProvider<
          AsyncValue<FirebaseApp>,
          FirebaseApp,
          FutureOr<FirebaseApp>
        >
    with $FutureModifier<FirebaseApp>, $FutureProvider<FirebaseApp> {
  FirebaseAppProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'firebaseAppProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$firebaseAppHash();

  @$internal
  @override
  $FutureProviderElement<FirebaseApp> $createElement(
    $ProviderPointer pointer,
  ) => $FutureProviderElement(pointer);

  @override
  FutureOr<FirebaseApp> create(Ref ref) {
    return firebaseApp(ref);
  }
}

String _$firebaseAppHash() => r'dace18dbf51f18393e0e7f39ff34c9924462abaa';

@ProviderFor(firebaseAuth)
final firebaseAuthProvider = FirebaseAuthProvider._();

final class FirebaseAuthProvider
    extends
        $FunctionalProvider<
          AsyncValue<FirebaseAuth>,
          FirebaseAuth,
          FutureOr<FirebaseAuth>
        >
    with $FutureModifier<FirebaseAuth>, $FutureProvider<FirebaseAuth> {
  FirebaseAuthProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'firebaseAuthProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$firebaseAuthHash();

  @$internal
  @override
  $FutureProviderElement<FirebaseAuth> $createElement(
    $ProviderPointer pointer,
  ) => $FutureProviderElement(pointer);

  @override
  FutureOr<FirebaseAuth> create(Ref ref) {
    return firebaseAuth(ref);
  }
}

String _$firebaseAuthHash() => r'3a4025bca8a2eb6954bfac49ac3aabc0a4e8d69a';

@ProviderFor(firestore)
final firestoreProvider = FirestoreProvider._();

final class FirestoreProvider
    extends
        $FunctionalProvider<
          AsyncValue<FirebaseFirestore>,
          FirebaseFirestore,
          FutureOr<FirebaseFirestore>
        >
    with
        $FutureModifier<FirebaseFirestore>,
        $FutureProvider<FirebaseFirestore> {
  FirestoreProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'firestoreProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$firestoreHash();

  @$internal
  @override
  $FutureProviderElement<FirebaseFirestore> $createElement(
    $ProviderPointer pointer,
  ) => $FutureProviderElement(pointer);

  @override
  FutureOr<FirebaseFirestore> create(Ref ref) {
    return firestore(ref);
  }
}

String _$firestoreHash() => r'fcccc5f0ac8aa4ac37a7989786319ad5c472b0d9';

@ProviderFor(sessionRepository)
final sessionRepositoryProvider = SessionRepositoryProvider._();

final class SessionRepositoryProvider
    extends
        $FunctionalProvider<
          AsyncValue<SessionRepository>,
          SessionRepository,
          FutureOr<SessionRepository>
        >
    with
        $FutureModifier<SessionRepository>,
        $FutureProvider<SessionRepository> {
  SessionRepositoryProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'sessionRepositoryProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$sessionRepositoryHash();

  @$internal
  @override
  $FutureProviderElement<SessionRepository> $createElement(
    $ProviderPointer pointer,
  ) => $FutureProviderElement(pointer);

  @override
  FutureOr<SessionRepository> create(Ref ref) {
    return sessionRepository(ref);
  }
}

String _$sessionRepositoryHash() => r'0dadfe9301eaf1194d427a990cdcc3ef1d5b2afe';

@ProviderFor(appSession)
final appSessionProvider = AppSessionProvider._();

final class AppSessionProvider
    extends
        $FunctionalProvider<
          AsyncValue<AppSession>,
          AppSession,
          FutureOr<AppSession>
        >
    with $FutureModifier<AppSession>, $FutureProvider<AppSession> {
  AppSessionProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'appSessionProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$appSessionHash();

  @$internal
  @override
  $FutureProviderElement<AppSession> $createElement($ProviderPointer pointer) =>
      $FutureProviderElement(pointer);

  @override
  FutureOr<AppSession> create(Ref ref) {
    return appSession(ref);
  }
}

String _$appSessionHash() => r'99bf9649633a41d27ea8284b47853ec976fe4be7';
