import 'package:equatable/equatable.dart';

abstract class SettingsEvent extends Equatable {
  const SettingsEvent();

  @override
  List<Object?> get props => [];
}

class SettingsInitialized extends SettingsEvent {
  const SettingsInitialized();
}

class SettingsLanguageChanged extends SettingsEvent {
  final String languageCode;

  const SettingsLanguageChanged({required this.languageCode});

  @override
  List<Object?> get props => [languageCode];
}

class SettingsThemeChanged extends SettingsEvent {
  final bool isDarkMode;

  const SettingsThemeChanged({required this.isDarkMode});

  @override
  List<Object?> get props => [isDarkMode];
}
