import 'package:flutter/material.dart';
import '../models/vehiculo.dart';
import '../widgets/vehiculo_card.dart';

class ListViewScreen extends StatelessWidget {
  const ListViewScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final autos = [
      Vehiculo(nombre: "Mazda 3", precio: 32000),
      Vehiculo(nombre: "Audi A4", precio: 55000),
      Vehiculo(nombre: "Chevrolet Spark", precio: 15000),
      Vehiculo(nombre: "Kia Rio", precio: 21000),
    ];

    return Scaffold(
      appBar: AppBar(title: const Text("Vehículos en Venta")),
      body: ListView.builder(
        itemCount: autos.length,
        itemBuilder: (_, i) => VehiculoCard(vehiculo: autos[i]),
      ),
    );
  }
}
