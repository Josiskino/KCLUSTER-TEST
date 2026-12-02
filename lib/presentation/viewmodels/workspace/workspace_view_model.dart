import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'workspace_view_model.g.dart';

enum WorkspaceRole { technician, manager }

typedef WorkspaceView = ({WorkspaceRole role, bool showMap});

@Riverpod(keepAlive: true)
class WorkspaceViewModel extends _$WorkspaceViewModel {
  @override
  WorkspaceView build() => (role: WorkspaceRole.technician, showMap: false);

  void selectRole(WorkspaceRole role) => state = (role: role, showMap: false);

  void showMap(bool value) => state = (role: state.role, showMap: value);
}
