// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'intervention_view_model.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(ValidationFeedback)
final validationFeedbackProvider = ValidationFeedbackProvider._();

final class ValidationFeedbackProvider
    extends
        $NotifierProvider<ValidationFeedback, Map<String, InterventionSync>> {
  ValidationFeedbackProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'validationFeedbackProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$validationFeedbackHash();

  @$internal
  @override
  ValidationFeedback create() => ValidationFeedback();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(Map<String, InterventionSync> value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<Map<String, InterventionSync>>(
        value,
      ),
    );
  }
}

String _$validationFeedbackHash() =>
    r'08aec641eed81006bf542c7458e60ce4b132e961';

abstract class _$ValidationFeedback
    extends $Notifier<Map<String, InterventionSync>> {
  Map<String, InterventionSync> build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref =
        this.ref
            as $Ref<
              Map<String, InterventionSync>,
              Map<String, InterventionSync>
            >;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<
                Map<String, InterventionSync>,
                Map<String, InterventionSync>
              >,
              Map<String, InterventionSync>,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}

@ProviderFor(interventionViewModel)
final interventionViewModelProvider = InterventionViewModelProvider._();

final class InterventionViewModelProvider
    extends
        $FunctionalProvider<
          AsyncValue<InterventionFeed>,
          AsyncValue<InterventionFeed>,
          AsyncValue<InterventionFeed>
        >
    with $Provider<AsyncValue<InterventionFeed>> {
  InterventionViewModelProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'interventionViewModelProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$interventionViewModelHash();

  @$internal
  @override
  $ProviderElement<AsyncValue<InterventionFeed>> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  AsyncValue<InterventionFeed> create(Ref ref) {
    return interventionViewModel(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(AsyncValue<InterventionFeed> value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<AsyncValue<InterventionFeed>>(value),
    );
  }
}

String _$interventionViewModelHash() =>
    r'5108ac29b462848dddd696dbd8741df59f50111b';
