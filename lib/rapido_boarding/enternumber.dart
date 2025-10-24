import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

class EnterNumber extends StatefulWidget {
  const EnterNumber({super.key});

  @override
  State<EnterNumber> createState() => _EnterNumberState();
}

class _EnterNumberState extends State<EnterNumber> {
  final FocusNode mFocusNode = FocusNode();

  @override
  void initState() {
    super.initState();

    // 👇 Delay + force keyboard open trick
    Future.delayed(const Duration(milliseconds: 500), () async {
      if (!mounted) return;

      // Step 1: Focus lagao
      FocusScope.of(context).requestFocus(mFocusNode);

      // Step 2: Keyboard show karo
      await SystemChannels.textInput.invokeMethod('TextInput.show');

      // Step 3: Thoda toggle trick (Android ko gesture jaisa feel hota hai)
      await SystemChannels.textInput.invokeMethod('TextInput.hide');
      await Future.delayed(const Duration(milliseconds: 300));
      await SystemChannels.textInput.invokeMethod('TextInput.show');
    });
  }

  @override
  void dispose() {
    mFocusNode.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Stack(
          clipBehavior: Clip.none,
          children: [
            /// 🔹 1. Top Image
            Positioned(
              top: 0,
              left: 0,
              right: 0,
              child: Image.asset(
                "aesssts/rapido.jpg",
                width: double.infinity,
                height: 200,
                fit: BoxFit.fill,
              ),
            ),

            /// 🔹 2. White Container (Overlapping)
            Positioned(
              top: 180,
              left: 0,
              right: 0,
              bottom: 0,
              child: Container(
                decoration: const BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.only(
                    topLeft: Radius.circular(20),
                    topRight: Radius.circular(20),
                  ),
                ),
                child: Padding(
                  padding: const EdgeInsets.all(20.0),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.start,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const SizedBox(height: 20),
                      const Text(
                        "What's your number?",
                        style: TextStyle(
                          color: Colors.black,
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 15),

                      /// 🔹 TextField with auto focus node
                      TextField(
                        focusNode: mFocusNode,
                        autofocus: true,
                        maxLength: 10,
                        keyboardType: TextInputType.phone,
                        style: const TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 15,
                        ),
                        decoration: InputDecoration(
                          counterText: "",
                          hintText: "Enter your phone number",
                          hintStyle: const TextStyle(
                            fontWeight: FontWeight.normal,
                          ),
                          enabledBorder: OutlineInputBorder(
                            borderSide: BorderSide(
                              color: Colors.grey.shade400,
                            ),
                          ),
                          focusedBorder: const OutlineInputBorder(
                            borderSide: BorderSide(color: Colors.blue),
                          ),
                          prefix: const Padding(
                            padding: EdgeInsets.only(),
                            child: Text(
                              "+91 ",
                              style: TextStyle(
                                fontWeight: FontWeight.bold,
                                fontSize: 15,
                              ),
                            ),
                          ),
                          contentPadding: const EdgeInsets.only(top: 0, left: 15),
                        ),
                      ),

                      const Spacer(),
                      SizedBox(
                        height: 45,
                        width: double.infinity,
                        child: ElevatedButton(
                          onPressed: () {},
                          style: ElevatedButton.styleFrom(
                            backgroundColor: Colors.amber,
                            foregroundColor: Colors.black,
                          ),
                          child: const Text("Next"),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

