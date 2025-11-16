import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_base/presentation/screen/home/bloc/home_bloc.dart';
import 'package:flutter_base/presentation/screen/home/bloc/home_event.dart';
import 'package:flutter_base/presentation/screen/settings/bloc/settings_bloc.dart';
import 'package:flutter_base/presentation/screen/settings/bloc/settings_event.dart';
import 'package:flutter_base/presentation/screen/main/main_screen.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await EasyLocalization.ensureInitialized();

  runApp(
    EasyLocalization(
      supportedLocales: [Locale('en', 'US'), Locale('tr', 'TR')],
      path: 'assets/translations',
      fallbackLocale: Locale('en', 'US'),
      useOnlyLangCode: true,
      child: MultiBlocProvider(
        providers: [
          BlocProvider(create: (_) => HomeBloc()..add(const HomeInitialized())),
          BlocProvider(
            create: (_) => SettingsBloc()..add(const SettingsInitialized()),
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
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      localizationsDelegates: context.localizationDelegates,
      supportedLocales: context.supportedLocales,
      locale: context.locale,
      home: const MainScreen(),
    );
  }
}
