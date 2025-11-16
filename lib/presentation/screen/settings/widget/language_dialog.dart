import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_base/presentation/screen/settings/bloc/settings_bloc.dart';
import 'package:flutter_base/presentation/screen/settings/bloc/settings_event.dart';
import 'package:flutter_base/presentation/screen/settings/widget/language_option_widget.dart';

class LanguageDialog extends StatelessWidget {
  final String currentLanguage;

  const LanguageDialog({super.key, required this.currentLanguage});

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: const Text('Select Language'),
      content: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          LanguageOptionWidget(
            title: 'English',
            isSelected: currentLanguage == 'en',
            onTap: () {
              context.read<SettingsBloc>().add(
                const SettingsLanguageChanged(languageCode: 'en'),
              );
              context.setLocale(const Locale('en'));
              Navigator.of(context).pop();
            },
          ),
          const SizedBox(height: 8),
          LanguageOptionWidget(
            title: 'Türkçe',
            isSelected: currentLanguage == 'tr',
            onTap: () {
              context.read<SettingsBloc>().add(
                const SettingsLanguageChanged(languageCode: 'tr'),
              );
              context.setLocale(const Locale('tr'));
              Navigator.of(context).pop();
            },
          ),
        ],
      ),
    );
  }
}
