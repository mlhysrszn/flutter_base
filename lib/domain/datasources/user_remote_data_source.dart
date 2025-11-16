import 'package:flutter_base/domain/entities/user_entity.dart';

/// Remote data source interface for User API operations
///
/// This interface belongs in the DOMAIN layer (Dependency Inversion Principle)
/// The data layer will implement this interface
/// This interface works with domain entities, not DTOs
/// The implementation handles the conversion from DTOs to Entities
abstract class UserRemoteDataSource {
  /// Get the current authenticated user
  Future<UserEntity> getCurrentUser();

  /// Get a user by ID
  Future<UserEntity> getUserById(String userId);

  /// Get a list of users with pagination
  Future<List<UserEntity>> getUsers({int page = 1, int limit = 20});

  /// Update user profile
  Future<UserEntity> updateUser(String userId, Map<String, dynamic> data);

  /// Delete user account
  Future<void> deleteUser(String userId);

  /// Search users by name or email
  Future<List<UserEntity>> searchUsers(String query);
}

