import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_base/core/error/exceptions.dart';
import 'package:flutter_base/data/models/user_dto.dart';
import 'package:flutter_base/domain/entities/user_entity.dart';

import '../../fixtures/user_fixtures.dart';

void main() {
  group('UserDto', () {
    group('fromJson', () {
      test('should return a valid UserDto from JSON', () {
        // Arrange
        final json = UserFixtures.testUserJson;

        // Act
        final result = UserDto.fromJson(json);

        // Assert
        expect(result, isA<UserDto>());
        expect(result.id, json['id']);
        expect(result.name, json['name']);
        expect(result.email, json['email']);
        expect(result.avatarUrl, json['avatar_url']);
        expect(result.createdAt, json['created_at']);
        expect(result.updatedAt, json['updated_at']);
      });

      test('should handle null optional fields', () {
        // Arrange
        final json = UserFixtures.testUserWithoutAvatarJson;

        // Act
        final result = UserDto.fromJson(json);

        // Assert
        expect(result.avatarUrl, isNull);
        expect(result.updatedAt, isNull);
      });

      test('should handle empty JSON', () {
        // Arrange
        final json = <String, dynamic>{};

        // Act
        final result = UserDto.fromJson(json);

        // Assert
        expect(result.id, isNull);
        expect(result.name, isNull);
        expect(result.email, isNull);
      });
    });

    group('toJson', () {
      test('should return a JSON map containing proper data', () {
        // Arrange
        final dto = UserDto.fromJson(UserFixtures.testUserJson);

        // Act
        final result = dto.toJson();

        // Assert
        expect(result, isA<Map<String, dynamic>>());
        expect(result['id'], dto.id);
        expect(result['name'], dto.name);
        expect(result['email'], dto.email);
        expect(result['avatar_url'], dto.avatarUrl);
        expect(result['created_at'], dto.createdAt);
        expect(result['updated_at'], dto.updatedAt);
      });

      test('should include null values', () {
        // Arrange
        const dto = UserDto(
          id: '1',
          name: 'Test',
          email: 'test@example.com',
        );

        // Act
        final result = dto.toJson();

        // Assert
        expect(result.containsKey('avatar_url'), true);
        expect(result.containsKey('created_at'), true);
        expect(result.containsKey('updated_at'), true);
        expect(result['avatar_url'], isNull);
        expect(result['created_at'], isNull);
        expect(result['updated_at'], isNull);
      });
    });

    group('toJsonForUpdate', () {
      test('should only include non-null fields', () {
        // Arrange
        const dto = UserDto(
          name: 'Updated Name',
          email: 'updated@example.com',
        );

        // Act
        final result = dto.toJsonForUpdate();

        // Assert
        expect(result.containsKey('name'), true);
        expect(result.containsKey('email'), true);
        expect(result.containsKey('id'), false);
        expect(result.containsKey('avatar_url'), false);
      });

      test('should return empty map when all fields are null', () {
        // Arrange
        const dto = UserDto();

        // Act
        final result = dto.toJsonForUpdate();

        // Assert
        expect(result, isEmpty);
      });

      test('should include avatarUrl if provided', () {
        // Arrange
        const dto = UserDto(avatarUrl: 'https://example.com/new-avatar.jpg');

        // Act
        final result = dto.toJsonForUpdate();

        // Assert
        expect(result['avatar_url'], 'https://example.com/new-avatar.jpg');
      });
    });

    group('toEntity', () {
      test('should return a valid UserEntity', () {
        // Arrange
        final dto = UserDto.fromJson(UserFixtures.testUserJson);

        // Act
        final result = dto.toEntity();

        // Assert
        expect(result, isA<UserEntity>());
        expect(result.id, dto.id);
        expect(result.name, dto.name);
        expect(result.email, dto.email);
        expect(result.avatarUrl, dto.avatarUrl);
        expect(
          result.createdAt,
          DateTime.parse(UserFixtures.testUserJson['created_at']! as String),
        );
      });

      test('should throw ValidationException when id is null', () {
        // Arrange
        final json = UserFixtures.testUserJsonMissingId;
        final dto = UserDto.fromJson(json);

        // Act & Assert
        expect(
          () => dto.toEntity(),
          throwsA(isA<ValidationException>()),
        );
      });

      test('should throw ValidationException when id is empty', () {
        // Arrange
        final dto = UserDto.fromJson({
          'id': '',
          'name': 'Test',
          'email': 'test@example.com',
          'created_at': DateTime.now().toIso8601String(),
        });

        // Act & Assert
        expect(
          () => dto.toEntity(),
          throwsA(
            isA<ValidationException>().having(
              (e) => e.message,
              'message',
              'User ID is required',
            ),
          ),
        );
      });

      test('should throw ValidationException when name is null', () {
        // Arrange
        final json = UserFixtures.testUserJsonMissingName;
        final dto = UserDto.fromJson(json);

        // Act & Assert
        expect(
          () => dto.toEntity(),
          throwsA(
            isA<ValidationException>().having(
              (e) => e.message,
              'message',
              'User name is required',
            ),
          ),
        );
      });

      test('should throw ValidationException when email is null', () {
        // Arrange
        final json = UserFixtures.testUserJsonMissingEmail;
        final dto = UserDto.fromJson(json);

        // Act & Assert
        expect(
          () => dto.toEntity(),
          throwsA(
            isA<ValidationException>().having(
              (e) => e.message,
              'message',
              'User email is required',
            ),
          ),
        );
      });

      test('should throw ValidationException when createdAt is null', () {
        // Arrange
        const dto = UserDto(
          id: '1',
          name: 'Test',
          email: 'test@example.com',
          createdAt: null,
        );

        // Act & Assert
        expect(
          () => dto.toEntity(),
          throwsA(
            isA<ValidationException>().having(
              (e) => e.message,
              'message',
              'User createdAt is required',
            ),
          ),
        );
      });

      test('should throw ValidationException for invalid date format', () {
        // Arrange
        final json = UserFixtures.testUserJsonInvalidDate;
        final dto = UserDto.fromJson(json);

        // Act & Assert
        expect(
          () => dto.toEntity(),
          throwsA(
            isA<ValidationException>().having(
              (e) => e.message,
              'message',
              contains('date format'),
            ),
          ),
        );
      });

      test('should handle null updatedAt', () {
        // Arrange
        final dto = UserDto.fromJson(UserFixtures.testUserWithoutAvatarJson);

        // Act
        final result = dto.toEntity();

        // Assert
        expect(result.updatedAt, isNull);
      });
    });

    group('UserEntityToDto extension', () {
      test('should convert UserEntity to UserDto', () {
        // Arrange
        final entity = UserFixtures.testUser;

        // Act
        final result = entity.toDto();

        // Assert
        expect(result, isA<UserDto>());
        expect(result.id, entity.id);
        expect(result.name, entity.name);
        expect(result.email, entity.email);
        expect(result.avatarUrl, entity.avatarUrl);
        expect(result.createdAt, entity.createdAt.toIso8601String());
        expect(result.updatedAt, entity.updatedAt?.toIso8601String());
      });

      test('should handle null updatedAt', () {
        // Arrange
        final entity = UserFixtures.testUserWithoutAvatar;

        // Act
        final result = entity.toDto();

        // Assert
        expect(result.updatedAt, isNull);
      });

      test('should convert dates to ISO8601 strings', () {
        // Arrange
        final entity = UserFixtures.testUser;

        // Act
        final result = entity.toDto();

        // Assert
        expect(result.createdAt, entity.createdAt.toIso8601String());
        if (entity.updatedAt != null) {
          expect(result.updatedAt, entity.updatedAt!.toIso8601String());
        }
      });
    });
  });
}

