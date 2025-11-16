import 'package:dio/dio.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mockito/annotations.dart';
import 'package:mockito/mockito.dart';
import 'package:flutter_base/core/error/exceptions.dart';
import 'package:flutter_base/data/datasources/remote/api_client.dart';
import 'package:flutter_base/data/datasources/remote/user_remote_data_source.dart';
import 'package:flutter_base/domain/entities/user_entity.dart';

import '../../../fixtures/user_fixtures.dart';
import 'user_remote_data_source_test.mocks.dart';

@GenerateMocks([ApiClient])
void main() {
  late UserRemoteDataSourceImpl dataSource;
  late MockApiClient mockApiClient;

  setUp(() {
    mockApiClient = MockApiClient();
    dataSource = UserRemoteDataSourceImpl(apiClient: mockApiClient);
  });

  group('UserRemoteDataSourceImpl', () {
    group('getCurrentUser', () {
      test('should return UserEntity when the response is successful',
          () async {
        // Arrange
        final responseData = UserFixtures.apiResponseSingleUser(
          UserFixtures.testUserJson,
        );
        final response = Response(
          requestOptions: RequestOptions(path: '/users/me'),
          data: responseData,
          statusCode: 200,
        );
        when(mockApiClient.get(any)).thenAnswer((_) async => response);

        // Act
        final result = await dataSource.getCurrentUser();

        // Assert
        expect(result, isA<UserEntity>());
        expect(result.id, UserFixtures.testUser.id);
        expect(result.name, UserFixtures.testUser.name);
        expect(result.email, UserFixtures.testUser.email);
        verify(mockApiClient.get('/users/me'));
      });

      test('should throw ServerException when response data is null', () async {
        // Arrange
        final response = Response(
          requestOptions: RequestOptions(path: '/users/me'),
          data: null,
          statusCode: 200,
        );
        when(mockApiClient.get(any)).thenAnswer((_) async => response);

        // Act & Assert
        expect(
          () => dataSource.getCurrentUser(),
          throwsA(
            isA<ServerException>().having(
              (e) => e.message,
              'message',
              'Response data is null',
            ),
          ),
        );
      });

      test('should throw ServerException when response is not a Map', () async {
        // Arrange
        final response = Response(
          requestOptions: RequestOptions(path: '/users/me'),
          data: 'invalid response',
          statusCode: 200,
        );
        when(mockApiClient.get(any)).thenAnswer((_) async => response);

        // Act & Assert
        expect(
          () => dataSource.getCurrentUser(),
          throwsA(
            isA<ServerException>().having(
              (e) => e.message,
              'message',
              contains('Invalid response format'),
            ),
          ),
        );
      });

      test('should throw ServerException when data field is missing', () async {
        // Arrange
        final response = Response(
          requestOptions: RequestOptions(path: '/users/me'),
          data: <String, dynamic>{},
          statusCode: 200,
        );
        when(mockApiClient.get(any)).thenAnswer((_) async => response);

        // Act & Assert
        expect(
          () => dataSource.getCurrentUser(),
          throwsA(
            isA<ServerException>().having(
              (e) => e.message,
              'message',
              contains('missing "data" field'),
            ),
          ),
        );
      });

      test('should throw ValidationException when required fields are missing',
          () async {
        // Arrange
        final responseData = UserFixtures.apiResponseSingleUser(
          UserFixtures.testUserJsonMissingId,
        );
        final response = Response(
          requestOptions: RequestOptions(path: '/users/me'),
          data: responseData,
          statusCode: 200,
        );
        when(mockApiClient.get(any)).thenAnswer((_) async => response);

        // Act & Assert
        expect(
          () => dataSource.getCurrentUser(),
          throwsA(isA<ValidationException>()),
        );
      });
    });

    group('getUserById', () {
      const testUserId = '1';

      test('should return UserEntity when the response is successful',
          () async {
        // Arrange
        final responseData = UserFixtures.apiResponseSingleUser(
          UserFixtures.testUserJson,
        );
        final response = Response(
          requestOptions: RequestOptions(path: '/users/$testUserId'),
          data: responseData,
          statusCode: 200,
        );
        when(mockApiClient.get(any)).thenAnswer((_) async => response);

        // Act
        final result = await dataSource.getUserById(testUserId);

        // Assert
        expect(result, isA<UserEntity>());
        expect(result.id, testUserId);
        verify(mockApiClient.get('/users/$testUserId'));
      });

      test('should call ApiClient with correct path', () async {
        // Arrange
        final responseData = UserFixtures.apiResponseSingleUser(
          UserFixtures.testUserJson,
        );
        final response = Response(
          requestOptions: RequestOptions(path: '/users/$testUserId'),
          data: responseData,
          statusCode: 200,
        );
        when(mockApiClient.get(any)).thenAnswer((_) async => response);

        // Act
        await dataSource.getUserById(testUserId);

        // Assert
        verify(mockApiClient.get('/users/$testUserId'));
        verifyNoMoreInteractions(mockApiClient);
      });
    });

    group('getUsers', () {
      test('should return list of UserEntity when the response is successful',
          () async {
        // Arrange
        final usersJson = [
          UserFixtures.testUserJson,
          UserFixtures.testUserWithoutAvatarJson,
        ];
        final responseData = UserFixtures.apiResponseUserList(usersJson);
        final response = Response(
          requestOptions: RequestOptions(path: '/users'),
          data: responseData,
          statusCode: 200,
        );
        when(mockApiClient.get(any, queryParameters: anyNamed('queryParameters')))
            .thenAnswer((_) async => response);

        // Act
        final result = await dataSource.getUsers(page: 1, limit: 20);

        // Assert
        expect(result, isA<List<UserEntity>>());
        expect(result.length, 2);
        verify(
          mockApiClient.get(
            '/users',
            queryParameters: {'page': 1, 'limit': 20},
          ),
        );
      });

      test('should return empty list when no users in response', () async {
        // Arrange
        final responseData = UserFixtures.apiResponseUserList([]);
        final response = Response(
          requestOptions: RequestOptions(path: '/users'),
          data: responseData,
          statusCode: 200,
        );
        when(mockApiClient.get(any, queryParameters: anyNamed('queryParameters')))
            .thenAnswer((_) async => response);

        // Act
        final result = await dataSource.getUsers();

        // Assert
        expect(result, isEmpty);
      });

      test('should throw ServerException when data field is not a List',
          () async {
        // Arrange
        final response = Response(
          requestOptions: RequestOptions(path: '/users'),
          data: {'data': 'not a list'},
          statusCode: 200,
        );
        when(mockApiClient.get(any, queryParameters: anyNamed('queryParameters')))
            .thenAnswer((_) async => response);

        // Act & Assert
        expect(
          () => dataSource.getUsers(),
          throwsA(
            isA<ServerException>().having(
              (e) => e.message,
              'message',
              contains('Invalid data format: expected List'),
            ),
          ),
        );
      });

      test('should use default pagination parameters', () async {
        // Arrange
        final responseData = UserFixtures.apiResponseUserList([]);
        final response = Response(
          requestOptions: RequestOptions(path: '/users'),
          data: responseData,
          statusCode: 200,
        );
        when(mockApiClient.get(any, queryParameters: anyNamed('queryParameters')))
            .thenAnswer((_) async => response);

        // Act
        await dataSource.getUsers();

        // Assert
        verify(
          mockApiClient.get(
            '/users',
            queryParameters: {'page': 1, 'limit': 20},
          ),
        );
      });
    });

    group('updateUser', () {
      const testUserId = '1';
      final updateData = {'name': 'Updated Name', 'email': 'updated@example.com'};

      test('should return updated UserEntity when the response is successful',
          () async {
        // Arrange
        final updatedUserJson = Map<String, dynamic>.from(UserFixtures.testUserJson);
        updatedUserJson['name'] = 'Updated Name';
        final responseData = UserFixtures.apiResponseSingleUser(updatedUserJson);
        final response = Response(
          requestOptions: RequestOptions(path: '/users/$testUserId'),
          data: responseData,
          statusCode: 200,
        );
        when(mockApiClient.put(any, data: anyNamed('data')))
            .thenAnswer((_) async => response);

        // Act
        final result = await dataSource.updateUser(testUserId, updateData);

        // Assert
        expect(result, isA<UserEntity>());
        verify(mockApiClient.put('/users/$testUserId', data: updateData));
      });

      test('should call ApiClient with correct path and data', () async {
        // Arrange
        final responseData = UserFixtures.apiResponseSingleUser(
          UserFixtures.testUserJson,
        );
        final response = Response(
          requestOptions: RequestOptions(path: '/users/$testUserId'),
          data: responseData,
          statusCode: 200,
        );
        when(mockApiClient.put(any, data: anyNamed('data')))
            .thenAnswer((_) async => response);

        // Act
        await dataSource.updateUser(testUserId, updateData);

        // Assert
        verify(mockApiClient.put('/users/$testUserId', data: updateData));
        verifyNoMoreInteractions(mockApiClient);
      });
    });

    group('deleteUser', () {
      const testUserId = '1';

      test('should complete successfully when the response is successful',
          () async {
        // Arrange
        final response = Response(
          requestOptions: RequestOptions(path: '/users/$testUserId'),
          statusCode: 204,
        );
        when(mockApiClient.delete(any)).thenAnswer((_) async => response);

        // Act & Assert
        expect(
          () => dataSource.deleteUser(testUserId),
          returnsNormally,
        );
      });

      test('should call ApiClient with correct path', () async {
        // Arrange
        final response = Response(
          requestOptions: RequestOptions(path: '/users/$testUserId'),
          statusCode: 204,
        );
        when(mockApiClient.delete(any)).thenAnswer((_) async => response);

        // Act
        await dataSource.deleteUser(testUserId);

        // Assert
        verify(mockApiClient.delete('/users/$testUserId'));
        verifyNoMoreInteractions(mockApiClient);
      });
    });

    group('searchUsers', () {
      const testQuery = 'john';

      test('should return list of UserEntity when the response is successful',
          () async {
        // Arrange
        final usersJson = [UserFixtures.testUserJson];
        final responseData = UserFixtures.apiResponseUserList(usersJson);
        final response = Response(
          requestOptions: RequestOptions(path: '/users/search'),
          data: responseData,
          statusCode: 200,
        );
        when(mockApiClient.get(any, queryParameters: anyNamed('queryParameters')))
            .thenAnswer((_) async => response);

        // Act
        final result = await dataSource.searchUsers(testQuery);

        // Assert
        expect(result, isA<List<UserEntity>>());
        expect(result.length, 1);
        verify(
          mockApiClient.get('/users/search', queryParameters: {'q': testQuery}),
        );
      });

      test('should return empty list when no matches found', () async {
        // Arrange
        final responseData = UserFixtures.apiResponseUserList([]);
        final response = Response(
          requestOptions: RequestOptions(path: '/users/search'),
          data: responseData,
          statusCode: 200,
        );
        when(mockApiClient.get(any, queryParameters: anyNamed('queryParameters')))
            .thenAnswer((_) async => response);

        // Act
        final result = await dataSource.searchUsers(testQuery);

        // Assert
        expect(result, isEmpty);
      });

      test('should encode special characters in query', () async {
        // Arrange
        const specialQuery = 'john@example.com';
        final responseData = UserFixtures.apiResponseUserList([]);
        final response = Response(
          requestOptions: RequestOptions(path: '/users/search'),
          data: responseData,
          statusCode: 200,
        );
        when(mockApiClient.get(any, queryParameters: anyNamed('queryParameters')))
            .thenAnswer((_) async => response);

        // Act
        await dataSource.searchUsers(specialQuery);

        // Assert
        verify(
          mockApiClient.get(
            '/users/search',
            queryParameters: {'q': specialQuery},
          ),
        );
      });
    });
  });
}

