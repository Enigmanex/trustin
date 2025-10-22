import 'package:flutter/material.dart';
import 'package:trustinn/views/screens/add_apartment_screen.dart';
import 'package:trustinn/views/screens/add_challenge_screen.dart';
import 'package:trustinn/views/screens/auth/signup.dart';
import 'package:get/get.dart';
import 'package:trustinn/views/screens/dashboard_screen.dart';
import 'package:trustinn/views/screens/earning_screen.dart';
import 'package:trustinn/views/screens/home_screen.dart';
import 'package:trustinn/views/screens/my_calender_screen.dart';
import 'package:trustinn/views/screens/profile_screen.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(title: 'TrustInn', theme: ThemeData(colorScheme: ColorScheme.fromSeed(seedColor: Color(0xFF6DBE81))), home: AddAPartmentScreen());
  }
}
