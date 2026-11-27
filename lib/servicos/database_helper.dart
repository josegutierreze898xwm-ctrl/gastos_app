import 'dart:async';
import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';

class DatabaseHelper {
  static final DatabaseHelper instance = DatabaseHelper._init();
  static Database? _database;
   
  DatabaseHelper._init();

  Future<Database> get database async{
    if(_database != null) return _database!;

    _database = await _initDB('basedetadosgds.db');
    return _database!;
  }

Future _createDB(Database db, int version)async{
  await db.execute('''
CREATE TABLE IF NOT EXISTS gastos(
gasto_id INTEGER PRIMARY  KEY AUTOINCREMENT,
descripcion TEXT NOT NULL,
monto REAL NOT NULL,
categoria TEXT NOT NULL,
fecha TEXT NOT NULL
);
''');
}

Future <Database> _initDB(String filePath) async{
  final dbPath = await getDatabasesPath();
  final path = join(dbPath, filePath);

  return await openDatabase(
    path,
    version: 1,
    onCreate: _createDB,
  );
}
Future<int> insertarGasto (Map<String, dynamic> row)async{
  final db= await instance.database;
  return await db.insert('gastos', row);
}


//una funcion que busca en la tabla de gastos todos los registros y los contabiliza
//si la tabla de gastos tiene 10 registros devlvera el # 10
//30 registros = 30
Future<int> obtenerTotalRegistros() async {
  final db= await instance.database;
  final resultado = await db.rawQuery('SELECT COUNT(*) FROM gastos');
  return Sqflite.firstIntValue(resultado)??0;
}


Future<void> close()async{
  final db = await instance.database;
  db.close();
}}
