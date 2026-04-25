import 'package:hive/hive.dart';

import 'transaction_item.dart';

class PosTransaction {
  PosTransaction({
    required this.id,
    required this.createdAt,
    required this.items,
    required this.total,
    required this.paid,
    required this.change,
  });

  final String id;
  final DateTime createdAt;
  final List<TransactionItem> items;
  final int total;
  final int paid;
  final int change;
}

class PosTransactionAdapter extends TypeAdapter<PosTransaction> {
  @override
  final int typeId = 3;

  @override
  PosTransaction read(BinaryReader reader) {
    final id = reader.readString();
    final createdAt = DateTime.fromMillisecondsSinceEpoch(reader.readInt());
    final itemsCount = reader.readInt();
    final items = <TransactionItem>[];
    for (var i = 0; i < itemsCount; i++) {
      items.add(reader.read() as TransactionItem);
    }
    final total = reader.readInt();
    final paid = reader.readInt();
    final change = reader.readInt();

    return PosTransaction(
      id: id,
      createdAt: createdAt,
      items: items,
      total: total,
      paid: paid,
      change: change,
    );
  }

  @override
  void write(BinaryWriter writer, PosTransaction obj) {
    writer.writeString(obj.id);
    writer.writeInt(obj.createdAt.millisecondsSinceEpoch);

    writer.writeInt(obj.items.length);
    for (final item in obj.items) {
      writer.write(item);
    }

    writer.writeInt(obj.total);
    writer.writeInt(obj.paid);
    writer.writeInt(obj.change);
  }
}
