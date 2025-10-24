import 'package:flutter/material.dart';

class OtpScreen extends StatelessWidget {
  const OtpScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(10.0),
          child: Column(

            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox(height: 10),
              // yha row banye ge okay
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  SizedBox(
                    width: 200,
                    child: Row(
                      children: [
                        IconButton(
                          onPressed: () {
                            print("Ashu");
                          },
                          icon: Icon(Icons.arrow_back, color: Colors.black),
                        ),
                        Text(
                          "Verify OTP",
                          style: TextStyle(
                            fontSize: 22,
                            color: Colors.black,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ],
                    ),
                  ),

                  OutlinedButton(
                    onPressed: () {},
                    child: Row(
                      children: [
                        Icon(Icons.error_rounded, color: Colors.grey, size: 20),
                        SizedBox(width: 5),
                        Text(
                          "Help",
                          style: TextStyle(fontSize: 20, color: Colors.black),
                        ),
                      ],
                    ),
                  ),
                ],
              ),

              // ab next work krna h yha sahi h ha aisa hi hai

              SizedBox(height: 30,),
              Text(
                " Enter Verification Code",
                style: TextStyle(fontSize: 20, color: Colors.black , fontWeight: FontWeight.bold),
              ),
              Text(
                " Sent to 8221859558",
                style: TextStyle(fontSize: 16, color: Colors.grey),
              ),

              SizedBox(height: 20,),

             Row(
               mainAxisAlignment: MainAxisAlignment.spaceEvenly,
               children: [

               SizedBox(
               width: 60,
               height: 68,
               child: TextField(
                 textAlign: TextAlign.center,
                 onChanged: (value) {
                   if (value.length == 1) {
                     FocusScope.of(context).nextFocus();
                   }
                 },
                 style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                 keyboardType: TextInputType.phone,
                 maxLength: 1,
                 decoration: InputDecoration(
                   contentPadding: EdgeInsets.all(15),


                   counterText: "",

                   enabledBorder: OutlineInputBorder(),
                   focusedBorder: OutlineInputBorder()
                 ),
               ),
             ),

                 SizedBox(
                   width: 60,
                   height: 68,
                   child: TextField(
                     textAlign: TextAlign.center,
                     onChanged: (value) {
                       if (value.length == 1) {
                         FocusScope.of(context).nextFocus();
                       }
                     },
                     style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                     keyboardType: TextInputType.phone,
                     maxLength: 1,
                     decoration: InputDecoration(
                       contentPadding: EdgeInsets.all(15),


                       counterText: "",

                         enabledBorder: OutlineInputBorder(),
                         focusedBorder: OutlineInputBorder()
                     ),
                   ),
                 ),
                 SizedBox(
                   width: 60,
                   height: 68,
                   child: TextField(
                     textAlign: TextAlign.center,
                     onChanged: (value) {
                       if (value.length == 1) {
                         FocusScope.of(context).nextFocus();
                       }
                     },
                     style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                     keyboardType: TextInputType.phone,
                     maxLength: 1,
                     decoration: InputDecoration(
                       contentPadding: EdgeInsets.all(15),


                       counterText: "",

                         enabledBorder: OutlineInputBorder(),
                         focusedBorder: OutlineInputBorder()
                     ),
                   ),
                 ),
                 SizedBox(
                   width: 60,
                   height: 68,
                   child: TextField(
                     textAlign: TextAlign.center,
                     onChanged: (value) {
                       if (value.length == 1) {
                         FocusScope.of(context).nextFocus();
                       }
                     },
                     style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                     keyboardType: TextInputType.phone,
                     maxLength: 1,
                     decoration: InputDecoration(
                       contentPadding: EdgeInsets.all(15),


                       counterText: "",

                         enabledBorder: OutlineInputBorder(),
                         focusedBorder: OutlineInputBorder()
                     ),
                   ),
                 ),
                 SizedBox(
                   width: 60,
                   height: 68,
                   child: TextField(
                     textAlign: TextAlign.center,
                     onChanged: (value) {
                       if (value.length == 1) {
                         FocusScope.of(context).nextFocus();
                       }
                     },
                     style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                     keyboardType: TextInputType.phone,
                     maxLength: 1,
                     decoration: InputDecoration(
                       contentPadding: EdgeInsets.all(15),

                       counterText: "",

                         enabledBorder: OutlineInputBorder(),
                         focusedBorder: OutlineInputBorder()
                     ),
                   ),
                 ),
                 SizedBox(
                   width: 60,
                   height: 68,
                   child: TextField(
                     textAlign: TextAlign.center,
                     onChanged: (value) {
                       if (value.length == 1) {
                         FocusScope.of(context).nextFocus();
                       }
                     },
                     style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                     keyboardType: TextInputType.phone,
                     maxLength: 1,
                     decoration: InputDecoration(
                       contentPadding: EdgeInsets.all(15),


                       counterText: "",

                         enabledBorder: OutlineInputBorder(),
                         focusedBorder: OutlineInputBorder()
                     ),
                   ),
                 ),

               ],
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
    );
  }
}

