import 'package:flutter/material.dart';

class LayoutsScreen extends StatelessWidget {
  const LayoutsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Diseño de Vehículos: Layouts")),
      body: Column(
        children: [
          Expanded(
            flex: 2,
            child: Row(
              children: [
                Expanded(child: Image.asset("assets/images/sedan.png")),
                Expanded(child: Image.asset("assets/images/suv.png")),
              ],
            ),
          ),
          Expanded(
            child: Container(
              color: Colors.black12,
              child: const Center(
                child: Text("Espacio flexible mostrando autos"),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
