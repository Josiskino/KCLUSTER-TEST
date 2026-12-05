import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/l10n/generated/app_localizations.dart';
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
    final l10n = AppLocalizations.of(context);
    return controls.segmentedControl(
      labels: [l10n.technician, l10n.manager],
      selectedIndex: role.index,
      onSelected: (index) => onSelected(WorkspaceRole.values[index]),
    );
  }
}
