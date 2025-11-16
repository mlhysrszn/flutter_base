import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_base/domain/entities/user_entity.dart';

import '../../fixtures/user_fixtures.dart';

void main() {
  group('UserEntity', () {
    test('should be a subclass of Equatable', () {
      // Assert
      expect(UserFixtures.testUser, isA<UserEntity>());
    });

    test('should support value equality', () {
      // Arrange
      final user1 = UserEntity(
        id: '1',
        name: 'John Doe',
        email: 'john@example.com',
        createdAt: DateTime(2024, 1, 1),
      );

      final user2 = UserEntity(
        id: '1',
        name: 'John Doe',
        email: 'john@example.com',
        createdAt: DateTime(2024, 1, 1),
      );

      final user3 = UserEntity(
        id: '2',
        name: 'Jane Doe',
        email: 'jane@example.com',
        createdAt: DateTime(2024, 1, 1),
      );

      // Assert
      expect(user1, equals(user2));
      expect(user1, isNot(equals(user3)));
    });

    test('should have correct props for equality', () {
      // Arrange
      final user = UserFixtures.testUser;

      // Assert
      expect(user.props, [
        user.id,
        user.name,
        user.email,
        user.avatarUrl,
        user.createdAt,
        user.updatedAt,
      ]);
    });

    test('should stringify to human readable format', () {
      // Arrange
      final user = UserFixtures.testUser;

      // Assert
      expect(user.stringify, true);
      expect(user.toString(), contains('UserEntity'));
    });

    test('should handle null optional fields', () {
      // Arrange
      final user = UserEntity(
        id: '1',
        name: 'Test User',
        email: 'test@example.com',
        avatarUrl: null,
        createdAt: DateTime.now(),
        updatedAt: null,
      );

      // Assert
      expect(user.avatarUrl, isNull);
      expect(user.updatedAt, isNull);
    });
  });
}
