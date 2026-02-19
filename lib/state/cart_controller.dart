import 'package:flutter/foundation.dart';

import '../data/models/cart_item.dart';
import '../data/models/product.dart';
import '../data/repositories/cart_repository.dart';

class CartController extends ChangeNotifier {
  final CartRepository _repo;
  final Map<int, CartItem> _items = {};

  CartController(this._repo);

  Future<void> load() async {
    final rows = await _repo.getAll();
    _items
      ..clear()
      ..addEntries(rows.map((e) => MapEntry(e.productId, e)));
    notifyListeners();
  }

  List<CartItem> get items => _items.values.toList()..sort((a, b) => a.productId.compareTo(b.productId));

  int get count => _items.values.fold(0, (s, e) => s + e.quantity);

  double total() {
    double sum = 0;
    for (final e in _items.values) {
      final p = ProductsCatalog.byId(e.productId);
      sum += p.price * e.quantity;
    }
    return sum;
  }

  Future<void> add(Product product) async {
    final current = _items[product.id]?.quantity ?? 0;
    final next = current + 1;
    _items[product.id] = CartItem(productId: product.id, quantity: next);
    await _repo.upsert(product.id, next);
    notifyListeners();
  }

  Future<void> decrement(Product product) async {
    final current = _items[product.id]?.quantity ?? 0;
    if (current <= 1) {
      _items.remove(product.id);
      await _repo.remove(product.id);
    } else {
      final next = current - 1;
      _items[product.id] = CartItem(productId: product.id, quantity: next);
      await _repo.upsert(product.id, next);
    }
    notifyListeners();
  }

  Future<void> clear() async {
    _items.clear();
    await _repo.clear();
    notifyListeners();
  }
}