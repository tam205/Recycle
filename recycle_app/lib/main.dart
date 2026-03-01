import 'package:flutter/material.dart';
import 'package:recycle_app/HomeScreen.dart';

void main() {
  runApp(const RecycleConnectApp());
}

class RecycleConnectApp extends StatelessWidget {
  const RecycleConnectApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'RecycleConnect',
      theme: ThemeData(
        primarySwatch: Colors.green,
        scaffoldBackgroundColor: const Color(0xFFF4F6F5),
      ),
      home: const HomeScreen(),
    );
  }
}
