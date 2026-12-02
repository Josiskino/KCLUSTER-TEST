// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'workspace_view_model.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(WorkspaceViewModel)
final workspaceViewModelProvider = WorkspaceViewModelProvider._();

final class WorkspaceViewModelProvider
    extends $NotifierProvider<WorkspaceViewModel, WorkspaceView> {
  WorkspaceViewModelProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'workspaceViewModelProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$workspaceViewModelHash();

  @$internal
  @override
  WorkspaceViewModel create() => WorkspaceViewModel();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(WorkspaceView value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<WorkspaceView>(value),
    );
  }
}

String _$workspaceViewModelHash() =>
    r'cfbd3f4bbca0d21bf71c382c257dd861b86e86f1';

abstract class _$WorkspaceViewModel extends $Notifier<WorkspaceView> {
  WorkspaceView build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<WorkspaceView, WorkspaceView>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<WorkspaceView, WorkspaceView>,
              WorkspaceView,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}
