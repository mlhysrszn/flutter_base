import 'package:dio/dio.dart';
import 'package:flutter_base/core/error/exceptions.dart';
import 'package:flutter_base/core/utils/i_logger.dart';

class ErrorInterceptor extends Interceptor {
  final ILogger _logger;

  ErrorInterceptor({required ILogger logger}) : _logger = logger;

  @override
  void onError(DioException err, ErrorInterceptorHandler handler) {
    final message = _getErrorMessage(err);
    final statusCode = err.response?.statusCode;

    _logger.error('API Error: $message (Status: $statusCode)');

    // Convert DioException to custom exceptions
    switch (err.type) {
      case DioExceptionType.connectionTimeout:
      case DioExceptionType.sendTimeout:
      case DioExceptionType.receiveTimeout:
        handler.reject(
          DioException(
            requestOptions: err.requestOptions,
            error: NetworkException(
              message:
                  'Connection timeout. Please check your internet connection.',
            ),
            type: err.type,
          ),
        );
        break;

      case DioExceptionType.badResponse:
        final exception = _handleResponseError(statusCode, err.response);
        handler.reject(
          DioException(
            requestOptions: err.requestOptions,
            error: exception,
            response: err.response,
            type: err.type,
          ),
        );
        break;

      case DioExceptionType.cancel:
        handler.reject(
          DioException(
            requestOptions: err.requestOptions,
            error: NetworkException(message: 'Request cancelled'),
            type: err.type,
          ),
        );
        break;

      case DioExceptionType.unknown:
        handler.reject(
          DioException(
            requestOptions: err.requestOptions,
            error: NetworkException(
              message: 'Network error. Please check your internet connection.',
            ),
            type: err.type,
          ),
        );
        break;

      default:
        handler.reject(err);
    }
  }

  Exception _handleResponseError(int? statusCode, Response? response) {
    final message = _getErrorMessageFromResponse(response);

    switch (statusCode) {
      case 400:
        return ValidationException(
          message: message ?? 'Invalid request',
          errors: response?.data is Map
              ? response?.data as Map<String, dynamic>?
              : null,
        );

      case 401:
        return UnauthorizedException(message: message ?? 'Unauthorized access');

      case 403:
        return ServerException(
          message: message ?? 'Forbidden access',
          statusCode: statusCode,
        );

      case 404:
        return NotFoundException(message: message ?? 'Resource not found');

      case 422:
        return ValidationException(
          message: message ?? 'Validation failed',
          errors: response?.data is Map
              ? response?.data as Map<String, dynamic>?
              : null,
        );

      case 500:
      case 502:
      case 503:
        return ServerException(
          message: message ?? 'Server error. Please try again later.',
          statusCode: statusCode,
        );

      default:
        return ServerException(
          message: message ?? 'An unexpected error occurred',
          statusCode: statusCode,
        );
    }
  }

  String _getErrorMessage(DioException err) {
    switch (err.type) {
      case DioExceptionType.connectionTimeout:
      case DioExceptionType.sendTimeout:
      case DioExceptionType.receiveTimeout:
        return 'Connection timeout';

      case DioExceptionType.badResponse:
        return _getErrorMessageFromResponse(err.response) ?? 'Server error';

      case DioExceptionType.cancel:
        return 'Request cancelled';

      case DioExceptionType.unknown:
        return 'Network error';

      default:
        return 'An unexpected error occurred';
    }
  }

  String? _getErrorMessageFromResponse(Response? response) {
    if (response?.data is Map) {
      final data = response!.data as Map<String, dynamic>;
      return data['message'] as String? ??
          data['error'] as String? ??
          data['msg'] as String?;
    }
    return null;
  }
}
