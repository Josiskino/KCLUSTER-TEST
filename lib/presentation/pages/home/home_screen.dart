import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/providers/firebase/firebase_providers.dart';
import '../../../core/providers/interventions/intervention_providers.dart';
import '../../../domain/entities/interventions/intervention.dart';
import '../../../domain/entities/interventions/intervention_metrics.dart';
import '../../viewmodels/interventions/intervention_view_model.dart';
import '../../viewmodels/workspace/workspace_view_model.dart';
import '../../widgets/common/platform_page.dart';
import '../../widgets/interventions/operations_panel.dart';
import '../interventions/intervention_list.dart';
import '../interventions/intervention_map.dart';
import '../manager/manager_dashboard.dart';

final class HomeScreen extends ConsumerWidget {
  const HomeScreen({required this.title, super.key});

  final String title;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final workspace = ref.watch(workspaceViewModelProvider);
    final controller = ref.read(workspaceViewModelProvider.notifier);
    final feed = ref.watch(interventionViewModelProvider);
    final isManager = workspace.role == WorkspaceRole.manager;
    final colors = Theme.of(context).colorScheme;

    return PlatformPage(
      title: title,
      body: Material(
        color: colors.surfaceContainerLowest,
        child: SafeArea(
          child: Column(
            children: [
              Padding(
                padding: const EdgeInsets.fromLTRB(16, 8, 16, 6),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    SegmentedButton<WorkspaceRole>(
                      expandedInsets: EdgeInsets.zero,
                      showSelectedIcon: false,
                      selected: {workspace.role},
                      segments: const [
                        ButtonSegment(
                          value: WorkspaceRole.technician,
                          label: Text('Technician'),
                          icon: Icon(Icons.handyman_outlined, size: 18),
                        ),
                        ButtonSegment(
                          value: WorkspaceRole.manager,
                          label: Text('Manager'),
                          icon: Icon(Icons.insights_outlined, size: 18),
                        ),
                      ],
                      onSelectionChanged: (selection) =>
                          controller.selectRole(selection.single),
                    ),
                    const SizedBox(height: 4),
                    SegmentedButton<bool>(
                      expandedInsets: EdgeInsets.zero,
                      showSelectedIcon: false,
                      selected: {workspace.showMap},
                      segments: [
                        ButtonSegment(
                          value: false,
                          label: Text(isManager ? 'Overview' : 'List'),
                          icon: Icon(
                            isManager
                                ? Icons.dashboard_outlined
                                : Icons.list_alt_outlined,
                            size: 18,
                          ),
                        ),
                        const ButtonSegment(
                          value: true,
                          label: Text('Map'),
                          icon: Icon(Icons.map_outlined, size: 18),
                        ),
                      ],
                      onSelectionChanged: (selection) =>
                          controller.showMap(selection.single),
                    ),
                    if (feed.value?.isFromCache ?? false)
                      Padding(
                        padding: const EdgeInsets.only(top: 6),
                        child: Row(
                          children: [
                            const Icon(Icons.cloud_off_outlined, size: 17),
                            const SizedBox(width: 7),
                            Expanded(
                              child: Text(
                                'Showing cached interventions',
                                style: Theme.of(context).textTheme.labelMedium,
                              ),
                            ),
                          ],
                        ),
                      ),
                  ],
                ),
              ),
              Expanded(
                child: feed.when(
                  loading: () =>
                      const Center(child: CircularProgressIndicator()),
                  error: (error, _) => OperationsMessage(
                    heading: 'Unable to load interventions',
                    message:
                        error is FormatException &&
                            error.message.startsWith(
                              'Missing Firebase build option',
                            )
                        ? 'Configure Firebase for this build or start the local demo.'
                        : 'Check your connection and try again.',
                    onRetry: () {
                      ref.invalidate(appSessionProvider);
                      ref.invalidate(interventionFeedProvider);
                    },
                  ),
                  data: (feed) => _WorkspaceContent(
                    feed: feed,
                    isManager: isManager,
                    showMap: workspace.showMap,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

final class _WorkspaceContent extends StatelessWidget {
  const _WorkspaceContent({
    required this.feed,
    required this.isManager,
    required this.showMap,
  });

  final InterventionFeed feed;
  final bool isManager;
  final bool showMap;

  @override
  Widget build(BuildContext context) {
    if (isManager && !showMap) {
      return ManagerDashboard(metrics: InterventionMetrics.from(feed.items));
    }
    if (feed.items.isEmpty) {
      return OperationsMessage(
        heading: 'No interventions yet',
        message: feed.isFromCache
            ? 'Connect to load the interventions for this workspace.'
            : 'Interventions will appear here when they are scheduled.',
      );
    }
    if (showMap) return InterventionMap(items: feed.items);
    return InterventionList(items: feed.items);
  }
}
