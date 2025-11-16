import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:get_it/get_it.dart';
import 'package:flutter_base/core/config/app_config.dart';
import 'package:flutter_base/core/network/network_info.dart';
import 'package:flutter_base/core/utils/i_logger.dart';
import 'package:flutter_base/core/utils/logger.dart';
import 'package:flutter_base/data/datasources/local/local_data_source_impl.dart';
import 'package:flutter_base/data/datasources/remote/api_client.dart';
import 'package:flutter_base/data/datasources/remote/interceptors/auth_interceptor.dart';
import 'package:flutter_base/data/datasources/remote/interceptors/error_interceptor.dart';
import 'package:flutter_base/data/datasources/remote/user_remote_data_source.dart';
import 'package:flutter_base/data/repositories/user_repository_impl.dart';
import 'package:flutter_base/domain/datasources/local_data_source.dart';
import 'package:flutter_base/domain/datasources/user_remote_data_source.dart';
import 'package:flutter_base/domain/repositories/user_repository.dart';
import 'package:flutter_base/domain/usecases/get_current_user_usecase.dart';
import 'package:flutter_base/domain/usecases/get_users_usecase.dart';
import 'package:flutter_base/domain/usecases/search_users_usecase.dart';
import 'package:flutter_base/domain/usecases/update_user_usecase.dart';
import 'package:shared_preferences/shared_preferences.dart';

final getIt = GetIt.instance;

Future<void> setupServiceLocator() async {
  // External dependencies
  final sharedPreferences = await SharedPreferences.getInstance();
  getIt.registerSingleton<SharedPreferences>(sharedPreferences);
  getIt.registerLazySingleton<Connectivity>(() => Connectivity());

  // Core services - Logger (Now injectable!)
  getIt.registerLazySingleton<ILogger>(
    () => AppLogger(enableLogging: AppConfig.instance.enableLogging),
  );

  // Core services - Network
  getIt.registerLazySingleton<NetworkInfo>(() => NetworkInfoImpl(getIt()));

  // Data sources - Local (Interface in domain, implementation in data)
  getIt.registerLazySingleton<LocalDataSource>(
    () => LocalDataSourceImpl(getIt()),
  );

  // Data sources - Remote Interceptors (Now with logger injection!)
  getIt.registerLazySingleton<AuthInterceptor>(() => AuthInterceptor(getIt()));

  getIt.registerLazySingleton<ErrorInterceptor>(
    () => ErrorInterceptor(logger: getIt()),
  );

  // Data sources - Remote API Client (Now with config values!)
  getIt.registerLazySingleton<ApiClient>(
    () => ApiClient(
      baseUrl: AppConfig.instance.apiBaseUrl,
      authInterceptor: getIt(),
      errorInterceptor: getIt(),
      enableLogging: AppConfig.instance.enableLogging,
    ),
  );

  // Data sources - Remote Data Source
  getIt.registerLazySingleton<UserRemoteDataSource>(
    () => UserRemoteDataSourceImpl(apiClient: getIt()),
  );

  // Repositories (Now fully testable!)
  getIt.registerLazySingleton<UserRepository>(
    () => UserRepositoryImpl(remoteDataSource: getIt(), networkInfo: getIt()),
  );

  // Use cases (All ready to use!)
  getIt.registerLazySingleton<GetCurrentUserUseCase>(
    () => GetCurrentUserUseCase(getIt()),
  );

  getIt.registerLazySingleton<GetUsersUseCase>(() => GetUsersUseCase(getIt()));

  getIt.registerLazySingleton<SearchUsersUseCase>(
    () => SearchUsersUseCase(getIt()),
  );

  getIt.registerLazySingleton<UpdateUserUseCase>(
    () => UpdateUserUseCase(getIt()),
  );
}
