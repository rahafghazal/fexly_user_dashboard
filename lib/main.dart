import 'package:fixly_app/screens/adminDash/homeAdmin.dart';
import 'package:fixly_app/screens/techDash/homeTech.dart';
import 'package:flutter/material.dart';
import 'package:fixly_app/screens/login.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});


  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
      ),
      home: 
      const LoginScreen(),   //User
      //const HomeScreen(),   //Technical
      //const AdminHomePage(),  //Admin
    );
  }
}
