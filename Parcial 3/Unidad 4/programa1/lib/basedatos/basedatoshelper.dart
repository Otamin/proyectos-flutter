import 'package:path/path.dart';
import 'package:sqflite/sqflite.dart';

class Basedatoshelper {
  static final Basedatoshelper _instance = Basedatoshelper._internal();
  factory Basedatoshelper() => _instance;

  Basedatoshelper._internal();
  Database? _dataBase;

  Future<Database> get database async {
    if (_dataBase != null) return _dataBase!;
    _dataBase = await _initDB();
    return _dataBase!;
  }

  Future<Database> _initDB() async {
    String path = join(await getDatabasesPath(), 'usuarios.db');
    return await openDatabase(
      path,
      version: 1,
      onCreate: (db, version) async {
        await db.execute('''
            Create table usuarios(
            id integer primary key  autoincrement,
            ususario text not null,
            password text not null)
          ''');
      },
    );
  }

  Future<int> insertar(String ususario, String password) async {
    final db = await database;
    return await db.insert('usuarios', {
      'usario': ususario,
      'password': password,
    });
  }
}
