import 'package:flutter/cupertino.dart' show CupertinoIcons;
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/platform/platform_ui.dart';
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
import 'widgets/workspace_role_selector.dart';

final class HomeScreen extends ConsumerWidget {
  const HomeScreen({required this.title, super.key});

  final String title;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final workspace = ref.watch(workspaceViewModelProvider);
    final controller = ref.read(workspaceViewModelProvider.notifier);
    final feed = ref.watch(interventionViewModelProvider);
    final isManager = workspace.role == WorkspaceRole.manager;
    final theme = Theme.of(context);

    return PlatformPage(
      title: title,
      navigation: PlatformNavigation(
        selectedIndex: workspace.showMap ? 1 : 0,
        onSelected: (index) => controller.showMap(index == 1),
        destinations: [
          if (isManager)
            const PlatformDestination(
              label: 'Overview',
              icon: Icons.dashboard_outlined,
              selectedIcon: Icons.dashboard,
              cupertinoIcon: CupertinoIcons.chart_bar,
              sfSymbol: 'chart.bar',
            )
          else
            const PlatformDestination(
              label: 'List',
              icon: Icons.list_alt_outlined,
              selectedIcon: Icons.list_alt,
              cupertinoIcon: CupertinoIcons.list_bullet,
              sfSymbol: 'list.bullet',
            ),
          const PlatformDestination(
            label: 'Map',
            icon: Icons.map_outlined,
            selectedIcon: Icons.map,
            cupertinoIcon: CupertinoIcons.map,
            sfSymbol: 'map',
          ),
        ],
      ),
      body: Material(
        color: theme.scaffoldBackgroundColor,
        child: SafeArea(
          child: Column(
            children: [
              Padding(
                padding: const EdgeInsets.fromLTRB(16, 8, 16, 6),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    WorkspaceRoleSelector(
                      role: workspace.role,
                      onSelected: controller.selectRole,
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
                                style: theme.textTheme.labelMedium,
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
