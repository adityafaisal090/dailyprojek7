import 'package:hive/hive.dart';

class TransactionItem {
  TransactionItem({
    required this.productId,
    required this.name,
    required this.price,
    required this.quantity,
  });

  final String productId;
  final String name;
  final int price; // harga pada saat transaksi
  final int quantity;

  int get subtotal => price * quantity;
}

class TransactionItemAdapter extends TypeAdapter<TransactionItem> {
  @override
  final int typeId = 2;

  @override
  TransactionItem read(BinaryReader reader) {
    final productId = reader.readString();
    final name = reader.readString();
    final price = reader.readInt();
    final quantity = reader.readInt();

    return TransactionItem(
      productId: productId,
      name: name,
      price: price,
      quantity: quantity,
    );
  }

  @override
  void write(BinaryWriter writer, TransactionItem obj) {
    writer.writeString(obj.productId);
    writer.writeString(obj.name);
    writer.writeInt(obj.price);
    writer.writeInt(obj.quantity);
  }
}
