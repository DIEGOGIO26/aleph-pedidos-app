import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';

class LocalDB {
  static Database? _db;

  static Future<Database> get database async {
    if (_db != null) return _db!;
    _db = await initDB();
    return _db!;
  }

  static Future<Database> initDB() async {
    final path = join(await getDatabasesPath(), 'pedidos.db');
    return openDatabase(
      path,
      version: 1,
      onCreate: (db, version) {
        db.execute('''
          CREATE TABLE pedidos(
            id INTEGER PRIMARY KEY AUTOINCREMENT,
            data TEXT
          )
        ''');
      },
    );
  }

  static Future<void> guardarPedidoOffline(String pedidoJson) async {
    final db = await database;
    await db.insert("pedidos", {"data": pedidoJson});
  }

  static Future<List<Map<String, dynamic>>> obtenerPedidos() async {
    final db = await database;
    return await db.query("pedidos");
  }

  static Future<void> limpiarPedidos() async {
    final db = await database;
    await db.delete("pedidos");
  }
}
