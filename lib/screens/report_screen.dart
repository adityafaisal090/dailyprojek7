import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../providers/transaction_provider.dart';
import '../utils/formatters.dart';
import '../widgets/summary_card.dart';

class ReportScreen extends StatefulWidget {
  const ReportScreen({super.key});

  @override
  State<ReportScreen> createState() => _ReportScreenState();
}

class _ReportScreenState extends State<ReportScreen> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<TransactionProvider>().refreshTodaySummary();
    });
  }

  @override
  Widget build(BuildContext context) {
    final tx = context.watch<TransactionProvider>();

    return Scaffold(
      appBar: AppBar(title: const Text('Laporan Harian')),
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.all(16),
          children: [
            const Text(
              'Ringkasan Hari Ini',
              style: TextStyle(fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 8),
            SummaryCard(
              title: 'Total transaksi',
              value: tx.todayCount.toString(),
              icon: Icons.receipt,
            ),
            SummaryCard(
              title: 'Total penjualan',
              value: formatRupiah(tx.todayRevenue),
              icon: Icons.payments,
            ),
            const SizedBox(height: 8),
            const Text(
              'Catatan: laporan ini menghitung total penjualan untuk tanggal hari ini berdasarkan data transaksi yang tersimpan di perangkat.',
              style: TextStyle(color: Colors.black54),
            ),
          ],
        ),
      ),
    );
  }
}
