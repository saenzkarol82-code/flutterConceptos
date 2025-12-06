import 'package:flutter/material.dart';

class ContainerScreen extends StatelessWidget {
  const ContainerScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Tarjeta Decorada de Vehículo")),
      body: Center(
        child: Container(
          padding: const EdgeInsets.all(20),
          margin: const EdgeInsets.all(20),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(25),
            border: Border.all(color: Colors.red, width: 2),
            boxShadow: const [
              BoxShadow(
                blurRadius: 15,
                spreadRadius: 1,
                offset: Offset(4, 4),
              )
            ],
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: const [
              Icon(Icons.directions_car, size: 50),
              Text("Ford Mustang GT", style: TextStyle(fontSize: 22)),
              Text("\$69,000 USD"),
            ],
          ),
        ),
      ),
    );
  }
}
