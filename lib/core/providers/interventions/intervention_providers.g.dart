// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'intervention_providers.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(interventionRepository)
final interventionRepositoryProvider = InterventionRepositoryProvider._();

final class InterventionRepositoryProvider
    extends
        $FunctionalProvider<
          AsyncValue<InterventionRepository>,
          InterventionRepository,
          FutureOr<InterventionRepository>
        >
    with
        $FutureModifier<InterventionRepository>,
        $FutureProvider<InterventionRepository> {
  InterventionRepositoryProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'interventionRepositoryProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$interventionRepositoryHash();

  @$internal
  @override
  $FutureProviderElement<InterventionRepository> $createElement(
    $ProviderPointer pointer,
  ) => $FutureProviderElement(pointer);

  @override
  FutureOr<InterventionRepository> create(Ref ref) {
    return interventionRepository(ref);
  }
}

String _$interventionRepositoryHash() =>
    r'b96a6221f85710c5e2c9ae9ec5c0bf18855bed37';

@ProviderFor(interventionFeed)
final interventionFeedProvider = InterventionFeedProvider._();

final class InterventionFeedProvider
    extends
        $FunctionalProvider<
          AsyncValue<InterventionFeed>,
          InterventionFeed,
          Stream<InterventionFeed>
        >
    with $FutureModifier<InterventionFeed>, $StreamProvider<InterventionFeed> {
  InterventionFeedProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'interventionFeedProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$interventionFeedHash();

  @$internal
  @override
  $StreamProviderElement<InterventionFeed> $createElement(
    $ProviderPointer pointer,
  ) => $StreamProviderElement(pointer);

  @override
  Stream<InterventionFeed> create(Ref ref) {
    return interventionFeed(ref);
  }
}

String _$interventionFeedHash() => r'cd850276d46d4c951c9addaf1604dccef921e3ec';

@ProviderFor(validateIntervention)
final validateInterventionProvider = ValidateInterventionProvider._();

final class ValidateInterventionProvider
    extends
        $FunctionalProvider<
          AsyncValue<ValidateIntervention>,
          ValidateIntervention,
          FutureOr<ValidateIntervention>
        >
    with
        $FutureModifier<ValidateIntervention>,
        $FutureProvider<ValidateIntervention> {
  ValidateInterventionProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'validateInterventionProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$validateInterventionHash();

  @$internal
  @override
  $FutureProviderElement<ValidateIntervention> $createElement(
    $ProviderPointer pointer,
  ) => $FutureProviderElement(pointer);

  @override
  FutureOr<ValidateIntervention> create(Ref ref) {
    return validateIntervention(ref);
  }
}

String _$validateInterventionHash() =>
    r'e83dfa7cc7053d10087d25d31c930da1c6b8629f';
