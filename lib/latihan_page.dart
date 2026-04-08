import 'package:flutter/material.dart';

class LatihanPage extends StatelessWidget {
  const LatihanPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Menampilkan Hello World"),
      ),
      body: const Center(
        child: Text("Hello World Baru"),
      ),
    );
  }
}