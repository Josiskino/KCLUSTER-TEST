import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../../config/router/app_routes.dart';
import '../../../core/l10n/generated/app_localizations.dart';
import '../../../domain/entities/interventions/intervention.dart';
import '../../widgets/interventions/intervention_badges.dart';

final class InterventionList extends StatelessWidget {
  const InterventionList({required this.items, super.key});

  final List<Intervention> items;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final l10n = AppLocalizations.of(context);
    return ListView.separated(
      key: const PageStorageKey('technician-interventions'),
      padding: const EdgeInsets.fromLTRB(16, 8, 16, 24),
      itemCount: items.length + 1,
      separatorBuilder: (_, _) => const SizedBox(height: 10),
      itemBuilder: (context, index) {
        if (index == 0) {
          return Padding(
            padding: const EdgeInsets.only(bottom: 4),
            child: Text(
              l10n.interventions,
              style: theme.textTheme.headlineSmall,
            ),
          );
        }

        final intervention = items[index - 1];
        return Card(
          color: theme.cardColor,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
            side: BorderSide(color: theme.colorScheme.outlineVariant),
          ),
          elevation: 0,
          margin: EdgeInsets.zero,
          clipBehavior: Clip.antiAlias,
          child: ListTile(
            contentPadding: const EdgeInsets.symmetric(
              horizontal: 14,
              vertical: 8,
            ),
            title: Text(intervention.title, style: theme.textTheme.titleMedium),
            subtitle: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const SizedBox(height: 3),
                Text(intervention.address),
                const SizedBox(height: 8),
                Wrap(
                  spacing: 6,
                  runSpacing: 5,
                  children: [
                    InterventionStatusBadge(intervention.status),
                    if (intervention.sync != InterventionSync.synced)
                      InterventionSyncBadge(intervention.sync),
                  ],
                ),
              ],
            ),
            trailing: const Icon(Icons.chevron_right),
            onTap: () => context.push(AppRoutes.intervention(intervention.id)),
          ),
        );
      },
    );
  }
}
