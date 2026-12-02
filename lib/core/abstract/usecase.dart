import 'package:fpdart/fpdart.dart';

import 'failure.dart';

abstract interface class UseCase<T, Params> {
  Future<Either<Failure, T>> call(Params params);
}

final class NoParams {
  const NoParams();
}
