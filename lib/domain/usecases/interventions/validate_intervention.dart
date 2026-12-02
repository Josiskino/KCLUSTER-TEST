import 'package:fpdart/fpdart.dart';

import '../../../core/abstract/failure.dart';
import '../../../core/abstract/usecase.dart';
import '../../repositories/interventions/intervention_repository.dart';

final class ValidateIntervention implements UseCase<Unit, String> {
  const ValidateIntervention(this._repository);

  final InterventionRepository _repository;

  @override
  Future<Either<Failure, Unit>> call(String params) =>
      _repository.validate(params);
}
