import 'package:flutter/material.dart';

import '../../../core/l10n/generated/app_localizations.dart';
import '../../../domain/entities/interventions/intervention.dart';

String interventionStatusLabel(
  AppLocalizations l10n,
  InterventionStatus status,
) => switch (status) {
  InterventionStatus.scheduled => l10n.statusScheduled,
  InterventionStatus.inProgress => l10n.statusInProgress,
  InterventionStatus.completed => l10n.statusCompleted,
};

Color interventionStatusColor(BuildContext context, InterventionStatus status) {
  final colors = Theme.of(context).colorScheme;
  return switch (status) {
    InterventionStatus.scheduled => colors.onSurfaceVariant,
    InterventionStatus.inProgress => colors.primary,
    InterventionStatus.completed =>
      colors.brightness == Brightness.dark
          ? const Color(0xFF7DDABA)
          : const Color(0xFF087658),
  };
}

final class InterventionStatusBadge extends StatelessWidget {
  const InterventionStatusBadge(this.status, {super.key});

  final InterventionStatus status;

  @override
  Widget build(BuildContext context) => _Badge(
    label: interventionStatusLabel(AppLocalizations.of(context), status),
    color: interventionStatusColor(context, status),
  );
}

final class InterventionSyncBadge extends StatelessWidget {
  const InterventionSyncBadge(this.sync, {super.key});

  final InterventionSync sync;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    final l10n = AppLocalizations.of(context);
    return switch (sync) {
      InterventionSync.synced => const SizedBox.shrink(),
      InterventionSync.pending => _Badge(
        label: l10n.pendingSync,
        color: colors.primary,
        icon: Icons.cloud_upload_outlined,
      ),
      InterventionSync.failed => _Badge(
        label: l10n.syncFailed,
        color: colors.error,
        icon: Icons.error_outline,
      ),
    };
  }
}

final class _Badge extends StatelessWidget {
  const _Badge({required this.label, required this.color, this.icon});

  final String label;
  final Color color;
  final IconData? icon;

  @override
  Widget build(BuildContext context) => Container(
    padding: const EdgeInsets.symmetric(horizontal: 9, vertical: 5),
    decoration: BoxDecoration(
      borderRadius: BorderRadius.circular(16),
      color: color.withValues(alpha: .10),
    ),
    child: Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        if (icon != null) ...[
          Icon(icon, size: 14, color: color),
          const SizedBox(width: 5),
        ],
        Flexible(
          child: Text(
            label,
            style: Theme.of(context).textTheme.labelMedium
                ?.copyWith(color: color),
          ),
        ),
      ],
    ),
  );
}
