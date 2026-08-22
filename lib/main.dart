import 'package:flutter/material.dart';
import 'home_screen.dart';

void main() {
  runApp(const MobileStoreApp());
}

class MobileStoreApp extends StatelessWidget {
  const MobileStoreApp({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Mobile Store',
      theme: ThemeData(
        primarySwatch: Colors.blue,
        useMaterial3: true,
      ),
      home: const HomeScreen(),
    );
  }
}