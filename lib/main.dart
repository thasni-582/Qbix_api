import 'package:flutter/material.dart';
import 'screens/user_profile_screen.dart'; // Make sure the path matches your filename

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: UserListScreen(), // Load the new list view screen here
    );
  }
}
