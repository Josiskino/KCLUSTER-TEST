import 'package:firebase_core/firebase_core.dart';
import 'package:fpdart/fpdart.dart';

import '../../core/abstract/failure.dart';
import '../../domain/entities/interventions/intervention.dart';
import '../../domain/repositories/interventions/intervention_repository.dart';
import '../datasources/remote/firebase/intervention_firebase_data_source.dart';
import '../models/interventions/intervention_model.dart';

final class InterventionRepositoryImpl implements InterventionRepository {
  const InterventionRepositoryImpl(this._source, {required this._uid});

  final InterventionFirebaseDataSource _source;
  final String _uid;

  @override
  Stream<InterventionFeed> watchInterventions() =>
      _source.watchInterventions().map(
        (snapshot) => InterventionFeed(
          items: List.unmodifiable(
            snapshot.docs.map(
              (document) => InterventionModel(document).toEntity(),
            ),
          ),
          isFromCache: snapshot.metadata.isFromCache,
        ),
      );

  @override
  Future<Either<Failure, Unit>> validate(String interventionId) async {
    try {
      await _source.validate(interventionId, uid: _uid);
      return const Right(unit);
    } on FirebaseException catch (error) {
      return Left(
        ServerFailure(
          'The validation could not be synchronized.',
          code: error.code,
        ),
      );
    }
  }
}
