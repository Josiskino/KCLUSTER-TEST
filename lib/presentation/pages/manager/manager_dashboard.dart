import 'package:flutter/material.dart';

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

    return ListView(
      padding: const EdgeInsets.fromLTRB(16, 8, 16, 24),
      children: [
        Text('Operations overview', style: theme.textTheme.headlineSmall),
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
                  'Confirmed completion',
                  style: theme.textTheme.titleMedium,
                ),
                const SizedBox(height: 8),
                Text(
                  '${(completion * 100).round()}%',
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
                  semanticsLabel: 'Confirmed completion',
                ),
                const SizedBox(height: 8),
                Text(
                  '${metrics.confirmedCompleted} of ${metrics.total} interventions confirmed',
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
                label: 'Pending sync',
                count: metrics.pendingCount,
                icon: Icons.cloud_upload_outlined,
              ),
            ),
            const SizedBox(width: 10),
            Expanded(
              child: _SyncMetric(
                label: 'Sync errors',
                count: metrics.failedCount,
                icon: Icons.error_outline,
              ),
            ),
          ],
        ),
        const SizedBox(height: 8),
        Text(
          'Sync indicators reflect this device.',
          style: theme.textTheme.bodySmall,
        ),
        const SizedBox(height: 14),
        OperationsPanel(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('Status breakdown', style: theme.textTheme.titleMedium),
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
    return OperationsPanel(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, size: 20, color: theme.colorScheme.primary),
          const SizedBox(height: 6),
          Text('$count', style: theme.textTheme.headlineSmall),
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
    final label = interventionStatusLabel(status);
    return Padding(
      padding: const EdgeInsets.only(top: 12),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Expanded(child: Text(label)),
              Text('$count'),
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
