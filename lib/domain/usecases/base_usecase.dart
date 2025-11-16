import 'package:dartz/dartz.dart';
import 'package:flutter_base/core/error/failures.dart';

/// Base use case class for all use cases
///
/// ReturnType - The return type of the use case
/// Params - The parameters required to execute the use case
///
/// Use [NoParams] if the use case doesn't require any parameters
abstract class UseCase<ReturnType, Params> {
  Future<Either<Failure, ReturnType>> call(Params params);
}

/// Use this class when a use case doesn't require any parameters
class NoParams {
  const NoParams();
}
