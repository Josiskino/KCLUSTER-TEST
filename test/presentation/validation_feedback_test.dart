import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:kcluster/core/providers/firebase/firebase_providers.dart';
import 'package:kcluster/core/providers/interventions/intervention_providers.dart';
import 'package:kcluster/core/providers/preferences/shared_preferences_provider.dart';
import 'package:kcluster/domain/entities/interventions/intervention.dart';
import 'package:kcluster/domain/entities/session/app_session.dart';
import 'package:kcluster/presentation/viewmodels/interventions/intervention_view_model.dart';
import 'package:shared_preferences/shared_preferences.dart';

Intervention intervention(
  String id,
  InterventionStatus status,
  InterventionSync sync,
) => Intervention(
  id: id,
  title: 'Network cabinet',
  address: 'North site',
  description: 'Check cabinet power.',
  latitude: 6.13,
  longitude: 1.22,
  scheduledAt: DateTime.utc(2026, 12, 3, 9),
  status: status,
  sync: sync,
);

void main() {
  test(
    'reconciles restored pending writes with authoritative snapshots',
    () async {
      TestWidgetsFlutterBinding.ensureInitialized();
      const key = 'intervention_validations.technician';
      SharedPreferences.setMockInitialValues({
        key: ['pending:rejected', 'pending:completed', 'pending:queued'],
      });
      final preferences = await SharedPreferences.getInstance();
      final feeds = StreamController<InterventionFeed>();
      addTearDown(feeds.close);
      final container = ProviderContainer.test(
        overrides: [
          appSessionProvider.overrideWith(
            (ref) async =>
                const AppSession(uid: 'technician', isAnonymous: true),
          ),
          sharedPreferencesProvider.overrideWithValue(preferences),
          interventionFeedProvider.overrideWith((ref) => feeds.stream),
        ],
      );
      await container.read(appSessionProvider.future);
      final result = Completer<Map<String, InterventionSync>>();
      final subscription = container.listen(validationFeedbackProvider, (
        _,
        next,
      ) {
        if (next['rejected'] == InterventionSync.failed &&
            !result.isCompleted) {
          result.complete(next);
        }
      });
      addTearDown(subscription.close);
      expect(
        container.read(validationFeedbackProvider)['rejected'],
        InterventionSync.pending,
      );

      feeds.add(
        InterventionFeed(
          isFromCache: true,
          items: [
            intervention(
              'rejected',
              InterventionStatus.scheduled,
              InterventionSync.synced,
            ),
          ],
        ),
      );
      await Future<void>.delayed(Duration.zero);
      expect(
        container.read(validationFeedbackProvider)['rejected'],
        InterventionSync.pending,
      );

      feeds.add(
        InterventionFeed(
          isFromCache: false,
          items: [
            intervention(
              'rejected',
              InterventionStatus.scheduled,
              InterventionSync.synced,
            ),
            intervention(
              'completed',
              InterventionStatus.completed,
              InterventionSync.synced,
            ),
            intervention(
              'queued',
              InterventionStatus.completed,
              InterventionSync.pending,
            ),
          ],
        ),
      );
      expect(await result.future.timeout(const Duration(seconds: 2)), {
        'rejected': InterventionSync.failed,
        'queued': InterventionSync.pending,
      });
      expect(
        preferences.getStringList(key),
        unorderedEquals(['failed:rejected', 'pending:queued']),
      );
    },
  );
}
