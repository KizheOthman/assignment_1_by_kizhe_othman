// name: kizhe Othman
// ──────────────────────────────────────────────
import 'package:flutter/material.dart';
import 'info_screen.dart';
 
// ─── User Model ───────────────────────────────────────────
class User {
  final String name;
  final int age;
  User({required this.name, required this.age});
}
 
// ─── App Entry ────────────────────────────────────────────
void main() => runApp(const MyApp());
 
class MyApp extends StatelessWidget {
  const MyApp({super.key});
 
  @override
  Widget build(BuildContext context) {
    final List<User> users = [];
    return MaterialApp(
      title: 'User App',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.orange),
        useMaterial3: true,
      ),
      home: InfoScreen(users: users),
    );
  }
}
 
