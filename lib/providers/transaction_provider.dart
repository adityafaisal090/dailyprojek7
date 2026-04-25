import 'package:flutter/foundation.dart';

import '../models/cart_item.dart';
import '../models/pos_transaction.dart';
import '../models/transaction_item.dart';
import '../services/product_service.dart';
import '../services/transaction_service.dart';

class TransactionProvider extends ChangeNotifier {
  TransactionProvider(this._txService, this._productService);

  final TransactionService _txService;
  final ProductService _productService;

  List<PosTransaction> _transactions = const [];
  List<PosTransaction> get transactions => _transactions;

  int _todayCount = 0;
  int _todayRevenue = 0;

  int get todayCount => _todayCount;
  int get todayRevenue => _todayRevenue;

  void loadHistory() {
    _transactions = _txService.getAll();
    notifyListeners();
  }

  void refreshTodaySummary() {
    final summary = _txService.summaryForDate(DateTime.now());
    _todayCount = summary.count;
    _todayRevenue = summary.revenue;
    notifyListeners();
  }

  // Return (ok, message, tx)
  Future<({bool ok, String message, PosTransaction? tx})> checkout({
    required List<CartItem> cartItems,
    required int paid,
  }) async {
    if (cartItems.isEmpty) {
      return (ok: false, message: 'Keranjang masih kosong', tx: null);
    }

    var total = 0;
    for (final c in cartItems) {
      total += c.subtotal;
    }

    if (paid < total) {
      return (ok: false, message: 'Uang bayar kurang', tx: null);
    }

    // Validasi stok terbaru dari Hive.
    for (final c in cartItems) {
      final p = _productService.getById(c.product.id);
      if (p == null) {
        return (ok: false, message: 'Produk tidak ditemukan', tx: null);
      }
      if (c.quantity > p.stock) {
        return (ok: false, message: 'Stok ${p.name} tidak cukup', tx: null);
      }
    }

    final now = DateTime.now();
    final items = cartItems
        .map(
          (c) => TransactionItem(
            productId: c.product.id,
            name: c.product.name,
            price: c.product.price,
            quantity: c.quantity,
          ),
        )
        .toList();

    final tx = PosTransaction(
      id: now.microsecondsSinceEpoch.toString(),
      createdAt: now,
      items: items,
      total: total,
      paid: paid,
      change: paid - total,
    );

    await _txService.add(tx);

    // Kurangi stok.
    for (final c in cartItems) {
      await _productService.decreaseStock(c.product.id, c.quantity);
    }

    // Refresh data.
    loadHistory();
    refreshTodaySummary();

    return (ok: true, message: 'Transaksi berhasil disimpan', tx: tx);
  }
}
