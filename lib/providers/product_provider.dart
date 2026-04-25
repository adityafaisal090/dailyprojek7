import 'package:flutter/foundation.dart';

import '../models/product.dart';
import '../services/product_service.dart';

class ProductProvider extends ChangeNotifier {
  ProductProvider(this._service);

  final ProductService _service;

  List<Product> _products = const [];
  List<Product> get products => _products;

  void load() {
    _products = _service.getAll();
    notifyListeners();
  }

  Future<void> add({
    required String name,
    required int price,
    required int stock,
  }) async {
    final now = DateTime.now();
    final product = Product(
      id: now.microsecondsSinceEpoch.toString(),
      name: name.trim(),
      price: price,
      stock: stock,
      createdAt: now,
      updatedAt: now,
    );

    await _service.upsert(product);
    load();
  }

  Future<void> update(Product product) async {
    await _service.upsert(product);
    load();
  }

  Future<void> delete(String id) async {
    await _service.delete(id);
    load();
  }

  Product? getById(String id) => _service.getById(id);
}
