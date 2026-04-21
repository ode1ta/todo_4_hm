import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:todo_list_04flu/home/home_page.dart';

class TravelForNewPageFirst extends StatelessWidget {
  const TravelForNewPageFirst({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Об ToDolist"),
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(Icons.square_rounded, size: 140, color: Colors.red),
            const Text("ToDolist",
                style: TextStyle(fontSize: 45, fontWeight: FontWeight.bold)),
            const SizedBox(height: 12),
            const Text("Добро пожаловать !",
                style: TextStyle(fontSize: 28)),
            const SizedBox(height: 5),
            const Text(
              "Организуйте свою жизнь \nс Todoist - приложение для \nуправления задачами",
              style: TextStyle(fontSize: 18, color: Colors.grey),
            ),
            const SizedBox(height: 20),
            const Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(Icons.circle, size: 18, color: Colors.blue),
                Icon(Icons.circle, size: 18, color: Colors.grey)
              ],
            ),
            const SizedBox(height: 30),
            Padding(
              padding: const EdgeInsets.all(20),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  ElevatedButton(
                    onPressed: () => Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => const TravelForNewPageSecond(),
                      ),
                    ),
                    child: const Text("Далее",
                        style: TextStyle(color: Colors.blue)),
                  )
                ],
              ),
            )
          ],
        ),
      ),
    );
  }
}

class TravelForNewPageSecond extends StatelessWidget {
  const TravelForNewPageSecond({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Об ToDolist"),
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(Icons.square_rounded,
                size: 200, color: Colors.blueGrey),
            const Text("Все задачи в одном месте",
                style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold)),
            const SizedBox(height: 5),
            const Text(
              "Добавляйте упорядочиватеи \nуправляйте задачами на день,\nнеделю и месяц",
              style: TextStyle(fontSize: 18, color: Colors.grey),
            ),
            const SizedBox(height: 20),
            const Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(Icons.circle, size: 18, color: Colors.grey),
                Icon(Icons.circle, size: 18, color: Colors.blue),
              ],
            ),
            const SizedBox(height: 30),
            Padding(
              padding: const EdgeInsets.all(20),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.start,
                children: [
                  ElevatedButton(
                    onPressed: () => Navigator.pop(context),
                    child: const Text("Назад",
                        style: TextStyle(color: Colors.grey)),
                  )
                ],
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(20),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  ElevatedButton(
                    onPressed: () async {
                      final prefs =
                          await SharedPreferences.getInstance();
                      await prefs.setBool("isUserNew", false);

                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) => const MyHomePage(),
                        ),
                      );
                    },
                    child: const Text("Далее",
                        style: TextStyle(color: Colors.blue)),
                  )
                ],
              ),
            )
          ],
        ),
      ),
    );
  }
}