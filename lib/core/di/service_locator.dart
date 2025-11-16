import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:get_it/get_it.dart';
import 'package:flutter_base/core/network/network_info.dart';
import 'package:flutter_base/data/datasources/local/local_storage_service.dart';
import 'package:flutter_base/data/datasources/remote/api_client.dart';
import 'package:flutter_base/data/datasources/remote/interceptors/auth_interceptor.dart';
import 'package:flutter_base/data/datasources/remote/interceptors/error_interceptor.dart';
import 'package:flutter_base/data/datasources/remote/user_remote_data_source.dart';
import 'package:flutter_base/domain/datasources/user_remote_data_source.dart';
import 'package:shared_preferences/shared_preferences.dart';

final getIt = GetIt.instance;

Future<void> setupServiceLocator() async {
  // External dependencies
  final sharedPreferences = await SharedPreferences.getInstance();
  getIt.registerSingleton<SharedPreferences>(sharedPreferences);
  getIt.registerLazySingleton<Connectivity>(() => Connectivity());

  // Core services
  getIt.registerLazySingleton<NetworkInfo>(() => NetworkInfoImpl(getIt()));

  // Data sources - Local
  getIt.registerLazySingleton<LocalStorageService>(
    () => LocalStorageService(getIt()),
  );

  // Data sources - Remote
  getIt.registerLazySingleton<AuthInterceptor>(() => AuthInterceptor(getIt()));

  getIt.registerLazySingleton<ErrorInterceptor>(() => ErrorInterceptor());

  getIt.registerLazySingleton<ApiClient>(
    () => ApiClient(authInterceptor: getIt(), errorInterceptor: getIt()),
  );

  getIt.registerLazySingleton<UserRemoteDataSource>(
    () => UserRemoteDataSourceImpl(apiClient: getIt()),
  );

  // Repositories
  // getIt.registerLazySingleton<UserRepository>(
  //   () => UserRepositoryImpl(
  //     remoteDataSource: getIt(),
  //     networkInfo: getIt(),
  //   ),
  // );

  // Use cases
  // getIt.registerLazySingleton<GetCurrentUserUseCase>(
  //   () => GetCurrentUserUseCase(getIt()),
  // );
  // getIt.registerLazySingleton<GetUsersUseCase>(
  //   () => GetUsersUseCase(getIt()),
  // );
  // getIt.registerLazySingleton<SearchUsersUseCase>(
  //   () => SearchUsersUseCase(getIt()),
  // );
  // getIt.registerLazySingleton<UpdateUserUseCase>(
  //   () => UpdateUserUseCase(getIt()),
  // );
}
