import 'package:dartz/dartz.dart';
import 'package:dio/dio.dart';
import 'package:flutter_base/core/error/exceptions.dart';
import 'package:flutter_base/core/error/failures.dart';
import 'package:flutter_base/core/network/network_info.dart';
import 'package:flutter_base/domain/datasources/user_remote_data_source.dart';
import 'package:flutter_base/domain/entities/user_entity.dart';
import 'package:flutter_base/domain/repositories/user_repository.dart';

/// Implementation of UserRepository
///
/// This class implements the repository interface defined in the domain layer
/// It coordinates between data sources and domain layer
/// Converts DTOs to Entities using mappers
/// Handles error conversion and network connectivity
class UserRepositoryImpl implements UserRepository {
  final UserRemoteDataSource _remoteDataSource;
  final NetworkInfo _networkInfo;

  UserRepositoryImpl({
    required UserRemoteDataSource remoteDataSource,
    required NetworkInfo networkInfo,
  }) : _remoteDataSource = remoteDataSource,
       _networkInfo = networkInfo;

  @override
  Future<Either<Failure, UserEntity>> getCurrentUser() async {
    return await _handleRequest<UserEntity>(() async {
      final dto = await _remoteDataSource.getCurrentUser();
      return dto.toEntity();
    });
  }

  @override
  Future<Either<Failure, UserEntity>> getUserById(String userId) async {
    return await _handleRequest<UserEntity>(() async {
      final dto = await _remoteDataSource.getUserById(userId);
      return dto.toEntity();
    });
  }

  @override
  Future<Either<Failure, List<UserEntity>>> getUsers({
    int page = 1,
    int limit = 20,
  }) async {
    return await _handleRequest<List<UserEntity>>(() async {
      final dtos = await _remoteDataSource.getUsers(page: page, limit: limit);
      return dtos.map((dto) => dto.toEntity()).toList();
    });
  }

  @override
  Future<Either<Failure, UserEntity>> updateUser(UserEntity user) async {
    return await _handleRequest<UserEntity>(() async {
      final dto = user.toDto();
      final updatedDto = await _remoteDataSource.updateUser(
        user.id,
        dto.toJsonForUpdate(),
      );
      return updatedDto.toEntity();
    });
  }

  @override
  Future<Either<Failure, void>> deleteUser(String userId) async {
    return await _handleRequest<void>(() async {
      await _remoteDataSource.deleteUser(userId);
    });
  }

  @override
  Future<Either<Failure, List<UserEntity>>> searchUsers(String query) async {
    return await _handleRequest<List<UserEntity>>(() async {
      final dtos = await _remoteDataSource.searchUsers(query);
      return dtos.map((dto) => dto.toEntity()).toList();
    });
  }

  /// Generic method to handle API requests and error handling
  Future<Either<Failure, T>> _handleRequest<T>(
    Future<T> Function() request,
  ) async {
    // Check network connectivity
    if (!await _networkInfo.isConnected) {
      return Left(NetworkFailure(message: 'No internet connection'));
    }

    try {
      final result = await request();
      return Right(result);
    } on DioException catch (e) {
      return Left(_handleDioError(e));
    } on ServerException catch (e) {
      return Left(ServerFailure(message: e.message, statusCode: e.statusCode));
    } on NetworkException catch (e) {
      return Left(NetworkFailure(message: e.message));
    } on UnauthorizedException catch (e) {
      return Left(UnauthorizedFailure(message: e.message));
    } on NotFoundException catch (e) {
      return Left(NotFoundFailure(message: e.message));
    } on ValidationException catch (e) {
      return Left(ValidationFailure(message: e.message, errors: e.errors));
    } catch (e) {
      return Left(UnknownFailure(message: e.toString()));
    }
  }

  Failure _handleDioError(DioException error) {
    if (error.error is Exception) {
      final exception = error.error;

      if (exception is ServerException) {
        return ServerFailure(
          message: exception.message,
          statusCode: exception.statusCode,
        );
      } else if (exception is NetworkException) {
        return NetworkFailure(message: exception.message);
      } else if (exception is UnauthorizedException) {
        return UnauthorizedFailure(message: exception.message);
      } else if (exception is NotFoundException) {
        return NotFoundFailure(message: exception.message);
      } else if (exception is ValidationException) {
        return ValidationFailure(
          message: exception.message,
          errors: exception.errors,
        );
      }
    }

    return ServerFailure(
      message: error.message ?? 'An unexpected error occurred',
      statusCode: error.response?.statusCode,
    );
  }
}
