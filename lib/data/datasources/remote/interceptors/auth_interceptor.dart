import 'package:dio/dio.dart';
import 'package:flutter_base/domain/datasources/local_data_source.dart';

class AuthInterceptor extends Interceptor {
  final LocalDataSource _localDataSource;

  AuthInterceptor(this._localDataSource);

  @override
  void onRequest(
    RequestOptions options,
    RequestInterceptorHandler handler,
  ) async {
    // Get token from local storage
    final token = _localDataSource.getAuthToken();

    if (token != null && token.isNotEmpty) {
      options.headers['Authorization'] = 'Bearer $token';
    }

    // You can add other common headers here
    options.headers['Accept'] = 'application/json';
    options.headers['Content-Type'] = 'application/json';

    super.onRequest(options, handler);
  }

  @override
  void onError(DioException err, ErrorInterceptorHandler handler) {
    // Handle 401 Unauthorized - token expired or invalid
    if (err.response?.statusCode == 401) {
      // Clear token and redirect to login
      _localDataSource.removeAuthToken();
      // You can emit an event here to navigate to login screen
    }

    super.onError(err, handler);
  }
}
