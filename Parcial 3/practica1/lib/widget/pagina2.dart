import 'package:flutter/material.dart';
import 'package:practica1/widget/pagina3.dart';

class Pagina2 extends StatefulWidget {
  const Pagina2({super.key});

  @override
  State<StatefulWidget> createState() {
    return Datos();
  }
}

class Datos extends State<Pagina2> {
  final _llave = GlobalKey<FormState>(); //Permite la validacion
  final TextEditingController nombre = TextEditingController();
  final TextEditingController apellidos = TextEditingController();

  void validar() {
    String non = nombre.text;
    String ape = apellidos.text; // Obtiene los valores de los datos
    String cadena = "$non - $ape"; //Los junta en una cadena
    if (_llave.currentState?.validate() ?? false) {
      Navigator.push(
        context,
        MaterialPageRoute(builder: (context) => Pagina3(cadena: cadena)),
        //si es valido lo manda a la pagina 3 junto con la cadena
      );
    } else {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text("Error"))); //Manda mensaje de error
    }
  }

  String? vNombre(String? value) {
    if (value == null || value.isEmpty) {
      //valida si el campo está vacio que escriba algo grrr
      return 'Escribe el nombre';
    }

    String letra = value[0];
    if (letra == value[0].toUpperCase()) {
      //value[0] valida si la primera letra es mayuscula
      final nom = RegExp(r'^[a-z]+$'); //valida si son minusculas
      String letras = value.substring(1, value.length);
      //toma una "subcadena" del texto, empezando desde el índice 1 (la segunda letra) hasta el final.
      print(letras);
      if (!nom.hasMatch(letras)) {
        //hasMatch es un método que revisa si la cadena letras cumple con el patrón de la expresión regular.
        return 'Error solo minusculas';
      }
    } else {
      return 'la primer letra debe ser mayuscula';
    }
  }

  String? vApellidos(String? value) {
    if (value == null || value.isEmpty) {
      return 'Escribe un nombre';
    }
    final nom = RegExp(r'^[a-z]+$');
    if (!nom.hasMatch(value)) {
      return 'Error solo minusculas';
    }
  }

  @override
  Widget build(BuildContext context) {
    // TODO: implement build
    return Scaffold(
      appBar: AppBar(title: Text('Practica1'), backgroundColor: Colors.lime),
      body: Form(
        key: _llave,
        child: Column(
          children: [
            Expanded(
              flex: 3,
              child: Card(
                elevation: 50,
                child: Padding(
                  padding: const EdgeInsets.all(20.0),
                  child: Column(
                    children: [
                      TextFormField(
                        controller: nombre,
                        decoration: InputDecoration(labelText: 'Nombre'),
                        validator: vNombre,
                      ),
                      TextFormField(
                        controller: apellidos,
                        decoration: InputDecoration(labelText: 'Apellidos'),
                        validator: vApellidos,
                      ),
                    ],
                  ),
                ),
              ),
            ),
            Expanded(
              flex: 1,
              child: Container(
                color: Colors.lightGreenAccent,
                child: Padding(
                  padding: const EdgeInsets.only(top: 10, bottom: 20),
                  child: SizedBox(
                    width: double.infinity,
                    child: ElevatedButton(
                      onPressed: validar,
                      child: Text('Aceptar'),
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
