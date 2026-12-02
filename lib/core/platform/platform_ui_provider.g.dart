// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'platform_ui_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(appPlatform)
final appPlatformProvider = AppPlatformProvider._();

final class AppPlatformProvider
    extends $FunctionalProvider<AppPlatform, AppPlatform, AppPlatform>
    with $Provider<AppPlatform> {
  AppPlatformProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'appPlatformProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$appPlatformHash();

  @$internal
  @override
  $ProviderElement<AppPlatform> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  AppPlatform create(Ref ref) {
    return appPlatform(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(AppPlatform value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<AppPlatform>(value),
    );
  }
}

String _$appPlatformHash() => r'6b282a16af8acd5bb75ea6f09ccd9ea6e0f6e46e';

@ProviderFor(platformUi)
final platformUiProvider = PlatformUiProvider._();

final class PlatformUiProvider
    extends $FunctionalProvider<PlatformUi, PlatformUi, PlatformUi>
    with $Provider<PlatformUi> {
  PlatformUiProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'platformUiProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$platformUiHash();

  @$internal
  @override
  $ProviderElement<PlatformUi> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  PlatformUi create(Ref ref) {
    return platformUi(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(PlatformUi value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<PlatformUi>(value),
    );
  }
}

String _$platformUiHash() => r'438d8d2379afc10c9a1ef2dcc91b9b03ab46c0a6';
