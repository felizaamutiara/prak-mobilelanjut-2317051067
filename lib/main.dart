
import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Praktikum Mobile Lanjut',
      home: Scaffold(
        appBar: AppBar(
          title: const Text('Pemrograman Mobile Lanjut'),
        ),
        body: const Center(
          child: Text(
            'Feliza Mutiara\nIlmu Komputer\nUniversitas Lampung',
            textAlign: TextAlign.center,
          ),
        ),
      ),
    );
  }
}
