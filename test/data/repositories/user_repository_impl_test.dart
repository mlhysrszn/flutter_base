import 'package:dartz/dartz.dart';
import 'package:dio/dio.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mockito/annotations.dart';
import 'package:mockito/mockito.dart';
import 'package:flutter_base/core/error/exceptions.dart';
import 'package:flutter_base/core/error/failures.dart';
import 'package:flutter_base/core/network/network_info.dart';
import 'package:flutter_base/data/repositories/user_repository_impl.dart';
import 'package:flutter_base/domain/datasources/user_remote_data_source.dart';

import '../../fixtures/user_fixtures.dart';
import 'user_repository_impl_test.mocks.dart';

@GenerateMocks([UserRemoteDataSource, NetworkInfo])
void main() {
  late UserRepositoryImpl repository;
  late MockUserRemoteDataSource mockRemoteDataSource;
  late MockNetworkInfo mockNetworkInfo;

  setUp(() {
    mockRemoteDataSource = MockUserRemoteDataSource();
    mockNetworkInfo = MockNetworkInfo();
    repository = UserRepositoryImpl(
      remoteDataSource: mockRemoteDataSource,
      networkInfo: mockNetworkInfo,
    );
  });

  void runTestsOnline(Function body) {
    group('device is online', () {
      setUp(() {
        when(mockNetworkInfo.isConnected).thenAnswer((_) async => true);
      });

      body();
    });
  }

  void runTestsOffline(Function body) {
    group('device is offline', () {
      setUp(() {
        when(mockNetworkInfo.isConnected).thenAnswer((_) async => false);
      });

      body();
    });
  }

  group('UserRepositoryImpl', () {
    group('getCurrentUser', () {
      final testUser = UserFixtures.testUser;

      runTestsOnline(() {
        test('should check if device is online', () async {
          // Arrange
          when(
            mockRemoteDataSource.getCurrentUser(),
          ).thenAnswer((_) async => testUser);

          // Act
          await repository.getCurrentUser();

          // Assert
          verify(mockNetworkInfo.isConnected);
        });

        test(
          'should return user when call to remote data source is successful',
          () async {
            // Arrange
            when(
              mockRemoteDataSource.getCurrentUser(),
            ).thenAnswer((_) async => testUser);

            // Act
            final result = await repository.getCurrentUser();

            // Assert
            verify(mockRemoteDataSource.getCurrentUser());
            expect(result, Right(testUser));
          },
        );

        test(
          'should return ServerFailure when remote data source throws ServerException',
          () async {
            // Arrange
            when(mockRemoteDataSource.getCurrentUser()).thenThrow(
              ServerException(message: 'Server error', statusCode: 500),
            );

            // Act
            final result = await repository.getCurrentUser();

            // Assert
            verify(mockRemoteDataSource.getCurrentUser());
            expect(result.isLeft(), true);
            result.fold((failure) {
              expect(failure, isA<ServerFailure>());
              expect(failure.message, 'Server error');
              if (failure is ServerFailure) {
                expect(failure.statusCode, 500);
              }
            }, (_) => fail('Should return failure'));
          },
        );

        test(
          'should return NetworkFailure when remote data source throws NetworkException',
          () async {
            // Arrange
            when(
              mockRemoteDataSource.getCurrentUser(),
            ).thenThrow(NetworkException(message: 'Network error'));

            // Act
            final result = await repository.getCurrentUser();

            // Assert
            expect(
              result,
              const Left(NetworkFailure(message: 'Network error')),
            );
          },
        );

        test(
          'should return UnauthorizedFailure when remote data source throws UnauthorizedException',
          () async {
            // Arrange
            when(
              mockRemoteDataSource.getCurrentUser(),
            ).thenThrow(UnauthorizedException(message: 'Unauthorized'));

            // Act
            final result = await repository.getCurrentUser();

            // Assert
            expect(
              result,
              const Left(UnauthorizedFailure(message: 'Unauthorized')),
            );
          },
        );

        test(
          'should return NotFoundFailure when remote data source throws NotFoundException',
          () async {
            // Arrange
            when(
              mockRemoteDataSource.getCurrentUser(),
            ).thenThrow(NotFoundException(message: 'User not found'));

            // Act
            final result = await repository.getCurrentUser();

            // Assert
            expect(
              result,
              const Left(NotFoundFailure(message: 'User not found')),
            );
          },
        );

        test(
          'should return ValidationFailure when remote data source throws ValidationException',
          () async {
            // Arrange
            final errors = {'email': 'Invalid email'};
            when(mockRemoteDataSource.getCurrentUser()).thenThrow(
              ValidationException(message: 'Validation failed', errors: errors),
            );

            // Act
            final result = await repository.getCurrentUser();

            // Assert
            expect(result.isLeft(), true);
            result.fold((failure) {
              expect(failure, isA<ValidationFailure>());
              expect(failure.message, 'Validation failed');
              if (failure is ValidationFailure) {
                expect(failure.errors, errors);
              }
            }, (_) => fail('Should return failure'));
          },
        );

        test(
          'should return UnknownFailure for unexpected exceptions',
          () async {
            // Arrange
            when(
              mockRemoteDataSource.getCurrentUser(),
            ).thenThrow(Exception('Unexpected error'));

            // Act
            final result = await repository.getCurrentUser();

            // Assert
            expect(result.isLeft(), true);
            result.fold(
              (failure) => expect(failure, isA<UnknownFailure>()),
              (_) => fail('Should return failure'),
            );
          },
        );

        test('should handle DioException with ServerException', () async {
          // Arrange
          final dioException = DioException(
            requestOptions: RequestOptions(path: '/test'),
            error: ServerException(message: 'Server error', statusCode: 500),
          );
          when(mockRemoteDataSource.getCurrentUser()).thenThrow(dioException);

          // Act
          final result = await repository.getCurrentUser();

          // Assert
          expect(result.isLeft(), true);
          result.fold((failure) {
            expect(failure, isA<ServerFailure>());
            if (failure is ServerFailure) {
              expect(failure.message, 'Server error');
              expect(failure.statusCode, 500);
            }
          }, (_) => fail('Should return failure'));
        });
      });

      runTestsOffline(() {
        test('should return NetworkFailure when device is offline', () async {
          // Act
          final result = await repository.getCurrentUser();

          // Assert
          verifyNever(mockRemoteDataSource.getCurrentUser());
          expect(
            result,
            const Left(NetworkFailure(message: 'No internet connection')),
          );
        });
      });
    });

    group('getUserById', () {
      const testUserId = '1';
      final testUser = UserFixtures.testUser;

      runTestsOnline(() {
        test('should return user when call is successful', () async {
          // Arrange
          when(
            mockRemoteDataSource.getUserById(testUserId),
          ).thenAnswer((_) async => testUser);

          // Act
          final result = await repository.getUserById(testUserId);

          // Assert
          verify(mockRemoteDataSource.getUserById(testUserId));
          expect(result, Right(testUser));
        });

        test(
          'should return NotFoundFailure when user does not exist',
          () async {
            // Arrange
            when(
              mockRemoteDataSource.getUserById(testUserId),
            ).thenThrow(NotFoundException(message: 'User not found'));

            // Act
            final result = await repository.getUserById(testUserId);

            // Assert
            expect(
              result,
              const Left(NotFoundFailure(message: 'User not found')),
            );
          },
        );
      });

      runTestsOffline(() {
        test('should return NetworkFailure when device is offline', () async {
          // Act
          final result = await repository.getUserById(testUserId);

          // Assert
          expect(
            result,
            const Left(NetworkFailure(message: 'No internet connection')),
          );
        });
      });
    });

    group('getUsers', () {
      final testUsers = UserFixtures.testUserList;

      runTestsOnline(() {
        test('should return users list when call is successful', () async {
          // Arrange
          when(
            mockRemoteDataSource.getUsers(page: 1, limit: 20),
          ).thenAnswer((_) async => testUsers);

          // Act
          final result = await repository.getUsers(page: 1, limit: 20);

          // Assert
          verify(mockRemoteDataSource.getUsers(page: 1, limit: 20));
          expect(result, Right(testUsers));
        });

        test('should return empty list when no users found', () async {
          // Arrange
          when(
            mockRemoteDataSource.getUsers(page: 1, limit: 20),
          ).thenAnswer((_) async => []);

          // Act
          final result = await repository.getUsers(page: 1, limit: 20);

          // Assert
          expect(result.isRight(), true);
          result.fold(
            (_) => fail('Should return success'),
            (users) => expect(users, isEmpty),
          );
        });
      });

      runTestsOffline(() {
        test('should return NetworkFailure when device is offline', () async {
          // Act
          final result = await repository.getUsers();

          // Assert
          expect(
            result,
            const Left(NetworkFailure(message: 'No internet connection')),
          );
        });
      });
    });

    group('updateUser', () {
      final testUser = UserFixtures.testUser;

      runTestsOnline(() {
        test('should update user and return updated user', () async {
          // Arrange
          when(
            mockRemoteDataSource.updateUser(any, any),
          ).thenAnswer((_) async => testUser);

          // Act
          final result = await repository.updateUser(testUser);

          // Assert
          verify(mockRemoteDataSource.updateUser(testUser.id, any));
          expect(result, Right(testUser));
        });

        test('should return ValidationFailure for invalid data', () async {
          // Arrange
          when(mockRemoteDataSource.updateUser(any, any)).thenThrow(
            ValidationException(
              message: 'Invalid data',
              errors: {'email': 'Invalid format'},
            ),
          );

          // Act
          final result = await repository.updateUser(testUser);

          // Assert
          expect(result.isLeft(), true);
          result.fold(
            (failure) => expect(failure, isA<ValidationFailure>()),
            (_) => fail('Should return failure'),
          );
        });
      });

      runTestsOffline(() {
        test('should return NetworkFailure when device is offline', () async {
          // Act
          final result = await repository.updateUser(testUser);

          // Assert
          expect(
            result,
            const Left(NetworkFailure(message: 'No internet connection')),
          );
        });
      });
    });

    group('deleteUser', () {
      const testUserId = '1';

      runTestsOnline(() {
        test('should delete user successfully', () async {
          // Arrange
          when(
            mockRemoteDataSource.deleteUser(testUserId),
          ).thenAnswer((_) async => {});

          // Act
          final result = await repository.deleteUser(testUserId);

          // Assert
          verify(mockRemoteDataSource.deleteUser(testUserId));
          expect(result, const Right(null));
        });

        test('should return UnauthorizedFailure when not authorized', () async {
          // Arrange
          when(
            mockRemoteDataSource.deleteUser(testUserId),
          ).thenThrow(UnauthorizedException(message: 'Not authorized'));

          // Act
          final result = await repository.deleteUser(testUserId);

          // Assert
          expect(
            result,
            const Left(UnauthorizedFailure(message: 'Not authorized')),
          );
        });
      });

      runTestsOffline(() {
        test('should return NetworkFailure when device is offline', () async {
          // Act
          final result = await repository.deleteUser(testUserId);

          // Assert
          expect(
            result,
            const Left(NetworkFailure(message: 'No internet connection')),
          );
        });
      });
    });

    group('searchUsers', () {
      const testQuery = 'john';
      final testUsers = [UserFixtures.testUser];

      runTestsOnline(() {
        test('should return users list when search is successful', () async {
          // Arrange
          when(
            mockRemoteDataSource.searchUsers(testQuery),
          ).thenAnswer((_) async => testUsers);

          // Act
          final result = await repository.searchUsers(testQuery);

          // Assert
          verify(mockRemoteDataSource.searchUsers(testQuery));
          expect(result, Right(testUsers));
        });

        test('should return empty list when no matches found', () async {
          // Arrange
          when(
            mockRemoteDataSource.searchUsers(testQuery),
          ).thenAnswer((_) async => []);

          // Act
          final result = await repository.searchUsers(testQuery);

          // Assert
          expect(result.isRight(), true);
          result.fold(
            (_) => fail('Should return success'),
            (users) => expect(users, isEmpty),
          );
        });
      });

      runTestsOffline(() {
        test('should return NetworkFailure when device is offline', () async {
          // Act
          final result = await repository.searchUsers(testQuery);

          // Assert
          expect(
            result,
            const Left(NetworkFailure(message: 'No internet connection')),
          );
        });
      });
    });
  });
}
