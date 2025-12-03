import 'dart:nativewrappers/_internal/vm/lib/ffi_patch.dart';

import 'package:flutter/material.dart';

class Pagina2 extends StatefulWidget {
  final String datos;
  const Pagina2({super.key, required this.datos});
  @override
  State<StatefulWidget> createState() {
    // TODO: implement createState
    return Base();
  }
}

class Base extends State<Pagina2> {
  @override
  Widget build(BuildContext context) {
    // TODO: implement build
    return Scaffold(
      appBar: AppBar(
        title: Text("Mostrando datos"),
        backgroundColor: Colors.purple,
      ),
      body: Center(
        child: Padding(
          padding: EdgeInsets.all(15),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              ElevatedButton(
                onPressed: () {},
                child: Text('Aqui pondré la imagen creo'),
              ),
              SizedBox(width: 10),
              Text('${widget.datos}', style: TextStyle(fontSize: 15)),
            ],
          ),
        ),
      ),
    );
  }
}
