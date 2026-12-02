import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../../data/datasources/remote/firebase/intervention_firebase_data_source.dart';
import '../../../data/repositories/intervention_repository_impl.dart';
import '../../../domain/entities/interventions/intervention.dart';
import '../../../domain/repositories/interventions/intervention_repository.dart';
import '../../../domain/usecases/interventions/validate_intervention.dart';
import '../firebase/firebase_providers.dart';

part 'intervention_providers.g.dart';

@Riverpod(keepAlive: true)
Future<InterventionRepository> interventionRepository(Ref ref) async {
  final session = await ref.watch(appSessionProvider.future);
  final database = await ref.watch(firestoreProvider.future);
  return InterventionRepositoryImpl(
    InterventionFirebaseDataSource(database),
    uid: session.uid,
  );
}

@Riverpod(keepAlive: true)
Stream<InterventionFeed> interventionFeed(Ref ref) async* {
  final repository = await ref.watch(interventionRepositoryProvider.future);
  yield* repository.watchInterventions();
}

@Riverpod(keepAlive: true)
Future<ValidateIntervention> validateIntervention(Ref ref) async =>
    ValidateIntervention(
      await ref.watch(interventionRepositoryProvider.future),
    );
