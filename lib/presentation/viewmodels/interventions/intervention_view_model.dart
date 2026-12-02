import 'dart:async';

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
    final entries = prefs.getStringList(_key(uid)) ?? const <String>[];
    final restored = {
      for (final entry in entries)
        if (entry.startsWith('pending:'))
          entry.substring(8): InterventionSync.pending
        else if (entry.startsWith('failed:'))
          entry.substring(7): InterventionSync.failed,
    };
    final unresolved = {
      for (final entry in restored.entries)
        if (entry.value == InterventionSync.pending) entry.key,
    };

    if (unresolved.isNotEmpty) {
      ref.listen(interventionFeedProvider, (_, snapshot) {
        final feed = snapshot.value;
        if (feed == null || feed.isFromCache || unresolved.isEmpty) return;
        // Defer the reconciliation when the listener fires during build.
        unawaited(
          Future<void>.microtask(() => _reconcile(uid, feed, unresolved)),
        );
      }, fireImmediately: true);
    }
    return restored;
  }

  Future<void> validate(String id) async {
    final uid = ref.read(appSessionProvider).value?.uid;
    if (uid == null || state[id] == InterventionSync.pending) return;

    state = {...state, id: InterventionSync.pending};
    var failed = true;
    try {
      await _persist(uid);
      if (!_isCurrentSession(uid)) return;
      final action = await ref.read(validateInterventionProvider.future);
      failed = (await action(id)).isLeft();
    } on Exception {
      // Keep the failed attempt available for a retry.
    } finally {
      if (_isCurrentSession(uid)) {
        final updated = {...state}..remove(id);
        if (failed) updated[id] = InterventionSync.failed;
        state = updated;
        await _persist(uid);
      }
    }
  }

  Future<void> _reconcile(
    String uid,
    InterventionFeed feed,
    Set<String> unresolved,
  ) async {
    if (!_isCurrentSession(uid)) return;
    final updated = {...state};
    var changed = false;
    for (final item in feed.items) {
      if (item.sync == InterventionSync.pending ||
          !unresolved.remove(item.id)) {
        continue;
      }
      changed = true;
      if (item.status == InterventionStatus.completed) {
        updated.remove(item.id);
      } else {
        updated[item.id] = InterventionSync.failed;
      }
    }
    if (changed) {
      state = updated;
      await _persist(uid);
    }
  }

  bool _isCurrentSession(String uid) =>
      ref.mounted && ref.read(appSessionProvider).value?.uid == uid;

  Future<void> _persist(String uid) async {
    final prefs = ref.read(sharedPreferencesProvider);
    try {
      await prefs.setStringList(_key(uid), [
        for (final entry in state.entries) '${entry.value.name}:${entry.key}',
      ]);
    } on Exception {
      // Firestore still owns the queued write if the feedback cannot be saved.
    }
  }

  static String _key(String uid) => 'intervention_validations.$uid';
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
