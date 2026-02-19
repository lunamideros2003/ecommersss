import 'package:sqflite/sqflite.dart';

import '../db/app_database.dart';
import '../models/cart_item.dart';

abstract class CartRepository {
  Future<List<CartItem>> getAll();
  Future<void> upsert(int productId, int quantity);
  Future<void> remove(int productId);
  Future<void> clear();
}

class SqliteCartRepository implements CartRepository {
  Future<Database> get _db async => AppDatabase.instance();

  @override
  Future<List<CartItem>> getAll() async {
    final db = await _db;
    final rows = await db.query('cart_items');
    return rows.map((e) => CartItem.fromMap(e)).toList();
  }

  @override
  Future<void> upsert(int productId, int quantity) async {
    final db = await _db;
    await db.insert('cart_items', {'product_id': productId, 'quantity': quantity}, conflictAlgorithm: ConflictAlgorithm.replace);
  }

  @override
  Future<void> remove(int productId) async {
    final db = await _db;
    await db.delete('cart_items', where: 'product_id = ?', whereArgs: [productId]);
  }

  @override
  Future<void> clear() async {
    final db = await _db;
    await db.delete('cart_items');
  }
}