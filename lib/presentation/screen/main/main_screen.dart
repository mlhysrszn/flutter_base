import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_base/core/strings.dart';
import 'package:flutter_base/presentation/screen/home/home_screen.dart';
import 'package:flutter_base/presentation/screen/settings/settings_screen.dart';
import 'package:flutter_base/presentation/widget/text_widget.dart';

class MainScreen extends StatefulWidget {
  const MainScreen({super.key});

  @override
  State<MainScreen> createState() => _MainScreenState();
}

class _MainScreenState extends State<MainScreen> {
  final List<Widget> _screens = [const HomeScreen(), const SettingsScreen()];
  int _selectedIndex = 0;

  @override
  void initState() {
    super.initState();
    _selectedIndex = 0;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: TextWidget(text: Strings.appName)),
      body: _screens[_selectedIndex],
      bottomNavigationBar: BottomNavigationBar(
        items: [
          BottomNavigationBarItem(
            icon: Icon(Icons.home),
            label: Strings.home.tr(),
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.settings),
            label: Strings.settings.tr(),
          ),
        ],
        currentIndex: _selectedIndex,
        onTap: (index) {
          setState(() {
            _selectedIndex = index;
          });
        },
      ),
    );
  }
}
