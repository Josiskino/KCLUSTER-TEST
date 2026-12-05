import 'package:go_router/go_router.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../core/l10n/generated/app_localizations.dart';
import '../../core/platform/platform_ui_provider.dart';
import '../../presentation/app_entry.dart';
import '../../presentation/pages/interventions/intervention_details_screen.dart';
import '../../presentation/widgets/common/platform_page.dart';
import 'app_routes.dart';

part 'app_router.g.dart';

@Riverpod(keepAlive: true)
GoRouter appRouter(Ref ref) {
  final motion = ref.watch(platformUiProvider).motion;
  final router = GoRouter(
    initialLocation: AppRoutes.home,
    routes: [
      GoRoute(
        path: AppRoutes.home,
        pageBuilder: (context, state) =>
            motion.page<void>(key: state.pageKey, child: const AppEntry()),
      ),
      GoRoute(
        path: AppRoutes.interventionPattern,
        pageBuilder: (context, state) => motion.page<void>(
          key: state.pageKey,
          child: InterventionDetailsScreen(id: state.pathParameters['id']!),
        ),
      ),
    ],
    errorBuilder: (context, state) =>
        PlatformPage(title: AppLocalizations.of(context).pageNotFound),
  );
  ref.onDispose(router.dispose);
  return router;
}
