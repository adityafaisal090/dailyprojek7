import 'package:hive/hive.dart';

import '../models/pos_transaction.dart';
import '../utils/formatters.dart';
import 'hive_service.dart';

class TransactionService {
  Box<PosTransaction> get _box =>
      Hive.box<PosTransaction>(HiveService.transactionsBoxName);

  List<PosTransaction> getAll() {
    final items = _box.values.toList();
    items.sort((a, b) => b.createdAt.compareTo(a.createdAt));
    return items;
  }

  Future<void> add(PosTransaction tx) async {
    await _box.put(tx.id, tx);
  }

  ({int count, int revenue}) summaryForDate(DateTime date) {
    final target = dateOnly(date);
    var count = 0;
    var revenue = 0;

    for (final tx in _box.values) {
      if (dateOnly(tx.createdAt) == target) {
        count++;
        revenue += tx.total;
      }
    }

    return (count: count, revenue: revenue);
  }
}
