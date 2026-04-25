import 'package:hive/hive.dart';

import '../models/product.dart';
import 'hive_service.dart';

class ProductService {
  Box<Product> get _box => Hive.box<Product>(HiveService.productsBoxName);

  List<Product> getAll() {
    final items = _box.values.toList();
    items.sort((a, b) => b.updatedAt.compareTo(a.updatedAt));
    return items;
  }

  Product? getById(String id) => _box.get(id);

  Future<void> upsert(Product product) async {
    await _box.put(product.id, product);
  }

  Future<void> delete(String id) async {
    await _box.delete(id);
  }

  Future<void> decreaseStock(String productId, int qty) async {
    final p = _box.get(productId);
    if (p == null) return;

    final newStock = (p.stock - qty);
    await _box.put(
      productId,
      p.copyWith(
        stock: newStock < 0 ? 0 : newStock,
        updatedAt: DateTime.now(),
      ),
    );
  }
}
