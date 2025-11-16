import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_base/core/utils/logger.dart';
import 'package:flutter_base/domain/datasources/local_data_source.dart';
import 'package:flutter_base/presentation/screen/settings/bloc/settings_event.dart';
import 'package:flutter_base/presentation/screen/settings/bloc/settings_state.dart';

class SettingsBloc extends Bloc<SettingsEvent, SettingsState> {
  final LocalDataSource _localDataSource;

  SettingsBloc({required LocalDataSource localDataSource})
    : _localDataSource = localDataSource,
      super(const SettingsInitial()) {
    on<SettingsInitialized>(_onSettingsInitialized);
    on<SettingsLanguageChanged>(_onSettingsLanguageChanged);
    on<SettingsThemeChanged>(_onSettingsThemeChanged);
  }

  Future<void> _onSettingsInitialized(
    SettingsInitialized event,
    Emitter<SettingsState> emit,
  ) async {
    try {
      // Load saved settings from local storage
      final savedLanguage = _localDataSource.getLanguage() ?? 'en';
      final savedThemeMode = _localDataSource.getThemeMode();
      final isDarkMode = savedThemeMode == 'dark';

      AppLoggerStatic.info(
        'Settings loaded: language=$savedLanguage, theme=$savedThemeMode',
      );

      emit(
        SettingsLoaded(currentLanguage: savedLanguage, isDarkMode: isDarkMode),
      );
    } catch (e, stackTrace) {
      AppLoggerStatic.error('Failed to load settings', e, stackTrace);
      // Fall back to default settings
      emit(const SettingsLoaded(currentLanguage: 'en', isDarkMode: false));
    }
  }

  Future<void> _onSettingsLanguageChanged(
    SettingsLanguageChanged event,
    Emitter<SettingsState> emit,
  ) async {
    if (state is SettingsLoaded) {
      final currentState = state as SettingsLoaded;

      try {
        // Save language to local storage
        await _localDataSource.setLanguage(event.languageCode);
        AppLoggerStatic.info('Language changed to: ${event.languageCode}');

        emit(currentState.copyWith(currentLanguage: event.languageCode));
      } catch (e, stackTrace) {
        AppLoggerStatic.error('Failed to save language', e, stackTrace);
      }
    }
  }

  Future<void> _onSettingsThemeChanged(
    SettingsThemeChanged event,
    Emitter<SettingsState> emit,
  ) async {
    if (state is SettingsLoaded) {
      final currentState = state as SettingsLoaded;

      try {
        // Save theme mode to local storage
        await _localDataSource.setThemeMode(
          event.isDarkMode ? 'dark' : 'light',
        );
        AppLoggerStatic.info(
          'Theme changed to: ${event.isDarkMode ? 'dark' : 'light'}',
        );

        emit(currentState.copyWith(isDarkMode: event.isDarkMode));
      } catch (e, stackTrace) {
        AppLoggerStatic.error('Failed to save theme mode', e, stackTrace);
      }
    }
  }
}
