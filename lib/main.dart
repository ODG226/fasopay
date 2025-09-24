import 'package:flutter/material.dart';
import 'views/main_layout.dart';

void main() {
  runApp(const FasoPayApp());
}

class FasoPayApp extends StatelessWidget {
  const FasoPayApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'FasoPay',
      theme: ThemeData(
        primarySwatch: Colors.indigo,
      ),
      home: const MainLayout(),
      debugShowCheckedModeBanner: false,
    );
  }
}