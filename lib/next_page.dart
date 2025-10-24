import 'package:flutter/material.dart';

class NextPage extends StatelessWidget {
  final String userName; // 👈 user data receive karne ke liye

  const NextPage({super.key, required this.userName});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Next Page")),
      body: Center(
        child: Text(
          "Hello, $userName 👋",
          style: const TextStyle(fontSize: 24),
        ),
      ),
    );
  }
}