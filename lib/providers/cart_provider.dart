import 'package:flutter/foundation.dart';

import '../models/cart_item.dart';
import '../models/product.dart';

class CartProvider extends ChangeNotifier {
  final Map<String, CartItem> _items = {};

  List<CartItem> get items => _items.values.toList()
    ..sort((a, b) => a.product.name.compareTo(b.product.name));

  bool get isEmpty => _items.isEmpty;

  int get total {
    var sum = 0;
    for (final item in _items.values) {
      sum += item.subtotal;
    }
    return sum;
  }

  // Return null jika sukses, atau pesan error jika gagal.
  String? addProduct(Product product) {
    if (product.stock <= 0) {
      return 'Stok habis';
    }

    final existing = _items[product.id];
    final nextQty = (existing?.quantity ?? 0) + 1;
    if (nextQty > product.stock) {
      return 'Qty melebihi stok';
    }

    _items[product.id] = CartItem(product: product, quantity: nextQty);
    notifyListeners();
    return null;
  }

  String? increment(String productId) {
    final existing = _items[productId];
    if (existing == null) return null;

    final nextQty = existing.quantity + 1;
    if (nextQty > existing.product.stock) {
      return 'Qty melebihi stok';
    }

    _items[productId] = existing.copyWith(quantity: nextQty);
    notifyListeners();
    return null;
  }

  void decrement(String productId) {
    final existing = _items[productId];
    if (existing == null) return;

    final nextQty = existing.quantity - 1;
    if (nextQty <= 0) {
      _items.remove(productId);
    } else {
      _items[productId] = existing.copyWith(quantity: nextQty);
    }
    notifyListeners();
  }

  void remove(String productId) {
    _items.remove(productId);
    notifyListeners();
  }

  void clear() {
    _items.clear();
    notifyListeners();
  }
}
