import 'package:dartz/dartz.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter_base/core/error/failures.dart';
import 'package:flutter_base/domain/entities/user_entity.dart';
import 'package:flutter_base/domain/repositories/user_repository.dart';
import 'package:flutter_base/domain/usecases/base_usecase.dart';

/// Use case for searching users by name or email
///
/// Example:
/// ```dart
/// final useCase = SearchUsersUseCase(userRepository);
/// final result = await useCase(const SearchUsersParams(query: 'john'));
///
/// result.fold(
///   (failure) => print('Error: ${failure.message}'),
///   (users) => print('Found ${users.length} matching users'),
/// );
/// ```
class SearchUsersUseCase
    implements UseCase<List<UserEntity>, SearchUsersParams> {
  final UserRepository _repository;

  SearchUsersUseCase(this._repository);

  @override
  Future<Either<Failure, List<UserEntity>>> call(SearchUsersParams params) {
    if (params.query.isEmpty) {
      return Future.value(
        Left(ValidationFailure(message: 'Search query cannot be empty')),
      );
    }

    return _repository.searchUsers(params.query);
  }
}

class SearchUsersParams extends Equatable {
  final String query;

  const SearchUsersParams({required this.query});

  @override
  List<Object?> get props => [query];
}
