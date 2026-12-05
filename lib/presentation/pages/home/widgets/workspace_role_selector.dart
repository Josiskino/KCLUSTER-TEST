import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/platform/platform_ui_provider.dart';
import '../../../viewmodels/workspace/workspace_view_model.dart';

final class WorkspaceRoleSelector extends ConsumerWidget {
  const WorkspaceRoleSelector({
    required this.role,
    required this.onSelected,
    super.key,
  });

  final WorkspaceRole role;
  final ValueChanged<WorkspaceRole> onSelected;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final controls = ref.watch(platformUiProvider).controls;
    return controls.segmentedControl(
      labels: const ['Technician', 'Manager'],
      selectedIndex: role.index,
      onSelected: (index) => onSelected(WorkspaceRole.values[index]),
    );
  }
}
