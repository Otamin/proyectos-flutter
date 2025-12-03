import 'dart:nativewrappers/_internal/vm/lib/math_patch.dart' hide Random;
import 'dart:math';
import 'package:flutter/material.dart';
import 'package:examen/widget/pagina2.dart';

class Pagina1 extends StatefulWidget {
  const Pagina1({super.key});
  @override
  State<StatefulWidget> createState() {
    // TODO: implement createState
    return Base();
  }
}

class Base extends State<Pagina1> {
  final _llave = GlobalKey<FormState>(); //Permite la validacion
  final TextEditingController nombre = TextEditingController();
  final TextEditingController correo = TextEditingController();
  final TextEditingController telefono = TextEditingController();
  final TextEditingController sexo = TextEditingController();

  String? _validarNombre(String? value) {
    if (value == null || value.isEmpty) {
      return 'Escribe un nombre';
    }
    final exp = RegExp(r'^[a-zA-Z ]*$');
    if (!exp.hasMatch(value)) {
      return 'Ingresa solo letras';
    }
    return null;
  }

  String? vCorreo(String? value) {
    if (value == null || value.isEmpty) {
      return 'Escribe el correo electronico';
    }
    final exp = RegExp(r'^[@]*$');
    if (!exp.hasMatch(value)) {
      return 'Está mal';
    }
  }

  String? _validarTelefono(String? value) {
    if (value == null || value.isEmpty) {
      return 'Escribe un Telefono';
    }
    if (!(value.length == 10)) {
      return 'El telefono debe ser 10 digitos';
    }
    final exp = RegExp(r'^[0-9]*$');
    if (!exp.hasMatch(value)) {
      return 'Ingresa solo numeros';
    }
    return null;
  }

  String? vSexo(String? value) {
    if (value == null || value.isEmpty) {
      return 'Escribe tu sexooo';
    }
  }

  void validar() {
    if (_llave.currentState?.validate() ?? false) {
      String non = nombre.text;
      String corr = correo.text;
      String tel = telefono.text;
      String sex = sexo.text;
      String datos = "$non - $corr - $tel - $sex";
      int t = int.tryParse(telefono.text) ?? 0;
      int numero = Random().nextInt(10 - 200);
      if (non.isNotEmpty) {
        final String clave =
            numero.toString() + non.substring(0, 2).toUpperCase();
        nombre.clear();
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    // TODO: implement build
    return Scaffold(
      appBar: AppBar(
        title: Text('Registro de usuarios'),
        backgroundColor: Colors.lime,
      ),
      body: Form(
        key: _llave,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Card(
              elevation: 50,
              child: Padding(
                padding: const EdgeInsets.all(50.0),
                child: Column(
                  children: [
                    TextFormField(
                      controller: nombre,
                      decoration: InputDecoration(labelText: 'Nombre'),
                      validator: _validarNombre,
                    ),
                    TextFormField(
                      controller: correo,
                      decoration: InputDecoration(labelText: 'Correo'),
                      validator: vCorreo,
                    ),
                    TextFormField(
                      controller: telefono,
                      decoration: InputDecoration(labelText: 'Telefono'),
                      validator: _validarTelefono,
                    ),
                    TextFormField(
                      controller: sexo,
                      decoration: InputDecoration(labelText: 'Genero'),
                      validator: vSexo,
                    ),
                    ElevatedButton(onPressed: validar, child: Text("Aceptar")),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
