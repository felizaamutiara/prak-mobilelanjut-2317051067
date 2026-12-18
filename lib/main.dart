import 'package:flutter/material.dart';
import 'widgets/column_widget.dart';
import 'widgets/row_widget.dart';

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
          title: const Text('Widget Column dan Row'),
        ),
        body: const Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text('Contoh Widget Column dan Row'),
            SizedBox(height: 20),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text('Satu'),
                SizedBox(width: 15),
                Text('Dua'),
                SizedBox(width: 15),
                Text('Tiga'),
              ],
            ),
          ],
        ),
      ),
    );
  }
}