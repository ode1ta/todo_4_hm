import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class SettingsPage extends StatefulWidget {
  const SettingsPage({super.key});

  @override
  State<StatefulWidget> createState() => _SettingsPage();
}

class _SettingsPage extends State<SettingsPage> {
  late SharedPreferences _preferences;
  bool _isDarkThemeOn = false;
  bool _isUserNew = true;

  @override
  void initState() {
    super.initState();
    _getPreferences();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Настройки"),
      ),
      body: Column(
        children: [
          Row(
            children: [
              const Text("Темная тема"),
              const Spacer(),
              Switch(
                value: _isDarkThemeOn,
                onChanged: (v) {
                  setState(() {
                    _isDarkThemeOn = v;
                    _setPreferences();
                  });
                },
              )
            ],
          )
        ],
      ),
    );
  }

  void _setPreferences() async {
    _preferences.setBool('isUserNew', _isUserNew);
    _preferences.setBool('isDarkTheme', _isDarkThemeOn);
  }

  void _getPreferences() async {
    _preferences = await SharedPreferences.getInstance();

    setState(() {
      _isDarkThemeOn =
          _preferences.getBool("isDarkTheme") ?? false;
      _isUserNew =
          _preferences.getBool("isUserNew") ?? true;
    });
  }
}