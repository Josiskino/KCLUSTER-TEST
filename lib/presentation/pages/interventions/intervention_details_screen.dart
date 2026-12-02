import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../domain/entities/interventions/intervention.dart';
import '../../viewmodels/interventions/intervention_view_model.dart';
import '../../viewmodels/workspace/workspace_view_model.dart';
import '../../widgets/common/platform_page.dart';
import '../../widgets/interventions/intervention_badges.dart';
import '../../widgets/interventions/operations_panel.dart';

final class InterventionDetailsScreen extends ConsumerWidget {
  const InterventionDetailsScreen({required this.id, super.key});

  final String id;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final feed = ref.watch(interventionViewModelProvider);
    final role = ref.watch(workspaceViewModelProvider).role;

    return PlatformPage(
      title: 'Intervention',
      body: Material(
        color: Theme.of(context).colorScheme.surfaceContainerLowest,
        child: SafeArea(
          child: feed.when(
            loading: () => const Center(child: CircularProgressIndicator()),
            error: (_, _) => const OperationsMessage(
              heading: 'Intervention unavailable',
              message: 'Return to the workspace and try again.',
            ),
            data: (feed) {
              final item = feed.items
                  .where((item) => item.id == id)
                  .firstOrNull;
              if (item == null) {
                return const OperationsMessage(
                  heading: 'Intervention not found',
                  message: 'This intervention is unavailable in the workspace.',
                );
              }
              return _InterventionDetails(
                item: item,
                isTechnician: role == WorkspaceRole.technician,
                onValidate: () =>
                    ref.read(validationFeedbackProvider.notifier).validate(id),
              );
            },
          ),
        ),
      ),
    );
  }
}

final class _InterventionDetails extends StatelessWidget {
  const _InterventionDetails({
    required this.item,
    required this.isTechnician,
    required this.onValidate,
  });

  final Intervention item;
  final bool isTechnician;
  final VoidCallback onValidate;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final completed = item.status == InterventionStatus.completed;
    final pending = item.sync == InterventionSync.pending;
    final failed = item.sync == InterventionSync.failed;
    final scheduled = item.scheduledAt.toLocal();
    final localizations = MaterialLocalizations.of(context);

    return ListView(
      padding: const EdgeInsets.fromLTRB(16, 12, 16, 24),
      children: [
        Text(item.title, style: theme.textTheme.headlineSmall),
        const SizedBox(height: 10),
        Wrap(
          spacing: 8,
          runSpacing: 8,
          children: [
            InterventionStatusBadge(item.status),
            if (item.sync != InterventionSync.synced)
              InterventionSyncBadge(item.sync),
          ],
        ),
        const SizedBox(height: 16),
        OperationsPanel(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('Site', style: theme.textTheme.titleMedium),
              const SizedBox(height: 4),
              Text(item.address),
              const SizedBox(height: 14),
              Text('Scheduled', style: theme.textTheme.titleMedium),
              const SizedBox(height: 4),
              Text(
                '${localizations.formatFullDate(scheduled)} · '
                '${localizations.formatTimeOfDay(TimeOfDay.fromDateTime(scheduled))}',
              ),
              const SizedBox(height: 14),
              Text('Instructions', style: theme.textTheme.titleMedium),
              const SizedBox(height: 4),
              Text(item.description),
            ],
          ),
        ),
        if (pending || failed) ...[
          const SizedBox(height: 14),
          Text(
            pending
                ? 'Validation is queued and will sync when the connection returns.'
                : 'The validation did not sync. Try sending it again.',
            style: theme.textTheme.bodyMedium,
          ),
        ],
        if (isTechnician && !completed && !pending) ...[
          const SizedBox(height: 16),
          FilledButton.icon(
            onPressed: onValidate,
            icon: const Icon(Icons.check),
            label: Text(failed ? 'Retry validation' : 'Validate intervention'),
          ),
        ],
      ],
    );
  }
}
