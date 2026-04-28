import 'package:flutter/material.dart';

class MisionScreen extends StatelessWidget {
  const MisionScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Misión'),
      ),
      body: const Center(
        child: Text(
          'Encuentra nuestra misión',
          style: TextStyle(fontSize: 24),
        ),
      ),
    );
  }
}