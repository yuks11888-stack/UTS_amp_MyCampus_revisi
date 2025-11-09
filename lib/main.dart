import 'package:flutter/material.dart';
import 'pages/login_page.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Advance Mobile App',
      theme: ThemeData(
        primarySwatch: Colors.blue,
      ),
      // Atur Halaman Login sebagai halaman awal
      home: LoginPage(), 
    );
  }
}