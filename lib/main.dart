import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_base/data/datasources/local/local_storage_service.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_base/core/config/app_config.dart';
import 'package:flutter_base/core/di/service_locator.dart';
import 'package:flutter_base/core/theme/app_theme.dart';
import 'package:flutter_base/core/utils/logger.dart';
import 'package:flutter_base/presentation/screen/home/bloc/home_bloc.dart';
import 'package:flutter_base/presentation/screen/home/bloc/home_event.dart';
import 'package:flutter_base/presentation/screen/settings/bloc/settings_bloc.dart';
import 'package:flutter_base/presentation/screen/settings/bloc/settings_event.dart';
import 'package:flutter_base/presentation/screen/settings/bloc/settings_state.dart';
import 'package:flutter_base/presentation/screen/main/main_screen.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // Initialize app configuration
  AppConfig.initialize(Environment.development);

  // Initialize easy localization
  await EasyLocalization.ensureInitialized();

  // Initialize dependency injection
  await setupServiceLocator();

  AppLogger.info('App initialized successfully');

  runApp(
    EasyLocalization(
      supportedLocales: const [Locale('en', 'US'), Locale('tr', 'TR')],
      path: 'assets/translations',
      fallbackLocale: const Locale('en', 'US'),
      useOnlyLangCode: true,
      child: MultiBlocProvider(
        providers: [
          BlocProvider(create: (_) => HomeBloc()..add(const HomeInitialized())),
          BlocProvider(
            create: (_) =>
                SettingsBloc(localStorageService: getIt<LocalStorageService>())
                  ..add(const SettingsInitialized()),
          ),
        ],
        child: const MainApp(),
      ),
    ),
  );
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<SettingsBloc, SettingsState>(
      builder: (context, state) {
        // Determine theme mode based on settings
        ThemeMode themeMode = ThemeMode.light;
        if (state is SettingsLoaded) {
          themeMode = state.isDarkMode ? ThemeMode.dark : ThemeMode.light;
        }

        return MaterialApp(
          debugShowCheckedModeBanner: false,
          title: 'Flutter Base',
          theme: AppTheme.lightTheme,
          darkTheme: AppTheme.darkTheme,
          themeMode: themeMode,
          localizationsDelegates: context.localizationDelegates,
          supportedLocales: context.supportedLocales,
          locale: context.locale,
          home: const MainScreen(),
        );
      },
    );
  }
}
