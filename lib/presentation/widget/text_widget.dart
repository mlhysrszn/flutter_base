import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';

class TextWidget extends StatelessWidget {
  final String text;
  final TextStyle? style;
  final Map<String, String>? args;

  const TextWidget({super.key, required this.text, this.args, this.style});

  @override
  Widget build(BuildContext context) {
    return Text(text.tr(namedArgs: args), style: style);
  }
}
