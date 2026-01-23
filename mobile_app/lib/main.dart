import 'package:flutter/material.dart';
import 'screens/login_screen.dart';

void main() {
  runApp(const AlephApp());
}

class AlephApp extends StatelessWidget {
  const AlephApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Aleph Pedidos',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(primarySwatch: Colors.blue),
      home: const LoginScreen(),
    );
  }
}
