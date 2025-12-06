import 'package:flutter/material.dart';
import '../utils/api.dart';
import '../widgets/Vehiculo_card.dart';

class FutureBuilderScreen extends StatelessWidget {
  const FutureBuilderScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Cargando Vehículos...")),
      body: FutureBuilder(
        future: FakeApi.obtenerVehiculos(),
        builder: (_, snapshot) {
          if (!snapshot.hasData) {
            return const Center(child: CircularProgressIndicator());
          }

          final autos = snapshot.data!;

          return ListView.builder(
            itemCount: autos.length,
            itemBuilder: (_, i) => VehiculoCard(vehiculo: autos[i]),
          );
        },
      ),
    );
  }
}
