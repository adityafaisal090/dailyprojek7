import 'package:hive_flutter/hive_flutter.dart';

import '../models/product.dart';
import '../models/transaction_item.dart';
import '../models/pos_transaction.dart';

class HiveService {
  static const productsBoxName = 'products';
  static const transactionsBoxName = 'transactions';

  static Future<void> init() async {
    await Hive.initFlutter();

    // Register adapter sekali saja.
    if (!Hive.isAdapterRegistered(ProductAdapter().typeId)) {
      Hive.registerAdapter(ProductAdapter());
    }
    if (!Hive.isAdapterRegistered(TransactionItemAdapter().typeId)) {
      Hive.registerAdapter(TransactionItemAdapter());
    }
    if (!Hive.isAdapterRegistered(PosTransactionAdapter().typeId)) {
      Hive.registerAdapter(PosTransactionAdapter());
    }

    await Hive.openBox<Product>(productsBoxName);
    await Hive.openBox<PosTransaction>(transactionsBoxName);
  }
}
