import 'package:dartz/dartz.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter_base/core/error/failures.dart';
import 'package:flutter_base/domain/entities/user_entity.dart';
import 'package:flutter_base/domain/repositories/user_repository.dart';
import 'package:flutter_base/domain/usecases/base_usecase.dart';

/// Use case for getting a list of users with pagination
///
/// Example:
/// ```dart
/// final useCase = GetUsersUseCase(userRepository);
/// final result = await useCase(const GetUsersParams(page: 1, limit: 20));
///
/// result.fold(
///   (failure) => print('Error: ${failure.message}'),
///   (users) => print('Found ${users.length} users'),
/// );
/// ```
class GetUsersUseCase implements UseCase<List<UserEntity>, GetUsersParams> {
  final UserRepository _repository;

  GetUsersUseCase(this._repository);

  @override
  Future<Either<Failure, List<UserEntity>>> call(GetUsersParams params) {
    return _repository.getUsers(page: params.page, limit: params.limit);
  }
}

class GetUsersParams extends Equatable {
  final int page;
  final int limit;

  const GetUsersParams({this.page = 1, this.limit = 20});

  @override
  List<Object?> get props => [page, limit];
}
