import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../models/pos_transaction.dart';
import '../providers/transaction_provider.dart';
import '../utils/formatters.dart';
import '../widgets/empty_state.dart';
import 'transaction_detail_screen.dart';

class HistoryScreen extends StatefulWidget {
  const HistoryScreen({super.key});

  @override
  State<HistoryScreen> createState() => _HistoryScreenState();
}

class _HistoryScreenState extends State<HistoryScreen> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<TransactionProvider>().loadHistory();
    });
  }

  void _openDetail(PosTransaction tx) {
    Navigator.of(context).push(
      MaterialPageRoute(
        builder: (_) => TransactionDetailScreen(transaction: tx),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final items = context.watch<TransactionProvider>().transactions;

    return Scaffold(
      appBar: AppBar(title: const Text('Riwayat Transaksi')),
      body: SafeArea(
        child: items.isEmpty
            ? const EmptyState(
                title: 'Belum ada transaksi',
                subtitle: 'Lakukan transaksi di menu Kasir.',
              )
            : ListView.separated(
                padding: const EdgeInsets.all(16),
                itemCount: items.length,
                separatorBuilder: (_, _) => const SizedBox(height: 8),
                itemBuilder: (context, index) {
                  final tx = items[index];
                  return Card(
                    child: ListTile(
                      title: Text(formatDateTime(tx.createdAt)),
                      subtitle: Text(
                        '${tx.items.length} item • Total: ${formatRupiah(tx.total)}',
                      ),
                      trailing: const Icon(Icons.chevron_right),
                      onTap: () => _openDetail(tx),
                    ),
                  );
                },
              ),
      ),
    );
  }
}
