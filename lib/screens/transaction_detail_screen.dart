import 'package:flutter/material.dart';

import '../models/pos_transaction.dart';
import '../utils/formatters.dart';

class TransactionDetailScreen extends StatelessWidget {
  const TransactionDetailScreen({super.key, required this.transaction});

  final PosTransaction transaction;

  @override
  Widget build(BuildContext context) {
    final tx = transaction;

    return Scaffold(
      appBar: AppBar(title: const Text('Detail Transaksi')),
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.all(16),
          children: [
            Card(
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('Waktu: ${formatDateTime(tx.createdAt)}'),
                    const SizedBox(height: 4),
                    Text('ID: ${tx.id}'),
                    const Divider(height: 24),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        const Text('Total'),
                        Text(
                          formatRupiah(tx.total),
                          style: const TextStyle(fontWeight: FontWeight.bold),
                        ),
                      ],
                    ),
                    const SizedBox(height: 4),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        const Text('Bayar'),
                        Text(formatRupiah(tx.paid)),
                      ],
                    ),
                    const SizedBox(height: 4),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        const Text('Kembalian'),
                        Text(formatRupiah(tx.change)),
                      ],
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 12),
            const Text(
              'Item',
              style: TextStyle(fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 8),
            ...tx.items.map((i) {
              return Card(
                child: ListTile(
                  title: Text(i.name),
                  subtitle: Text(
                    '${formatRupiah(i.price)} x ${i.quantity}',
                  ),
                  trailing: Text(formatRupiah(i.subtotal)),
                ),
              );
            }),
          ],
        ),
      ),
    );
  }
}
