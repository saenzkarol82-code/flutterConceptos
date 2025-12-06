import 'package:flutter/material.dart';


import 'layouts.dart';
import 'navigation.dart';
import 'textfield.dart';
import 'listview.dart';
import 'container.dart';
import 'assets.dart';
import 'futurebuilder.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final List<List<dynamic>> opciones = [
   ["1. Layouts (Row, Column, Expanded)", const LayoutsScreen()],
   ["2. Navegación (Navigator)", const NavigationScreen()],
   ["3. Entradas (TextField)", const TextFieldScreen()],
   ["4. ListView.builder", const ListViewScreen()],
   ["5. Decoración (Container)", const ContainerScreen()],
   ["6. Recursos (Assets)", const AssetsScreen()],
   ["7. FutureBuilder (API falsa)", const FutureBuilderScreen()],
  ];


    return Scaffold(
      appBar: AppBar(title: const Text("CarMarket – Aprendizaje Flutter")),
      body: ListView.builder(
        itemCount: opciones.length,
        itemBuilder: (_, i) {
          return Card(
            child: ListTile(
              title: Text(opciones[i][0]),
              trailing: const Icon(Icons.arrow_forward_ios),
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (_) => opciones[i][1]),
                );
              },
            ),
          );
        },
      ),
    );
  }
}
