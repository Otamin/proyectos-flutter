import 'package:flutter/material.dart';

class PaginaListaVehiculos extends StatefulWidget {
  const PaginaListaVehiculos({super.key});
  @override
  State<StatefulWidget> createState() {
    return Clase();
  }
}

class Clase extends State<PaginaListaVehiculos> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Lista de Vehículos")),
      body: Center(
        child: Text(
          "Aquísemostrara la lista de vehículos, con sus botones de eliminar y modificar",
          style: TextStyle(fontSize: 16),
        ),
      ),
    );
  }
}
