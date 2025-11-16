import 'package:dartz/dartz.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mockito/annotations.dart';
import 'package:mockito/mockito.dart';
import 'package:flutter_base/core/error/failures.dart';
import 'package:flutter_base/domain/repositories/user_repository.dart';
import 'package:flutter_base/domain/usecases/base_usecase.dart';
import 'package:flutter_base/domain/usecases/get_current_user_usecase.dart';

import '../../fixtures/user_fixtures.dart';
import 'get_current_user_usecase_test.mocks.dart';

@GenerateMocks([UserRepository])
void main() {
  late GetCurrentUserUseCase useCase;
  late MockUserRepository mockUserRepository;

  setUp(() {
    mockUserRepository = MockUserRepository();
    useCase = GetCurrentUserUseCase(mockUserRepository);
  });

  group('GetCurrentUserUseCase', () {
    test('should get current user from the repository', () async {
      // Arrange
      final testUser = UserFixtures.testUser;
      when(
        mockUserRepository.getCurrentUser(),
      ).thenAnswer((_) async => Right(testUser));

      // Act
      final result = await useCase(const NoParams());

      // Assert
      expect(result, Right(testUser));
      verify(mockUserRepository.getCurrentUser());
      verifyNoMoreInteractions(mockUserRepository);
    });

    test('should return ServerFailure when repository fails', () async {
      // Arrange
      const failure = ServerFailure(message: 'Server error', statusCode: 500);
      when(
        mockUserRepository.getCurrentUser(),
      ).thenAnswer((_) async => const Left(failure));

      // Act
      final result = await useCase(const NoParams());

      // Assert
      expect(result, const Left(failure));
      verify(mockUserRepository.getCurrentUser());
      verifyNoMoreInteractions(mockUserRepository);
    });

    test('should return NetworkFailure when there is no internet', () async {
      // Arrange
      const failure = NetworkFailure(message: 'No internet connection');
      when(
        mockUserRepository.getCurrentUser(),
      ).thenAnswer((_) async => const Left(failure));

      // Act
      final result = await useCase(const NoParams());

      // Assert
      expect(result, const Left(failure));
      verify(mockUserRepository.getCurrentUser());
    });

    test('should return UnauthorizedFailure when not authenticated', () async {
      // Arrange
      const failure = UnauthorizedFailure(message: 'Not authenticated');
      when(
        mockUserRepository.getCurrentUser(),
      ).thenAnswer((_) async => const Left(failure));

      // Act
      final result = await useCase(const NoParams());

      // Assert
      expect(result, const Left(failure));
      verify(mockUserRepository.getCurrentUser());
    });
  });
}
