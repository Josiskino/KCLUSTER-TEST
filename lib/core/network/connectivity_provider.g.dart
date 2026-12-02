// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'connectivity_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// Reports available interfaces. Requests still handle Internet failures.

@ProviderFor(hasConnection)
final hasConnectionProvider = HasConnectionProvider._();

/// Reports available interfaces. Requests still handle Internet failures.

final class HasConnectionProvider
    extends $FunctionalProvider<AsyncValue<bool>, bool, Stream<bool>>
    with $FutureModifier<bool>, $StreamProvider<bool> {
  /// Reports available interfaces. Requests still handle Internet failures.
  HasConnectionProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'hasConnectionProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$hasConnectionHash();

  @$internal
  @override
  $StreamProviderElement<bool> $createElement($ProviderPointer pointer) =>
      $StreamProviderElement(pointer);

  @override
  Stream<bool> create(Ref ref) {
    return hasConnection(ref);
  }
}

String _$hasConnectionHash() => r'5d0276c66a98cb3d78824758bd8997696669253a';
