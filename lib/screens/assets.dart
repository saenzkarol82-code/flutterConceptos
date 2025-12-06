import 'package:flutter/material.dart';

class AssetsScreen extends StatelessWidget {
  const AssetsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Imagen desde Assets")),
      body: Center(
        child: Image.asset("assets/images/sedan.png"),
      ),
    );
  }
}
