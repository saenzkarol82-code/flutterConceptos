import 'package:flutter/material.dart';

class TextFieldScreen extends StatefulWidget {
  const TextFieldScreen({super.key});

  @override
  State<TextFieldScreen> createState() => _TextFieldScreenState();
}

class _TextFieldScreenState extends State<TextFieldScreen> {
  final controller = TextEditingController();
  String busqueda = "";

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Buscar Vehículo")),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            TextField(
              controller: controller,
              decoration: const InputDecoration(
                labelText: "Escribe un modelo (ej: Mazda, Audi, Kia)",
              ),
              onChanged: (v) {
                setState(() => busqueda = v);
              },
            ),
            const SizedBox(height: 20),
            Text("Buscando: $busqueda"),
          ],
        ),
      ),
    );
  }
}
