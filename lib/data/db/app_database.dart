import 'dart:io';

import 'package:path/path.dart' as p;
import 'package:path_provider/path_provider.dart';
import 'package:sqflite/sqflite.dart' as sqflite;
import 'package:sqflite_common_ffi/sqflite_ffi.dart' as ffi;

class AppDatabase {
  static DatabaseFactory? _factory;
  static sqflite.Database? _db;

  static Future<sqflite.Database> instance() async {
    if (_db != null) return _db!;
    if (_factory == null) {
      if (Platform.isWindows || Platform.isLinux) {
        ffi.sqfliteFfiInit();
        _factory = ffi.databaseFactoryFfi;
      } else {
        _factory = sqflite.databaseFactory;
      }
    }
    final dir = await getApplicationDocumentsDirectory();
    final path = p.join(dir.path, 'ecommerce.db');
    _db = await _factory!.openDatabase(path, options: sqflite.OpenDatabaseOptions(version: 1, onCreate: (db, version) async {
      await db.execute('CREATE TABLE cart_items(product_id INTEGER PRIMARY KEY, quantity INTEGER NOT NULL)');
    }));
    return _db!;
  }
}

typedef DatabaseFactory = sqflite.DatabaseFactory;