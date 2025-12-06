import 'package:flutter/material.dart';
import 'package:flutter_application_vehiculos/models/vehiculo.dart';


class VehiculoCard extends StatelessWidget {
  final Vehiculo vehiculo;

  const VehiculoCard({super.key, required this.vehiculo});

  @override
  Widget build(BuildContext context) {
    return Card(
      child: ListTile(
        leading: const Icon(Icons.directions_car),
        title: Text(vehiculo.nombre),
        subtitle: Text("\$${vehiculo.precio} USD"),
      ),
    );
  }
}
