

import 'package:flutter/material.dart';

class Detalles extends StatefulWidget{
  final String clave;
  final String nombre;
  final String correo;
  const Detalles({
    super.key,
    required this.clave,
    required this.nombre,
    required this.correo
    });

  @override
  State<StatefulWidget> createState() {
    return Clase();
  }
}
class Clase extends State<Detalles>{
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Detaller'),
        backgroundColor: Colors.teal,
      ),
      body: Center(
        child: Padding(
          padding: EdgeInsets.all(15),
          child: Card(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Text('${widget.clave}',style: TextStyle(
                  fontSize: 15,
                ),
                ),
                Text('${widget.nombre}',style: TextStyle(
                  fontSize: 15,
                ),
                ),
                Text('${widget.correo}',style: TextStyle(
                  fontSize: 15,
                ),
                ),
                CircleAvatar(
                  radius: 40,
                  backgroundImage: NetworkImage('https://media.tenor.com/_MzV95YcWaoAAAAM/tails-dancing.gif'),
                  onBackgroundImageError: (_, __) => Icon(Icons.error),
                ),
              ],
            ),
          ),
          ),
      ),
    );
  }

}