import 'package:flutter/material.dart';
import 'package:iti/cart_screen/cart_screen.dart';
import 'package:iti/categories_screen/categories_screen.dart';
import 'package:iti/home_screen/home_screen.dart';
import 'package:iti/nav_bar/nav_bar.dart';
import 'package:iti/sign_in_screen/sign_in_screen.dart';
import 'package:iti/sign_up_screen/sign_up_screen.dart';
import 'package:iti/splash_screen/splash_screen.dart';

import 'on_boarding_screen/on_boarding_screen.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: SplashScreen()
    );
  }
}
