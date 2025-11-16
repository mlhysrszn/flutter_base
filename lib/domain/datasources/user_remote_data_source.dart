import 'package:flutter_base/data/models/user_dto.dart';

/// Remote data source interface for User API operations
///
/// This interface belongs in the DOMAIN layer (Dependency Inversion Principle)
/// The data layer will implement this interface
/// This allows the repository to depend on an abstraction, not a concrete implementation
abstract class UserRemoteDataSource {
  Future<UserDto> getCurrentUser();
  Future<UserDto> getUserById(String userId);
  Future<List<UserDto>> getUsers({int page = 1, int limit = 20});
  Future<UserDto> updateUser(String userId, Map<String, dynamic> data);
  Future<void> deleteUser(String userId);
  Future<List<UserDto>> searchUsers(String query);
}

