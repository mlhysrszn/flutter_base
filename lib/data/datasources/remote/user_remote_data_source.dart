import 'package:flutter_base/core/error/exceptions.dart';
import 'package:flutter_base/data/datasources/remote/api_client.dart';
import 'package:flutter_base/data/models/user_dto.dart';
import 'package:flutter_base/domain/datasources/user_remote_data_source.dart';
import 'package:flutter_base/domain/entities/user_entity.dart';

/// Implementation of UserRemoteDataSource
///
/// This is the DATA layer implementation of the domain interface
/// Handles actual API communication using ApiClient
/// Converts DTOs to Entities internally (DTO is data layer concern)
/// Validates response structure before parsing
class UserRemoteDataSourceImpl implements UserRemoteDataSource {
  final ApiClient _apiClient;

  UserRemoteDataSourceImpl({required ApiClient apiClient})
    : _apiClient = apiClient;

  @override
  Future<UserEntity> getCurrentUser() async {
    final response = await _apiClient.get('/users/me');
    _validateResponse(response.data);
    final dto = UserDto.fromJson(response.data['data'] as Map<String, dynamic>);
    return dto.toEntity();
  }

  @override
  Future<UserEntity> getUserById(String userId) async {
    final response = await _apiClient.get('/users/$userId');
    _validateResponse(response.data);
    final dto = UserDto.fromJson(response.data['data'] as Map<String, dynamic>);
    return dto.toEntity();
  }

  @override
  Future<List<UserEntity>> getUsers({int page = 1, int limit = 20}) async {
    final response = await _apiClient.get(
      '/users',
      queryParameters: {'page': page, 'limit': limit},
    );

    _validateResponseList(response.data);
    final List<dynamic> usersJson = response.data['data'] as List<dynamic>;
    final dtos = usersJson
        .map((json) => UserDto.fromJson(json as Map<String, dynamic>))
        .toList();
    return dtos.map((dto) => dto.toEntity()).toList();
  }

  @override
  Future<UserEntity> updateUser(
    String userId,
    Map<String, dynamic> data,
  ) async {
    final response = await _apiClient.put('/users/$userId', data: data);
    _validateResponse(response.data);
    final dto = UserDto.fromJson(response.data['data'] as Map<String, dynamic>);
    return dto.toEntity();
  }

  @override
  Future<void> deleteUser(String userId) async {
    await _apiClient.delete('/users/$userId');
  }

  @override
  Future<List<UserEntity>> searchUsers(String query) async {
    final response = await _apiClient.get(
      '/users/search',
      queryParameters: {'q': query},
    );

    _validateResponseList(response.data);
    final List<dynamic> usersJson = response.data['data'] as List<dynamic>;
    final dtos = usersJson
        .map((json) => UserDto.fromJson(json as Map<String, dynamic>))
        .toList();
    return dtos.map((dto) => dto.toEntity()).toList();
  }

  /// Validates response structure for single object responses
  void _validateResponse(dynamic data) {
    if (data == null) {
      throw ServerException(message: 'Response data is null', statusCode: null);
    }

    if (data is! Map<String, dynamic>) {
      throw ServerException(
        message: 'Invalid response format: expected Map<String, dynamic>',
        statusCode: null,
      );
    }

    if (!data.containsKey('data')) {
      throw ServerException(
        message: 'Response missing "data" field',
        statusCode: null,
      );
    }

    if (data['data'] is! Map<String, dynamic>) {
      throw ServerException(
        message: 'Invalid data format: expected Map<String, dynamic>',
        statusCode: null,
      );
    }
  }

  /// Validates response structure for list responses
  void _validateResponseList(dynamic data) {
    if (data == null) {
      throw ServerException(message: 'Response data is null', statusCode: null);
    }

    if (data is! Map<String, dynamic>) {
      throw ServerException(
        message: 'Invalid response format: expected Map<String, dynamic>',
        statusCode: null,
      );
    }

    if (!data.containsKey('data')) {
      throw ServerException(
        message: 'Response missing "data" field',
        statusCode: null,
      );
    }

    if (data['data'] is! List) {
      throw ServerException(
        message: 'Invalid data format: expected List',
        statusCode: null,
      );
    }
  }
}
