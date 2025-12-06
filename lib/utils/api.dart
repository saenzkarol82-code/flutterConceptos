import 'dart:async';
import '../models/vehiculo.dart';

class FakeApi {
  static Future<List<Vehiculo>> obtenerVehiculos() async {
    await Future.delayed(const Duration(seconds: 2));

    return [
      Vehiculo(nombre: "Nissan Versa", precio: 19000),
      Vehiculo(nombre: "BMW Serie 3", precio: 65000),
      Vehiculo(nombre: "Hyundai Tucson", precio: 38000),
    ];
  }
}
