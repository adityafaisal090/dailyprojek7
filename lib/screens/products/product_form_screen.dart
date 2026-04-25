import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../models/product.dart';
import '../../providers/product_provider.dart';
import '../../utils/validators.dart';
import '../../widgets/app_text_field.dart';

class ProductFormScreen extends StatefulWidget {
  const ProductFormScreen({super.key, this.product});

  final Product? product;

  @override
  State<ProductFormScreen> createState() => _ProductFormScreenState();
}

class _ProductFormScreenState extends State<ProductFormScreen> {
  final _formKey = GlobalKey<FormState>();
  final _nameC = TextEditingController();
  final _priceC = TextEditingController();
  final _stockC = TextEditingController();

  @override
  void initState() {
    super.initState();
    final p = widget.product;
    if (p != null) {
      _nameC.text = p.name;
      _priceC.text = p.price.toString();
      _stockC.text = p.stock.toString();
    }
  }

  @override
  void dispose() {
    _nameC.dispose();
    _priceC.dispose();
    _stockC.dispose();
    super.dispose();
  }

  Future<void> _submit() async {
    if (!(_formKey.currentState?.validate() ?? false)) return;

    final name = _nameC.text.trim();
    final price = int.parse(_priceC.text.trim());
    final stock = int.parse(_stockC.text.trim());

    if (price < 0 || stock < 0) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Harga/Stok tidak boleh negatif')),
      );
      return;
    }

    final provider = context.read<ProductProvider>();
    final now = DateTime.now();

    if (widget.product == null) {
      await provider.add(name: name, price: price, stock: stock);
    } else {
      final old = widget.product!;
      await provider.update(
        old.copyWith(
          name: name,
          price: price,
          stock: stock,
          updatedAt: now,
        ),
      );
    }

    if (!mounted) return;
    Navigator.of(context).pop();
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(widget.product == null
            ? 'Produk berhasil ditambah'
            : 'Produk berhasil diupdate'),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final isEdit = widget.product != null;

    return Scaffold(
      appBar: AppBar(title: Text(isEdit ? 'Edit Produk' : 'Tambah Produk')),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Form(
            key: _formKey,
            child: Column(
              children: [
                AppTextField(
                  controller: _nameC,
                  label: 'Nama Produk',
                  validator: (v) => requiredTextValidator(v),
                ),
                const SizedBox(height: 12),
                AppTextField(
                  controller: _priceC,
                  label: 'Harga (Rp)',
                  keyboardType: TextInputType.number,
                  validator: (v) => requiredIntValidator(v),
                ),
                const SizedBox(height: 12),
                AppTextField(
                  controller: _stockC,
                  label: 'Stok',
                  keyboardType: TextInputType.number,
                  validator: (v) => requiredIntValidator(v),
                ),
                const SizedBox(height: 16),
                SizedBox(
                  width: double.infinity,
                  height: 48,
                  child: FilledButton(
                    onPressed: _submit,
                    child: Text(isEdit ? 'Simpan Perubahan' : 'Tambah Produk'),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
