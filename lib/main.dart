import 'package:flutter/material.dart';
import 'login.dart';
import 'profile_selection.dart'; // Importez la nouvelle page

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: LoginScreen(), // Gardez LoginScreen comme page d'accueil
    );
  }
}