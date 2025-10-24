import 'package:flutter/material.dart';

class TextFieldProperty extends StatelessWidget {
  const TextFieldProperty({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(8.0),
          child: Row(
            children: [
              Icon(Icons.account_box, size: 30),
              SizedBox(width: 20),
              SizedBox(
                width: 300,
                child: TextField(
                  maxLines: 1,
                  maxLength: 10,

                  style: TextStyle(fontSize: 15),

                  decoration: InputDecoration(
                    counterText: "",
                    labelStyle: const TextStyle().copyWith(
                      fontSize: 14,
                      color: Colors.white,
                    ),
                    hintStyle: const TextStyle().copyWith(
                      fontSize: 14,
                      color: Colors.white,
                    ),
                    errorStyle: const TextStyle().copyWith(
                      fontStyle: FontStyle.normal,
                    ),
                    floatingLabelStyle: const TextStyle().copyWith(
                      color: Colors.white,
                    ),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(14),
                      borderSide: const BorderSide(
                        width: 1,
                        color: Colors.grey,
                      ),
                    ),
                    enabledBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(14),
                      borderSide: const BorderSide(
                        width: 1,
                        color: Colors.grey,
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
