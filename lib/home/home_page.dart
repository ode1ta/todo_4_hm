

import 'package:flutter/material.dart';

class MyHomePage extends StatelessWidget {
  const MyHomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Об ToDolist"),
      ),
      body: Center(
        child: Text("ToDolist", style: TextStyle(fontSize: 45, fontWeight: FontWeight.bold))
      ),
    );
  }
}