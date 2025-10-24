import 'package:flutter/material.dart';
import 'next_page.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final TextEditingController _controller = TextEditingController();
  Widget? nextPage;

  @override
  void initState() {
    super.initState();

    // 👇 Pehli frame ke baad default empty NextPage preload kar lo
    WidgetsBinding.instance.addPostFrameCallback((_) {
      nextPage = const NextPage(userName: "");
    });
  }

  void _goToNextPage() {
    final userInput = _controller.text.trim();

    // 👇 User ka data le kar NextPage bana rahe hain
    final preparedPage = NextPage(userName: userInput);

    Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => preparedPage),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Home Page")),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            TextField(
              controller: _controller,
              decoration: const InputDecoration(
                labelText: "Enter your name",
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: _goToNextPage,
              child: const Text("Go to Next Page"),
            ),
          ],
        ),
      ),
    );
  }
}