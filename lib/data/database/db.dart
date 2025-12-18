import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';

class DBProvider {
  DBProvider._();

  static final DBProvider db = DBProvider._();

  static Database _database;

  Future<Database> get database async {
    if (_database != null) {
      return _database;
    }

    _database = await initDB();
    return _database;
  }

  initDB() async {
    return await openDatabase(join(await getDatabasesPath(), 'mi_pichanga.db'),
        onCreate: (db, version) async {
      await db.execute('''
          CREATE TABLE users(
              id INTEGER PRIMARY KEY,
              code TEXT,
              password TEXT,
              email TEXT,
              name TEXT,
              last_name TEXT,
              phone TEXT,
              document_number TEXT,
              document_type INTEGER,
              id_customer INTEGER,
              gender TEXT,
              born_date INTEGER,
              social_name TEXT)
        ''');
      await db.execute('''
           CREATE TABLE info(
              affiliate TEXT,
              cancel TEXT,
              contact TEXT,
              politic TEXT,
              terms TEXT)
      ''');
    }, version: 1);
  }
}
