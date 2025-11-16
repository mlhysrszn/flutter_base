import 'package:dartz/dartz.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter_base/core/error/failures.dart';
import 'package:flutter_base/domain/entities/user_entity.dart';
import 'package:flutter_base/domain/repositories/user_repository.dart';
import 'package:flutter_base/domain/usecases/base_usecase.dart';

/// Use case for updating user profile
/// 
/// Example:
/// ```dart
/// final useCase = UpdateUserUseCase(userRepository);
/// final updatedUser = user.copyWith(name: 'New Name');
/// final result = await useCase(UpdateUserParams(user: updatedUser));
/// 
/// result.fold(
///   (failure) => print('Error: ${failure.message}'),
///   (user) => print('User updated: ${user.name}'),
/// );
/// ```
class UpdateUserUseCase implements UseCase<UserEntity, UpdateUserParams> {
  final UserRepository _repository;

  UpdateUserUseCase(this._repository);

  @override
  Future<Either<Failure, UserEntity>> call(UpdateUserParams params) {
    return _repository.updateUser(params.user);
  }
}

class UpdateUserParams extends Equatable {
  final UserEntity user;

  const UpdateUserParams({required this.user});

  @override
  List<Object?> get props => [user];
}

