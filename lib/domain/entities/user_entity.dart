import 'package:equatable/equatable.dart';
import 'package:flutter_base/data/models/user_dto.dart';

/// Domain entity representing a User
///
/// Entities are business objects that have an identity
/// They should not depend on any external libraries or frameworks
class UserEntity extends Equatable {
  final String id;
  final String name;
  final String email;
  final String? avatarUrl;
  final DateTime createdAt;
  final DateTime? updatedAt;

  const UserEntity({
    required this.id,
    required this.name,
    required this.email,
    this.avatarUrl,
    required this.createdAt,
    this.updatedAt,
  });

  @override
  List<Object?> get props => [id, name, email, avatarUrl, createdAt, updatedAt];

  @override
  bool get stringify => true;
}

/// Extension to convert UserEntity to UserDto
extension UserEntityX on UserEntity {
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
