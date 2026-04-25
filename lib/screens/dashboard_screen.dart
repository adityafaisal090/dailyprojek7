import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../app_routes.dart';
import '../providers/auth_provider.dart';
import '../providers/transaction_provider.dart';
import '../utils/formatters.dart';
import '../widgets/summary_card.dart';

class DashboardScreen extends StatefulWidget {
  const DashboardScreen({super.key});

  @override
  State<DashboardScreen> createState() => _DashboardScreenState();
}

class _DashboardScreenState extends State<DashboardScreen> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<TransactionProvider>()
        ..refreshTodaySummary()
        ..loadHistory();
    });
  }

  @override
  Widget build(BuildContext context) {
    final tx = context.watch<TransactionProvider>();

    return Scaffold(
      appBar: AppBar(
        title: const Text('Dashboard'),
        actions: [
          IconButton(
            tooltip: 'Logout',
            onPressed: () {
              context.read<AuthProvider>().logout();
              Navigator.of(context).pushNamedAndRemoveUntil(
                AppRoutes.login,
                (route) => false,
              );
            },
            icon: const Icon(Icons.logout),
          )
        ],
      ),
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.all(16),
          children: [
            SummaryCard(
              title: 'Total transaksi hari ini',
              value: tx.todayCount.toString(),
              icon: Icons.receipt_long,
            ),
            SummaryCard(
              title: 'Total pendapatan hari ini',
              value: formatRupiah(tx.todayRevenue),
              icon: Icons.payments,
            ),
            const SizedBox(height: 8),
            const Text(
              'Menu',
              style: TextStyle(fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 8),
            _MenuButton(
              title: 'Manajemen Produk',
              subtitle: 'Tambah, edit, hapus produk',
              icon: Icons.inventory_2,
              onTap: () => Navigator.of(context).pushNamed(AppRoutes.products),
            ),
            _MenuButton(
              title: 'Transaksi Kasir',
              subtitle: 'Pilih produk, bayar, simpan transaksi',
              icon: Icons.point_of_sale,
              onTap: () => Navigator.of(context).pushNamed(AppRoutes.cashier),
            ),
            _MenuButton(
              title: 'Riwayat Transaksi',
              subtitle: 'Lihat transaksi dan detailnya',
              icon: Icons.history,
              onTap: () => Navigator.of(context).pushNamed(AppRoutes.history),
            ),
            _MenuButton(
              title: 'Laporan (Harian)',
              subtitle: 'Total penjualan hari ini',
              icon: Icons.bar_chart,
              onTap: () => Navigator.of(context).pushNamed(AppRoutes.report),
            ),
          ],
        ),
      ),
    );
  }
}

class _MenuButton extends StatelessWidget {
  const _MenuButton({
    required this.title,
    required this.subtitle,
    required this.icon,
    required this.onTap,
  });

  final String title;
  final String subtitle;
  final IconData icon;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Card(
      child: ListTile(
        leading: Icon(icon),
        title: Text(title),
        subtitle: Text(subtitle),
        trailing: const Icon(Icons.chevron_right),
        onTap: onTap,
      ),
    );
  }
}
