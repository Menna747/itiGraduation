import 'package:flutter/material.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Home")),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Text(
                "Welcome to the Our APP!",
                style: TextStyle(fontSize: 20),
              ),
              const SizedBox(height: 20),
              Image.asset("assets/Checklist-cuate.png", height: 200),
              const SizedBox(height: 20),
              const Text(
                "Use the ToDo page to manage your tasks.",
              ),
            ],
          ),
        ),
      ),
    );
  }
}
