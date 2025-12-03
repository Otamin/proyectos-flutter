import 'package:flutter/material.dart';

class Pagina3 extends StatefulWidget {
  final String cadena; //Recibe la cadena "Nombre - Apellidos" como parámetro.

  const Pagina3({super.key, required this.cadena});
  //required this.cadena indica que el parámetro cadena es obligatorio al crear una instancia de Pagina3.

  @override
  State<StatefulWidget> createState() {
    // TODO: implement createState
    return Clases();
  }
}

// card es solo para darle estilo, puedes usar el card DENTRO de un form
class Item {
  final String descripcion;
  final String titulo;
  Item(this.titulo, this.descripcion);
} //Crea una lista de elementos que se van a mostrar

class Clases extends State<Pagina3> {
  List<Item> items = [
    Item('titulo', 'descripcion'),
  ]; //elementos a agregar en la lista

  void agregar() {
    setState(() {
      int indexLista = items.length + 1;
      items.add(Item('titulo $indexLista', 'descripcion $indexLista'));
    }); //añade elementos a la lista
  }

  String a = "";
  String p1 = ""; //estas variables se guardan para nombre y apellido
  @override
  void initState() {
    //Inicializa las variables separando la cadena recibida.
    super.initState();
    int p = widget.cadena.indexOf(
      " - ",
    ); //Busca la posición (índice) donde aparece " - " en la cadena recibida.
    a = widget.cadena.substring(0, p);
    //Toma la subcadena desde el inicio (índice 0) hasta el índice p (sin incluirlo).
    p1 = widget.cadena.substring(p + 1);
    //Toma la subcadena desde el carácter después de " - " (por eso p + 1) hasta el final.
  }

  @override
  Widget build(BuildContext context) {
    // TODO: implement build
    return Scaffold(
      appBar: AppBar(
        title: Column(
          children: [
            Text("${a}", style: TextStyle(color: Colors.white)),
            Text("${p1}", style: TextStyle(color: Colors.white)),
          ],
        ),
        backgroundColor: Colors.blue,
      ),
      body: ListView.builder(
        //El widget ListView.builder crea una lista desplazable (scrollable) de widgets.
        itemCount: items
            .length, //indica cuántos elementos tendrá la lista. items.length es el número total de elementos que se mostrará
        itemBuilder: (context, index) => Card(
          child: ListTile(
            //Dentro de la tarjeta, se usa un ListTile, que es un diseño estándar para listas en Flutter.
            leading: Icon(Icons.ac_unit),
            title: Text(items[index].titulo),
            subtitle: Text(items[index].descripcion),
          ),
        ),
      ),
      floatingActionButton: FloatingActionButton(
        //FloatingActionButton: Botón para agregar elementos.
        onPressed: agregar,
        child: Icon(Icons.add),
      ),
    );
  }
}
