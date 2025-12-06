import 'package:flutter/material.dart';

class NavigationScreen extends StatelessWidget {
  const NavigationScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Navegación entre Vehículos")),
      body: Center(
        child: ElevatedButton(
          child: const Text("Ver Detalle de Vehículo"),
          onPressed: () {
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (_) => const VehicleDetailScreen(
                  nombre: "Toyota Corolla 2020",
                  precio: 43000,
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}

class VehicleDetailScreen extends StatelessWidget {
  final String nombre;
  final double precio;

  const VehicleDetailScreen({
    super.key,
    required this.nombre,
    required this.precio,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Detalle del Vehículo")),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(nombre, style: const TextStyle(fontSize: 22)),
            Text("\$$precio USD"),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: () => Navigator.pop(context),
              child: const Text("Volver"),
            ),
          ],
        ),
      ),
    );
  }
}
