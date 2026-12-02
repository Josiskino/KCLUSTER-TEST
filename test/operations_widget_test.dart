import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:kcluster/app.dart';
import 'package:kcluster/core/providers/interventions/intervention_providers.dart';
import 'package:kcluster/domain/entities/interventions/intervention.dart';

void main() {
  testWidgets('switches from the technician list to live manager metrics', (
    tester,
  ) async {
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
          interventionFeedProvider.overrideWith((ref) => Stream.value(feed)),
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
