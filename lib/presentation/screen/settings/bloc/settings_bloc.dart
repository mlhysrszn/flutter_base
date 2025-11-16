import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_base/presentation/screen/settings/bloc/settings_event.dart';
import 'package:flutter_base/presentation/screen/settings/bloc/settings_state.dart';

class SettingsBloc extends Bloc<SettingsEvent, SettingsState> {
  SettingsBloc() : super(const SettingsInitial()) {
    on<SettingsInitialized>(_onSettingsInitialized);
    on<SettingsLanguageChanged>(_onSettingsLanguageChanged);
    on<SettingsThemeChanged>(_onSettingsThemeChanged);
  }

  void _onSettingsInitialized(
    SettingsInitialized event,
    Emitter<SettingsState> emit,
  ) {
    // Initialize with default settings
    emit(const SettingsLoaded(currentLanguage: 'en', isDarkMode: false));
  }

  void _onSettingsLanguageChanged(
    SettingsLanguageChanged event,
    Emitter<SettingsState> emit,
  ) {
    if (state is SettingsLoaded) {
      final currentState = state as SettingsLoaded;
      emit(currentState.copyWith(currentLanguage: event.languageCode));
    }
  }

  void _onSettingsThemeChanged(
    SettingsThemeChanged event,
    Emitter<SettingsState> emit,
  ) {
    if (state is SettingsLoaded) {
      final currentState = state as SettingsLoaded;
      emit(currentState.copyWith(isDarkMode: event.isDarkMode));
    }
  }
}

