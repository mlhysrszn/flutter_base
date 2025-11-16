import 'package:flutter_base/core/error/exceptions.dart';
import 'package:flutter_base/domain/entities/user_entity.dart';

/// Data Transfer Object for User
///
/// DTOs are used for API communication and everything should be nullable
/// They handle JSON serialization/deserialization
/// DTOs should NOT be used outside the data layer
class UserDto {
  final String? id;
  final String? name;
  final String? email;
  final String? avatarUrl;
  final String? createdAt;
  final String? updatedAt;

  const UserDto({
    this.id,
    this.name,
    this.email,
    this.avatarUrl,
    this.createdAt,
    this.updatedAt,
  });

  /// Create a UserDto from JSON
  factory UserDto.fromJson(Map<String, dynamic> json) {
    return UserDto(
      id: json['id'] as String?,
      name: json['name'] as String?,
      email: json['email'] as String?,
      avatarUrl: json['avatar_url'] as String?,
      createdAt: json['created_at'] as String?,
      updatedAt: json['updated_at'] as String?,
    );
  }

  /// Convert UserDto to JSON
  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'email': email,
      'avatar_url': avatarUrl,
      'created_at': createdAt,
      'updated_at': updatedAt,
    };
  }

  /// Convert DTO to JSON for API requests (only include non-null fields)
  Map<String, dynamic> toJsonForUpdate() {
    final Map<String, dynamic> json = {};
    if (name != null) json['name'] = name;
    if (email != null) json['email'] = email;
    if (avatarUrl != null) json['avatar_url'] = avatarUrl;
    return json;
  }

  /// Convert DTO to Entity
  ///
  /// Validates required fields and throws [ValidationException] if invalid
  UserEntity toEntity() {
    // Validate required fields
    if (id == null || id!.isEmpty) {
      throw ValidationException(message: 'User ID is required');
    }
    if (name == null || name!.isEmpty) {
      throw ValidationException(message: 'User name is required');
    }
    if (email == null || email!.isEmpty) {
      throw ValidationException(message: 'User email is required');
    }
    if (createdAt == null) {
      throw ValidationException(message: 'User createdAt is required');
    }

    // Parse dates
    DateTime parsedCreatedAt;
    try {
      parsedCreatedAt = DateTime.parse(createdAt!);
    } catch (e) {
      throw ValidationException(message: 'Invalid createdAt date format');
    }

    DateTime? parsedUpdatedAt;
    if (updatedAt != null) {
      try {
        parsedUpdatedAt = DateTime.parse(updatedAt!);
      } catch (e) {
        throw ValidationException(message: 'Invalid updatedAt date format');
      }
    }

    return UserEntity(
      id: id!,
      name: name!,
      email: email!,
      avatarUrl: avatarUrl,
      createdAt: parsedCreatedAt,
      updatedAt: parsedUpdatedAt,
    );
  }
}

/// Extension to convert UserEntity to UserDto
///
/// This belongs in the data layer since it's converting domain model to data model
extension UserEntityToDto on UserEntity {
  UserDto toDto() {
    return UserDto(
      id: id,
      name: name,
      email: email,
      avatarUrl: avatarUrl,
      createdAt: createdAt.toIso8601String(),
      updatedAt: updatedAt?.toIso8601String(),
    );
  }
}
