import 'package:get_it/get_it.dart';
import 'package:flutter_base/data/datasources/local/local_storage_service.dart';
import 'package:shared_preferences/shared_preferences.dart';

final getIt = GetIt.instance;

Future<void> setupServiceLocator() async {
  // External dependencies
  final sharedPreferences = await SharedPreferences.getInstance();
  getIt.registerSingleton<SharedPreferences>(sharedPreferences);

  // Data sources
  getIt.registerLazySingleton<LocalStorageService>(
    () => LocalStorageService(getIt()),
  );

  // Repositories can be registered here when needed
  // getIt.registerLazySingleton<YourRepository>(
  //   () => YourRepositoryImpl(getIt()),
  // );

  // Services can be registered here when needed
  // getIt.registerLazySingleton<YourService>(
  //   () => YourService(getIt()),
  // );
}
