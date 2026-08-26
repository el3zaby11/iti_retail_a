import 'package:flutter/material.dart';
import 'package:iti/sign_in_screen/sign_in_screen.dart';
import 'package:iti/sign_up_screen/sign_up_screen.dart';

class OnBoardingScreen extends StatelessWidget {
  const OnBoardingScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 30),
        child: Column(
          children: [
            SizedBox(height: 60),
            Image.asset("assets/images/on_boarding_screen.png"),
            SizedBox(height: 30),
            Text(
              "Welcome to our app",
              style: TextStyle(
                color: Color(0xFF7F4E1D),
                fontWeight: FontWeight.w400,
                fontSize: 20,
              ),
            ),
            SizedBox(height: 20),
            Text(
              "Shop online and get groceries \n delivered from stores to your home \n in as fast as 1 hour .",
              style: TextStyle(
                color: Color(0xFF7F4E1D),
                fontWeight: FontWeight.w400,
                fontSize: 16,
              ),
            ),
            SizedBox(height: 50),
            Row(
              children: [
                Expanded(
                  child: ElevatedButton(
                    onPressed: () {
                      Navigator.of(context).push(
                        MaterialPageRoute(builder:(context) =>SignUpScreen())
                      );
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.deepOrange,
                      foregroundColor: Colors.white,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(16),
                      ),
                    ),
                    child: Text("Sign up"),
                  ),
                ),
              ],
            ),
            SizedBox(height: 10,),
            Row(
              children: [
                Expanded(
                  child: ElevatedButton(
                    onPressed: () {
                      Navigator.of(context).push(
                          MaterialPageRoute(builder:(context) =>SignInScreen())
                      );
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.white,
                      foregroundColor: Colors.orange,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(16),
                        side: BorderSide(color: Colors.deepOrange, width: 1),
                      ),
                    ),
                    child: Text("Sign in"),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
