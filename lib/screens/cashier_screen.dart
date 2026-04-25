import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../providers/cart_provider.dart';
import '../providers/product_provider.dart';
import '../providers/transaction_provider.dart';
import '../utils/formatters.dart';
import '../utils/validators.dart';
import '../widgets/empty_state.dart';

class CashierScreen extends StatefulWidget {
  const CashierScreen({super.key});

  @override
  State<CashierScreen> createState() => _CashierScreenState();
}

class _CashierScreenState extends State<CashierScreen> {
  final _payC = TextEditingController();

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<ProductProvider>().load();
    });
  }

  @override
  void dispose() {
    _payC.dispose();
    super.dispose();
  }

  int _paidAmount() => tryParseInt(_payC.text) ?? 0;

  int _change(int total) {
    final paid = _paidAmount();
    return paid - total;
  }

  Future<void> _checkout() async {
    final cart = context.read<CartProvider>();
    final txProvider = context.read<TransactionProvider>();

    final paid = tryParseInt(_payC.text);
    if (paid == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Jumlah bayar harus angka')),
      );
      return;
    }

    final result = await txProvider.checkout(cartItems: cart.items, paid: paid);
    if (!mounted) return;

    if (!result.ok) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(result.message)),
      );
      return;
    }

    cart.clear();
    _payC.clear();
    context.read<ProductProvider>().load();

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(result.message)),
    );
  }

  @override
  Widget build(BuildContext context) {
    final products = context.watch<ProductProvider>().products;
    final cart = context.watch<CartProvider>();

    return Scaffold(
      appBar: AppBar(title: const Text('Transaksi Kasir')),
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
                    const Text(
                      'Keranjang',
                      style: TextStyle(fontWeight: FontWeight.bold),
                    ),
                    const SizedBox(height: 8),
                    if (cart.isEmpty)
                      const Text('Keranjang masih kosong')
                    else
                      Column(
                        children: cart.items.map((c) {
                          return ListTile(
                            contentPadding: EdgeInsets.zero,
                            title: Text(c.product.name),
                            subtitle: Text(
                              '${formatRupiah(c.product.price)} x ${c.quantity} = ${formatRupiah(c.subtotal)}',
                            ),
                            trailing: Wrap(
                              spacing: 4,
                              children: [
                                IconButton(
                                  tooltip: 'Kurangi',
                                  onPressed: () =>
                                      context.read<CartProvider>().decrement(
                                            c.product.id,
                                          ),
                                  icon: const Icon(Icons.remove_circle_outline),
                                ),
                                IconButton(
                                  tooltip: 'Tambah',
                                  onPressed: () {
                                    final msg = context
                                        .read<CartProvider>()
                                        .increment(c.product.id);
                                    if (msg != null) {
                                      ScaffoldMessenger.of(context).showSnackBar(
                                        SnackBar(content: Text(msg)),
                                      );
                                    }
                                  },
                                  icon: const Icon(Icons.add_circle_outline),
                                ),
                                IconButton(
                                  tooltip: 'Hapus item',
                                  onPressed: () =>
                                      context.read<CartProvider>().remove(
                                            c.product.id,
                                          ),
                                  icon: const Icon(Icons.delete_outline),
                                ),
                              ],
                            ),
                          );
                        }).toList(),
                      ),
                    const Divider(height: 24),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        const Text('Total'),
                        Text(
                          formatRupiah(cart.total),
                          style: const TextStyle(fontWeight: FontWeight.bold),
                        ),
                      ],
                    ),
                    const SizedBox(height: 12),
                    TextField(
                      controller: _payC,
                      keyboardType: TextInputType.number,
                      decoration: const InputDecoration(
                        labelText: 'Jumlah bayar (Rp)',
                        border: OutlineInputBorder(),
                      ),
                      onChanged: (_) => setState(() {}),
                    ),
                    const SizedBox(height: 12),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        const Text('Kembalian'),
                        Text(
                          cart.total == 0
                              ? formatRupiah(0)
                              : formatRupiah(
                                  _change(cart.total) < 0 ? 0 : _change(cart.total),
                                ),
                          style: const TextStyle(fontWeight: FontWeight.bold),
                        ),
                      ],
                    ),
                    const SizedBox(height: 12),
                    SizedBox(
                      width: double.infinity,
                      height: 48,
                      child: FilledButton(
                        onPressed: cart.isEmpty ? null : _checkout,
                        child: const Text('Simpan Transaksi'),
                      ),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 12),
            const Text(
              'Daftar Produk',
              style: TextStyle(fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 8),
            if (products.isEmpty)
              const EmptyState(
                title: 'Belum ada produk',
                subtitle: 'Tambah produk dulu di menu Manajemen Produk.',
              )
            else
              ...products.map((p) {
                return Card(
                  child: ListTile(
                    title: Text(p.name),
                    subtitle: Text('${formatRupiah(p.price)} • Stok: ${p.stock}'),
                    trailing: FilledButton(
                      onPressed: p.stock <= 0
                          ? null
                          : () {
                              final msg =
                                  context.read<CartProvider>().addProduct(p);
                              if (msg != null) {
                                ScaffoldMessenger.of(context).showSnackBar(
                                  SnackBar(content: Text(msg)),
                                );
                              }
                            },
                      child: const Text('Tambah'),
                    ),
                  ),
                );
              }),
          ],
        ),
      ),
    );
  }
}
