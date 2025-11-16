import 'package:flutter_base/data/datasources/remote/api_client.dart';
import 'package:flutter_base/data/models/user_dto.dart';
import 'package:flutter_base/domain/datasources/user_remote_data_source.dart';

/// Implementation of UserRemoteDataSource
///
/// This is the DATA layer implementation of the domain interface
/// Handles actual API communication using ApiClient
/// Works with DTOs and throws exceptions on errors
class UserRemoteDataSourceImpl implements UserRemoteDataSource {
  final ApiClient _apiClient;

  UserRemoteDataSourceImpl({required ApiClient apiClient})
    : _apiClient = apiClient;

  @override
  Future<UserDto> getCurrentUser() async {
    final response = await _apiClient.get('/users/me');
    return UserDto.fromJson(response.data['data'] as Map<String, dynamic>);
  }

  @override
  Future<UserDto> getUserById(String userId) async {
    final response = await _apiClient.get('/users/$userId');
    return UserDto.fromJson(response.data['data'] as Map<String, dynamic>);
  }

  @override
  Future<List<UserDto>> getUsers({int page = 1, int limit = 20}) async {
    final response = await _apiClient.get(
      '/users',
      queryParameters: {'page': page, 'limit': limit},
    );

    final List<dynamic> usersJson = response.data['data'] as List<dynamic>;
    return usersJson
        .map((json) => UserDto.fromJson(json as Map<String, dynamic>))
        .toList();
  }

  @override
  Future<UserDto> updateUser(String userId, Map<String, dynamic> data) async {
    final response = await _apiClient.put('/users/$userId', data: data);
    return UserDto.fromJson(response.data['data'] as Map<String, dynamic>);
  }

  @override
  Future<void> deleteUser(String userId) async {
    await _apiClient.delete('/users/$userId');
  }

  @override
  Future<List<UserDto>> searchUsers(String query) async {
    final response = await _apiClient.get(
      '/users/search',
      queryParameters: {'q': query},
    );

    final List<dynamic> usersJson = response.data['data'] as List<dynamic>;
    return usersJson
        .map((json) => UserDto.fromJson(json as Map<String, dynamic>))
        .toList();
  }
}
