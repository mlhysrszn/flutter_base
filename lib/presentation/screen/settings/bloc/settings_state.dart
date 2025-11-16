import 'package:equatable/equatable.dart';

abstract class SettingsState extends Equatable {
  const SettingsState();

  @override
  List<Object?> get props => [];
}

class SettingsInitial extends SettingsState {
  const SettingsInitial();
}

class SettingsLoaded extends SettingsState {
  final String currentLanguage;
  final bool isDarkMode;

  const SettingsLoaded({
    required this.currentLanguage,
    required this.isDarkMode,
  });

  SettingsLoaded copyWith({
    String? currentLanguage,
    bool? isDarkMode,
  }) {
    return SettingsLoaded(
      currentLanguage: currentLanguage ?? this.currentLanguage,
      isDarkMode: isDarkMode ?? this.isDarkMode,
    );
  }

  @override
  List<Object?> get props => [currentLanguage, isDarkMode];
}

