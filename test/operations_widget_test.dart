import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:kcluster/app.dart';
import 'package:kcluster/core/platform/app_platform.dart';
import 'package:kcluster/core/platform/platform_ui_provider.dart';
import 'package:kcluster/core/providers/interventions/intervention_providers.dart';
import 'package:kcluster/core/providers/preferences/shared_preferences_provider.dart';
import 'package:kcluster/domain/entities/interventions/intervention.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  for (final platform in [AppPlatform.android, AppPlatform.ios]) {
    testWidgets('opens interventions and manager metrics on ${platform.name}', (
      tester,
    ) async {
      SharedPreferences.setMockInitialValues({});
      final preferences = await SharedPreferences.getInstance();
      final feed = InterventionFeed(
        isFromCache: false,
        items: [
          for (final (id, title, status) in [
            ('first', 'Network cabinet', InterventionStatus.scheduled),
            ('second', 'Router replacement', InterventionStatus.completed),
          ])
            Intervention(
              id: id,
              title: title,
              address: 'North site',
              description: 'Check cabinet power.',
              latitude: 6.13,
              longitude: 1.22,
              scheduledAt: DateTime.utc(2026, 12, 3, 9),
              status: status,
              sync: InterventionSync.synced,
            ),
        ],
      );

      await tester.pumpWidget(
        ProviderScope(
          overrides: [
            appPlatformProvider.overrideWithValue(platform),
            interventionFeedProvider.overrideWith((ref) => Stream.value(feed)),
            sharedPreferencesProvider.overrideWithValue(preferences),
          ],
          child: const KclusterApp(),
        ),
      );
      await tester.pumpAndSettle();

      expect(find.text('Network cabinet'), findsOneWidget);
      await tester.tap(find.text('Network cabinet'));
      await tester.pumpAndSettle();
      expect(find.text('Validate intervention'), findsOneWidget);
      await tester.pageBack();
      await tester.pumpAndSettle();

      await tester.tap(find.text('Manager'));
      await tester.pumpAndSettle();

      expect(find.text('50%'), findsOneWidget);
      expect(find.text('Status breakdown'), findsOneWidget);
    });
  }
}
