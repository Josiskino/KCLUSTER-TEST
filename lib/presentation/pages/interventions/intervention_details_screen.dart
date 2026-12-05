import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/l10n/generated/app_localizations.dart';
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
    final l10n = AppLocalizations.of(context);

    return PlatformPage(
      title: l10n.intervention,
      body: Material(
        color: Theme.of(context).scaffoldBackgroundColor,
        child: SafeArea(
          child: feed.when(
            loading: () => const Center(child: CircularProgressIndicator()),
            error: (_, _) => OperationsMessage(
              heading: l10n.interventionUnavailable,
              message: l10n.returnToWorkspace,
            ),
            data: (feed) {
              final item = feed.items
                  .where((item) => item.id == id)
                  .firstOrNull;
              if (item == null) {
                return OperationsMessage(
                  heading: l10n.interventionNotFound,
                  message: l10n.interventionMissingFromWorkspace,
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
    final l10n = AppLocalizations.of(context);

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
              Text(l10n.site, style: theme.textTheme.titleMedium),
              const SizedBox(height: 4),
              Text(item.address),
              const SizedBox(height: 14),
              Text(l10n.scheduledDate, style: theme.textTheme.titleMedium),
              const SizedBox(height: 4),
              Text(
                '${localizations.formatFullDate(scheduled)} · '
                '${localizations.formatTimeOfDay(TimeOfDay.fromDateTime(scheduled))}',
              ),
              const SizedBox(height: 14),
              Text(l10n.instructions, style: theme.textTheme.titleMedium),
              const SizedBox(height: 4),
              Text(item.description),
            ],
          ),
        ),
        if (pending || failed) ...[
          const SizedBox(height: 14),
          Text(
            pending ? l10n.queuedValidation : l10n.failedValidation,
            style: theme.textTheme.bodyMedium,
          ),
        ],
        if (isTechnician && !completed && !pending) ...[
          const SizedBox(height: 16),
          FilledButton.icon(
            onPressed: onValidate,
            icon: const Icon(Icons.check),
            label: Text(
              failed ? l10n.retryValidation : l10n.validateIntervention,
            ),
          ),
        ],
      ],
    );
  }
}
