import 'package:dartz/dartz.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mockito/annotations.dart';
import 'package:mockito/mockito.dart';
import 'package:flutter_base/core/error/failures.dart';
import 'package:flutter_base/domain/entities/user_entity.dart';
import 'package:flutter_base/domain/repositories/user_repository.dart';
import 'package:flutter_base/domain/usecases/update_user_usecase.dart';

import '../../fixtures/user_fixtures.dart';
import 'update_user_usecase_test.mocks.dart';

@GenerateMocks([UserRepository])
void main() {
  late UpdateUserUseCase useCase;
  late MockUserRepository mockUserRepository;

  setUp(() {
    mockUserRepository = MockUserRepository();
    useCase = UpdateUserUseCase(mockUserRepository);
  });

  group('UpdateUserUseCase', () {
    test('should update user in the repository', () async {
      // Arrange
      final testUser = UserFixtures.testUser;
      final updatedUser = UserEntity(
        id: testUser.id,
        name: 'Updated Name',
        email: testUser.email,
        avatarUrl: testUser.avatarUrl,
        createdAt: testUser.createdAt,
        updatedAt: DateTime.now(),
      );
      final params = UpdateUserParams(user: updatedUser);

      when(
        mockUserRepository.updateUser(updatedUser),
      ).thenAnswer((_) async => Right(updatedUser));

      // Act
      final result = await useCase(params);

      // Assert
      expect(result, Right(updatedUser));
      verify(mockUserRepository.updateUser(updatedUser));
      verifyNoMoreInteractions(mockUserRepository);
    });

    test('should return ServerFailure when repository fails', () async {
      // Arrange
      final testUser = UserFixtures.testUser;
      final params = UpdateUserParams(user: testUser);
      const failure = ServerFailure(message: 'Server error', statusCode: 500);

      when(
        mockUserRepository.updateUser(testUser),
      ).thenAnswer((_) async => const Left(failure));

      // Act
      final result = await useCase(params);

      // Assert
      expect(result, const Left(failure));
      verify(mockUserRepository.updateUser(testUser));
    });

    test('should return NetworkFailure when there is no internet', () async {
      // Arrange
      final testUser = UserFixtures.testUser;
      final params = UpdateUserParams(user: testUser);
      const failure = NetworkFailure(message: 'No internet connection');

      when(
        mockUserRepository.updateUser(testUser),
      ).thenAnswer((_) async => const Left(failure));

      // Act
      final result = await useCase(params);

      // Assert
      expect(result, const Left(failure));
      verify(mockUserRepository.updateUser(testUser));
    });

    test('should return UnauthorizedFailure when not authorized', () async {
      // Arrange
      final testUser = UserFixtures.testUser;
      final params = UpdateUserParams(user: testUser);
      const failure = UnauthorizedFailure(message: 'Not authorized');

      when(
        mockUserRepository.updateUser(testUser),
      ).thenAnswer((_) async => const Left(failure));

      // Act
      final result = await useCase(params);

      // Assert
      expect(result, const Left(failure));
      verify(mockUserRepository.updateUser(testUser));
    });

    test('should return ValidationFailure for invalid data', () async {
      // Arrange
      final testUser = UserFixtures.testUser;
      final params = UpdateUserParams(user: testUser);
      const failure = ValidationFailure(
        message: 'Invalid email format',
        errors: {'email': 'Invalid format'},
      );

      when(
        mockUserRepository.updateUser(testUser),
      ).thenAnswer((_) async => const Left(failure));

      // Act
      final result = await useCase(params);

      // Assert
      expect(result, const Left(failure));
      verify(mockUserRepository.updateUser(testUser));
    });

    group('UpdateUserParams', () {
      test('should support value equality', () {
        // Arrange
        final user = UserFixtures.testUser;
        final params1 = UpdateUserParams(user: user);
        final params2 = UpdateUserParams(user: user);
        final differentUser = UserFixtures.testUserWithoutAvatar;
        final params3 = UpdateUserParams(user: differentUser);

        // Assert
        expect(params1, equals(params2));
        expect(params1, isNot(equals(params3)));
      });

      test('should have correct props', () {
        // Arrange
        final user = UserFixtures.testUser;
        final params = UpdateUserParams(user: user);

        // Assert
        expect(params.props, [user]);
      });
    });
  });
}
