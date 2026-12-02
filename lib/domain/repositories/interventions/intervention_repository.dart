import 'package:fpdart/fpdart.dart';

import '../../../core/abstract/failure.dart';
import '../../entities/interventions/intervention.dart';

abstract interface class InterventionRepository {
  Stream<InterventionFeed> watchInterventions();

  Future<Either<Failure, Unit>> validate(String interventionId);
}
