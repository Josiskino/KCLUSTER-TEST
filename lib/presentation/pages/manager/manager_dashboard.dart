import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

import '../../../core/l10n/generated/app_localizations.dart';
import '../../../domain/entities/interventions/intervention.dart';
import '../../../domain/entities/interventions/intervention_metrics.dart';
import '../../widgets/interventions/intervention_badges.dart';
import '../../widgets/interventions/operations_panel.dart';

final class ManagerDashboard extends StatelessWidget {
  const ManagerDashboard({required this.metrics, super.key});

  final InterventionMetrics metrics;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;
    final completion = metrics.completionRatio;
    final l10n = AppLocalizations.of(context);

    return ListView(
      padding: const EdgeInsets.fromLTRB(16, 8, 16, 24),
      children: [
        Text(l10n.operationsOverview, style: theme.textTheme.headlineSmall),
        const SizedBox(height: 14),
        DecoratedBox(
          decoration: BoxDecoration(
            color: colors.primaryContainer,
            borderRadius: BorderRadius.circular(18),
          ),
          child: Padding(
            padding: const EdgeInsets.all(18),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  l10n.confirmedCompletion,
                  style: theme.textTheme.titleMedium,
                ),
                const SizedBox(height: 8),
                Text(
                  NumberFormat.percentPattern(l10n.localeName)
                      .format(completion),
                  style: theme.textTheme.displaySmall?.copyWith(
                    color: colors.onPrimaryContainer,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                const SizedBox(height: 8),
                LinearProgressIndicator(
                  value: completion,
                  minHeight: 6,
                  borderRadius: BorderRadius.circular(8),
                  semanticsLabel: l10n.confirmedCompletion,
                ),
                const SizedBox(height: 8),
                Text(
                  l10n.confirmedInterventions(
                    metrics.confirmedCompleted,
                    metrics.total,
                  ),
                ),
              ],
            ),
          ),
        ),
        const SizedBox(height: 12),
        Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(
              child: _SyncMetric(
                label: l10n.pendingSync,
                count: metrics.pendingCount,
                icon: Icons.cloud_upload_outlined,
              ),
            ),
            const SizedBox(width: 10),
            Expanded(
              child: _SyncMetric(
                label: l10n.syncErrors,
                count: metrics.failedCount,
                icon: Icons.error_outline,
              ),
            ),
          ],
        ),
        const SizedBox(height: 8),
        Text(l10n.deviceSyncIndicators, style: theme.textTheme.bodySmall),
        const SizedBox(height: 14),
        OperationsPanel(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(l10n.statusBreakdown, style: theme.textTheme.titleMedium),
              for (final status in InterventionStatus.values)
                _StatusProgress(
                  status: status,
                  count: metrics.count(status),
                  total: metrics.total,
                ),
            ],
          ),
        ),
      ],
    );
  }
}

final class _SyncMetric extends StatelessWidget {
  const _SyncMetric({
    required this.label,
    required this.count,
    required this.icon,
  });

  final String label;
  final int count;
  final IconData icon;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final l10n = AppLocalizations.of(context);
    return OperationsPanel(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, size: 20, color: theme.colorScheme.primary),
          const SizedBox(height: 6),
          Text(
            NumberFormat.decimalPattern(l10n.localeName).format(count),
            style: theme.textTheme.headlineSmall,
          ),
          Text(label, style: theme.textTheme.labelLarge),
        ],
      ),
    );
  }
}

final class _StatusProgress extends StatelessWidget {
  const _StatusProgress({
    required this.status,
    required this.count,
    required this.total,
  });

  final InterventionStatus status;
  final int count;
  final int total;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final label = interventionStatusLabel(l10n, status);
    return Padding(
      padding: const EdgeInsets.only(top: 12),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Expanded(child: Text(label)),
              Text(NumberFormat.decimalPattern(l10n.localeName).format(count)),
            ],
          ),
          const SizedBox(height: 5),
          LinearProgressIndicator(
            value: total == 0 ? 0 : count / total,
            color: interventionStatusColor(context, status),
            minHeight: 5,
            borderRadius: BorderRadius.circular(8),
            semanticsLabel: label,
          ),
        ],
      ),
    );
  }
}
