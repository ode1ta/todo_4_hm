import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:todo_list_04flu/home/home_page.dart';
import 'package:todo_list_04flu/todottravel/travel_todo.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  final prefs = await SharedPreferences.getInstance();
  final isUserNew = prefs.getBool("isUserNew") ?? true;

  runApp(MyApp(isUserNew: isUserNew));
}

class MyApp extends StatelessWidget {
  final bool isUserNew;

  const MyApp({super.key, required this.isUserNew});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: isUserNew
          ? const TravelForNewPageFirst()
          : const MyHomePage(),
    );
  }
}