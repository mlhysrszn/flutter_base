import 'package:dartz/dartz.dart';
import 'package:flutter_base/core/error/failures.dart';
import 'package:flutter_base/domain/entities/user_entity.dart';
import 'package:flutter_base/domain/repositories/user_repository.dart';
import 'package:flutter_base/domain/usecases/base_usecase.dart';

/// Use case for getting the current authenticated user
///
/// Example:
/// ```dart
/// final useCase = GetCurrentUserUseCase(userRepository);
/// final result = await useCase(const NoParams());
///
/// result.fold(
///   (failure) => print('Error: ${failure.message}'),
///   (user) => print('User: ${user.name}'),
/// );
/// ```
class GetCurrentUserUseCase implements UseCase<UserEntity, NoParams> {
  final UserRepository _repository;

  GetCurrentUserUseCase(this._repository);

  @override
  Future<Either<Failure, UserEntity>> call(NoParams params) {
    return _repository.getCurrentUser();
  }
}
