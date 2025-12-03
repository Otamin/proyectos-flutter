import 'package:flutter/material.dart';

class PaginaRegistroVehiculo extends StatefulWidget {
  const PaginaRegistroVehiculo({super.key});
  @override
  State<StatefulWidget> createState() {
    return Clase();
  }
}

class Clase extends State<PaginaRegistroVehiculo> {
  final TextEditingController ma = TextEditingController();
  final TextEditingController mo = TextEditingController();
  final TextEditingController cod = TextEditingController();

  String? _modelo(String value) {
    String modelo = mo.text;
    final exp = RegExp(r'^[a-z]*$');
    if (!exp.hasMatch(value)) {
      return 'Ingresa solo letras minusculas';
    }
    return null;
  }

  String? _marca(String value) {
    String marca = ma.text;
    if 
      return 'Ingresa solo letras';
    }
    return null;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Registrar Vehículo")),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Card(
          elevation: 4,
          child: Padding(
            padding: const EdgeInsets.all(20),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  "Datos del Vehículo",
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                ),
                SizedBox(height: 20),
                TextField(
                  controller: ma,
                  decoration: InputDecoration(
                    labelText: "Marca",
                    border: OutlineInputBorder(),
                  ),
                ),
                SizedBox(height: 15),
                TextField(
                  controller: mo,
                  decoration: InputDecoration(
                    labelText: "Modelo",
                    border: OutlineInputBorder(),
                  ),
                ),
                SizedBox(height: 15),
                TextField(
                  controller: cod,
                  keyboardType: TextInputType.number,
                  decoration: InputDecoration(
                    labelText: "Precio",
                    border: OutlineInputBorder(),
                  ),
                ),
                SizedBox(height: 20),
                ElevatedButton(
                  onPressed: () {},
                  child: Text("Guardar Vehículo"),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
