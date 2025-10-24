import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

void main() {
  runApp(const MaterialApp(home: KeyboardPersistentPageView()));
}

class KeyboardPersistentPageView extends StatefulWidget {
  const KeyboardPersistentPageView({super.key});

  @override
  State<KeyboardPersistentPageView> createState() =>
      _KeyboardPersistentPageViewState();
}

class _KeyboardPersistentPageViewState
    extends State<KeyboardPersistentPageView> {
  final PageController _pageController = PageController();
  final FocusNode _focusNode = FocusNode();
  final TextEditingController _controller = TextEditingController();

  int _currentPage = 0;

  @override
  void initState() {
    super.initState();

    // Start with keyboard already open
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _focusNode.requestFocus();
      SystemChannels.textInput.invokeMethod('TextInput.show');
    });
  }

  void _nextPage() async {
    if (_currentPage < 2) {
      setState(() => _currentPage++);
      await _pageController.animateToPage(
        _currentPage,
        duration: const Duration(milliseconds: 300),
        curve: Curves.ease,
      );

      // Keep focus & reopen keyboard after animation
      _focusNode.requestFocus();
      SystemChannels.textInput.invokeMethod('TextInput.show');
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: PageView.builder(
        controller: _pageController,
        physics: const NeverScrollableScrollPhysics(),
        itemCount: 3, // total pages
        itemBuilder: (context, index) {
          return SafeArea(
            child: Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  TextField(
                    focusNode: _focusNode,
                    controller: _controller,
                    keyboardType: TextInputType.number,
                    decoration: InputDecoration(
                      labelText: 'Enter something on page ${index + 1}',
                      border: const OutlineInputBorder(),
                    ),
                  ),
                  const SizedBox(height: 20),
                  ElevatedButton(
                    onPressed: _nextPage,
                    child: Text(index < 2 ? 'Next Page' : 'Done'),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}

