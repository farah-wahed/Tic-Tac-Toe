import 'package:flutter/material.dart';
import 'package:untitled/home.dart';
import 'package:untitled/start.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      theme: ThemeData(),
      debugShowCheckedModeBanner: false,
      routes: {
        '/home': (context) => Home(),
      },
      home: const Start(),
    );
  }
}
