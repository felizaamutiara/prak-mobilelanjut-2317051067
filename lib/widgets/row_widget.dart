import 'package:flutter/material.dart';

class RowWidget extends StatelessWidget {
  const RowWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Row Widget'),
      ),
      body: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: const [
          Text('Widget Pertama'),
          SizedBox(width: 10),
          Text('Widget Kedua'),
          SizedBox(width: 10),
          Text('Widget Ketiga'),
        ],
      ),
    );
  }
}