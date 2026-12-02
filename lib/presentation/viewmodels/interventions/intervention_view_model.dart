import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../../core/providers/firebase/firebase_providers.dart';
import '../../../core/providers/interventions/intervention_providers.dart';
import '../../../core/providers/preferences/shared_preferences_provider.dart';
import '../../../domain/entities/interventions/intervention.dart';

part 'intervention_view_model.g.dart';

@Riverpod(keepAlive: true)
class ValidationFeedback extends _$ValidationFeedback {
  @override
  Map<String, InterventionSync> build() {
    final uid = ref.watch(appSessionProvider).value?.uid;
    if (uid == null) return const {};
    final prefs = ref.watch(sharedPreferencesProvider);
    final failures = prefs.getStringList(_key(uid)) ?? const <String>[];
    return {for (final id in failures) id: InterventionSync.failed};
  }

  Future<void> validate(String id) async {
    final uid = ref.read(appSessionProvider).value?.uid;
    if (uid == null || state[id] == InterventionSync.pending) return;

    final prefs = ref.read(sharedPreferencesProvider);
    final action = ref.read(validateInterventionProvider.future);
    state = {...state, id: InterventionSync.pending};
    var failed = true;
    try {
      failed = (await (await action)(id)).isLeft();
    } on Exception {
      // Retain the failed attempt so the technician can retry it.
    } finally {
      if (ref.mounted && ref.read(appSessionProvider).value?.uid == uid) {
        final updated = {...state}..remove(id);
        if (failed) updated[id] = InterventionSync.failed;
        state = updated;
        await prefs.setStringList(_key(uid), [
          for (final entry in updated.entries)
            if (entry.value == InterventionSync.failed) entry.key,
        ]);
      }
    }
  }

  static String _key(String uid) => 'failed_intervention_validations.$uid';
}

@riverpod
AsyncValue<InterventionFeed> interventionViewModel(Ref ref) {
  final feedback = ref.watch(validationFeedbackProvider);
  return ref
      .watch(interventionFeedProvider)
      .whenData(
        (feed) => InterventionFeed(
          isFromCache: feed.isFromCache,
          items: [
            for (final intervention in feed.items)
              if (intervention.sync == InterventionSync.pending ||
                  intervention.status == InterventionStatus.completed)
                intervention
              else
                intervention.withSync(
                  feedback[intervention.id] ?? intervention.sync,
                ),
          ],
        ),
      );
}
