import 'package:flutter_base/domain/entities/user_entity.dart';

/// Test fixtures for User-related tests
class UserFixtures {
  static final DateTime testCreatedAt = DateTime(2024, 1, 1, 12, 0, 0);
  static final DateTime testUpdatedAt = DateTime(2024, 1, 2, 12, 0, 0);

  static UserEntity get testUser => UserEntity(
    id: '1',
    name: 'John Doe',
    email: 'john.doe@example.com',
    avatarUrl: 'https://example.com/avatar.jpg',
    createdAt: testCreatedAt,
    updatedAt: testUpdatedAt,
  );

  static UserEntity get testUserWithoutAvatar => UserEntity(
    id: '2',
    name: 'Jane Smith',
    email: 'jane.smith@example.com',
    avatarUrl: null,
    createdAt: testCreatedAt,
  );

  static UserEntity get testUser3 => UserEntity(
    id: '3',
    name: 'Bob Johnson',
    email: 'bob@example.com',
    createdAt: testCreatedAt,
  );

  static List<UserEntity> get testUserList => [
    testUser,
    testUserWithoutAvatar,
    testUser3,
  ];

  /// JSON representation of testUser
  static final Map<String, dynamic> testUserJson = {
    'id': '1',
    'name': 'John Doe',
    'email': 'john.doe@example.com',
    'avatar_url': 'https://example.com/avatar.jpg',
    'created_at': testCreatedAt.toIso8601String(),
    'updated_at': testUpdatedAt.toIso8601String(),
  };

  /// JSON representation of testUserWithoutAvatar
  static final Map<String, dynamic> testUserWithoutAvatarJson = {
    'id': '2',
    'name': 'Jane Smith',
    'email': 'jane.smith@example.com',
    'avatar_url': null,
    'created_at': testCreatedAt.toIso8601String(),
    'updated_at': null,
  };

  /// API response wrapper for single user
  static Map<String, dynamic> apiResponseSingleUser(Map<String, dynamic> user) {
    return {'data': user};
  }

  /// API response wrapper for list of users
  static Map<String, dynamic> apiResponseUserList(
    List<Map<String, dynamic>> users,
  ) {
    return {'data': users};
  }

  /// Invalid JSON representations for testing validation
  static final Map<String, dynamic> testUserJsonMissingId = {
    'name': 'John Doe',
    'email': 'john.doe@example.com',
    'created_at': testCreatedAt.toIso8601String(),
  };

  static final Map<String, dynamic> testUserJsonMissingName = {
    'id': '1',
    'email': 'john.doe@example.com',
    'created_at': testCreatedAt.toIso8601String(),
  };

  static final Map<String, dynamic> testUserJsonMissingEmail = {
    'id': '1',
    'name': 'John Doe',
    'created_at': testCreatedAt.toIso8601String(),
  };

  static final Map<String, dynamic> testUserJsonInvalidDate = {
    'id': '1',
    'name': 'John Doe',
    'email': 'john.doe@example.com',
    'created_at': 'invalid-date',
  };
}
