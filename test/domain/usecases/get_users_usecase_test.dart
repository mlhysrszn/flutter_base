import 'package:dartz/dartz.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mockito/annotations.dart';
import 'package:mockito/mockito.dart';
import 'package:flutter_base/core/error/failures.dart';
import 'package:flutter_base/domain/repositories/user_repository.dart';
import 'package:flutter_base/domain/usecases/get_users_usecase.dart';

import '../../fixtures/user_fixtures.dart';
import 'get_users_usecase_test.mocks.dart';

@GenerateMocks([UserRepository])
void main() {
  late GetUsersUseCase useCase;
  late MockUserRepository mockUserRepository;

  setUp(() {
    mockUserRepository = MockUserRepository();
    useCase = GetUsersUseCase(mockUserRepository);
  });

  group('GetUsersUseCase', () {
    const testPage = 1;
    const testLimit = 20;
    const params = GetUsersParams(page: testPage, limit: testLimit);

    test('should get users from the repository with correct parameters',
        () async {
      // Arrange
      final testUsers = UserFixtures.testUserList;
      when(mockUserRepository.getUsers(page: testPage, limit: testLimit))
          .thenAnswer((_) async => Right(testUsers));

      // Act
      final result = await useCase(params);

      // Assert
      expect(result, Right(testUsers));
      verify(mockUserRepository.getUsers(page: testPage, limit: testLimit));
      verifyNoMoreInteractions(mockUserRepository);
    });

    test('should use default parameters when not provided', () async {
      // Arrange
      const defaultParams = GetUsersParams();
      final testUsers = UserFixtures.testUserList;
      when(mockUserRepository.getUsers(page: 1, limit: 20))
          .thenAnswer((_) async => Right(testUsers));

      // Act
      final result = await useCase(defaultParams);

      // Assert
      expect(result, Right(testUsers));
      verify(mockUserRepository.getUsers(page: 1, limit: 20));
    });

    test('should return empty list when no users found', () async {
      // Arrange
      when(mockUserRepository.getUsers(page: testPage, limit: testLimit))
          .thenAnswer((_) async => const Right([]));

      // Act
      final result = await useCase(params);

      // Assert
      expect(result.isRight(), true);
      result.fold(
        (_) => fail('Should return success'),
        (users) => expect(users, isEmpty),
      );
      verify(mockUserRepository.getUsers(page: testPage, limit: testLimit));
    });

    test('should return ServerFailure when repository fails', () async {
      // Arrange
      const failure = ServerFailure(message: 'Server error', statusCode: 500);
      when(mockUserRepository.getUsers(page: testPage, limit: testLimit))
          .thenAnswer((_) async => const Left(failure));

      // Act
      final result = await useCase(params);

      // Assert
      expect(result, const Left(failure));
      verify(mockUserRepository.getUsers(page: testPage, limit: testLimit));
    });

    test('should return NetworkFailure when there is no internet', () async {
      // Arrange
      const failure = NetworkFailure(message: 'No internet connection');
      when(mockUserRepository.getUsers(page: testPage, limit: testLimit))
          .thenAnswer((_) async => const Left(failure));

      // Act
      final result = await useCase(params);

      // Assert
      expect(result, const Left(failure));
      verify(mockUserRepository.getUsers(page: testPage, limit: testLimit));
    });

    group('GetUsersParams', () {
      test('should support value equality', () {
        // Arrange
        const params1 = GetUsersParams(page: 1, limit: 20);
        const params2 = GetUsersParams(page: 1, limit: 20);
        const params3 = GetUsersParams(page: 2, limit: 20);

        // Assert
        expect(params1, equals(params2));
        expect(params1, isNot(equals(params3)));
      });

      test('should have correct props', () {
        // Arrange
        const params = GetUsersParams(page: 2, limit: 30);

        // Assert
        expect(params.props, [2, 30]);
      });
    });
  });
}

