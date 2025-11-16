import 'package:dartz/dartz.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mockito/annotations.dart';
import 'package:mockito/mockito.dart';
import 'package:flutter_base/core/error/failures.dart';
import 'package:flutter_base/domain/repositories/user_repository.dart';
import 'package:flutter_base/domain/usecases/search_users_usecase.dart';

import '../../fixtures/user_fixtures.dart';
import 'search_users_usecase_test.mocks.dart';

@GenerateMocks([UserRepository])
void main() {
  late SearchUsersUseCase useCase;
  late MockUserRepository mockUserRepository;

  setUp(() {
    mockUserRepository = MockUserRepository();
    useCase = SearchUsersUseCase(mockUserRepository);
  });

  group('SearchUsersUseCase', () {
    const testQuery = 'john';
    const params = SearchUsersParams(query: testQuery);

    test('should search users from the repository with correct query',
        () async {
      // Arrange
      final testUsers = [UserFixtures.testUser];
      when(mockUserRepository.searchUsers(testQuery))
          .thenAnswer((_) async => Right(testUsers));

      // Act
      final result = await useCase(params);

      // Assert
      expect(result, Right(testUsers));
      verify(mockUserRepository.searchUsers(testQuery));
      verifyNoMoreInteractions(mockUserRepository);
    });

    test('should return ValidationFailure when query is empty', () async {
      // Arrange
      const emptyParams = SearchUsersParams(query: '');

      // Act
      final result = await useCase(emptyParams);

      // Assert
      expect(result.isLeft(), true);
      result.fold(
        (failure) {
          expect(failure, isA<ValidationFailure>());
          expect(failure.message, 'Search query cannot be empty');
        },
        (_) => fail('Should return failure'),
      );
      verifyNever(mockUserRepository.searchUsers(any));
    });

    test('should return empty list when no matching users found', () async {
      // Arrange
      when(mockUserRepository.searchUsers(testQuery))
          .thenAnswer((_) async => const Right([]));

      // Act
      final result = await useCase(params);

      // Assert
      expect(result.isRight(), true);
      result.fold(
        (_) => fail('Should return success'),
        (users) => expect(users, isEmpty),
      );
      verify(mockUserRepository.searchUsers(testQuery));
    });

    test('should return ServerFailure when repository fails', () async {
      // Arrange
      const failure = ServerFailure(message: 'Server error', statusCode: 500);
      when(mockUserRepository.searchUsers(testQuery))
          .thenAnswer((_) async => const Left(failure));

      // Act
      final result = await useCase(params);

      // Assert
      expect(result, const Left(failure));
      verify(mockUserRepository.searchUsers(testQuery));
    });

    test('should return NetworkFailure when there is no internet', () async {
      // Arrange
      const failure = NetworkFailure(message: 'No internet connection');
      when(mockUserRepository.searchUsers(testQuery))
          .thenAnswer((_) async => const Left(failure));

      // Act
      final result = await useCase(params);

      // Assert
      expect(result, const Left(failure));
      verify(mockUserRepository.searchUsers(testQuery));
    });

    test('should handle special characters in search query', () async {
      // Arrange
      const specialQuery = 'john@example.com';
      const specialParams = SearchUsersParams(query: specialQuery);
      final testUsers = [UserFixtures.testUser];
      when(mockUserRepository.searchUsers(specialQuery))
          .thenAnswer((_) async => Right(testUsers));

      // Act
      final result = await useCase(specialParams);

      // Assert
      expect(result, Right(testUsers));
      verify(mockUserRepository.searchUsers(specialQuery));
    });

    group('SearchUsersParams', () {
      test('should support value equality', () {
        // Arrange
        const params1 = SearchUsersParams(query: 'john');
        const params2 = SearchUsersParams(query: 'john');
        const params3 = SearchUsersParams(query: 'jane');

        // Assert
        expect(params1, equals(params2));
        expect(params1, isNot(equals(params3)));
      });

      test('should have correct props', () {
        // Arrange
        const params = SearchUsersParams(query: 'test');

        // Assert
        expect(params.props, ['test']);
      });
    });
  });
}

