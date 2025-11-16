import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_base/core/strings.dart';
import 'package:flutter_base/presentation/screen/settings/bloc/settings_bloc.dart';
import 'package:flutter_base/presentation/screen/settings/bloc/settings_event.dart';
import 'package:flutter_base/presentation/screen/settings/bloc/settings_state.dart';
import 'package:flutter_base/presentation/screen/settings/widget/language_dialog.dart';
import 'package:flutter_base/presentation/widget/text_widget.dart';

class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: BlocBuilder<SettingsBloc, SettingsState>(
        builder: (context, state) {
          return switch (state) {
            SettingsInitial() => const Center(
              child: CircularProgressIndicator(),
            ),
            SettingsLoaded() => ListView(
              padding: const EdgeInsets.all(16),
              children: [
                TextWidget(
                  text: Strings.settings,
                  style: Theme.of(context).textTheme.headlineSmall,
                ),
                const SizedBox(height: 24),
                Card(
                  child: ListTile(
                    leading: const Icon(Icons.language),
                    title: const Text('Language'),
                    subtitle: Text(
                      state.currentLanguage == 'en' ? 'English' : 'Türkçe',
                    ),
                    trailing: const Icon(Icons.chevron_right),
                    onTap: () => showDialog(
                      context: context,
                      builder: (_) => BlocProvider.value(
                        value: context.read<SettingsBloc>(),
                        child: LanguageDialog(
                          currentLanguage: state.currentLanguage,
                        ),
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: 8),
                Card(
                  child: SwitchListTile(
                    secondary: const Icon(Icons.dark_mode),
                    title: const Text('Dark Mode'),
                    subtitle: Text(state.isDarkMode ? 'Enabled' : 'Disabled'),
                    value: state.isDarkMode,
                    onChanged: (value) => context.read<SettingsBloc>().add(
                      SettingsThemeChanged(isDarkMode: value),
                    ),
                  ),
                ),
              ],
            ),
            _ => const SizedBox.shrink(),
          };
        },
      ),
    );
  }
}
