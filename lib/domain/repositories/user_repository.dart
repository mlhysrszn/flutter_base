import 'package:dartz/dartz.dart';
import 'package:flutter_base/core/error/failures.dart';
import 'package:flutter_base/domain/entities/user_entity.dart';

/// Repository interface for User operations
///
/// This is the contract that the data layer must implement
/// It uses Either&lt;Failure, Success&gt; pattern for error handling
abstract class UserRepository {
  /// Get the current authenticated user
  Future<Either<Failure, UserEntity>> getCurrentUser();

  /// Get a user by ID
  Future<Either<Failure, UserEntity>> getUserById(String userId);

  /// Get a list of users with pagination
  Future<Either<Failure, List<UserEntity>>> getUsers({
    int page = 1,
    int limit = 20,
  });

  /// Update user profile
  Future<Either<Failure, UserEntity>> updateUser(UserEntity user);

  /// Delete user account
  Future<Either<Failure, void>> deleteUser(String userId);

  /// Search users by name or email
  Future<Either<Failure, List<UserEntity>>> searchUsers(String query);
}
