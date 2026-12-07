import 'package:flutter/material.dart';
import '../tokens/design_tokens.dart';
import '../widgets/cards.dart';
import '../../data/models/dummy_data.dart';

/// Halaman MANAJEMEN STOK (daftar produk + stok).
class StockScreen extends StatelessWidget {
  static const String routeName = '/stock';

  const StockScreen({super.key});

  @override
  Widget build(BuildContext context) {
    // ignore: unused_local_variable
    final lowStock = kAllProducts.where((p) => p.stock < 20).length;

    return Scaffold(
      appBar: AppBar(
        backgroundColor: DesignTokens.background,
        elevation: 0,
        title: Text('Manajemen Stok', style: DesignTokens.titleMedium),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios_new),
          onPressed: () => Navigator.of(context).pop(),
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.add_circle_outline),
            onPressed: () {
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text('Menu "Tambah Barang" akan dibuka')),
              );
            },
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: EdgeInsets.all(DesignTokens.spaceMd),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildStatsRow(),
            const SizedBox(height: DesignTokens.spaceLg),
            Text(
              'Daftar Produk',
              style: DesignTokens.titleMedium,
            ),
            const SizedBox(height: DesignTokens.spaceSm),
            if (kAllProducts.isEmpty)
              _buildEmptyState()
            else
              ...kAllProducts.map((p) => ProductCard(
                    key: ValueKey(p.id),
                    name: p.name,
                    category: p.category,
                    price: p.price,
                    stock: p.stock,
                    showStock: true,
                  )),
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(content: Text('Menu "Tambah Barang Baru" akan dibuka')),
          );
        },
        child: const Icon(Icons.add),
      ),
    );
  }

  Widget _buildStatsRow() {
    final total = kAllProducts.fold(0, (s, p) => s + p.stock);
    final low = kAllProducts.where((p) => p.stock < 20).length;

    return Row(
      children: [
        Expanded(
          child: _buildStatChip(
            label: 'Total Produk',
            value: kAllProducts.length.toString(),
            color: DesignTokens.primary,
          ),
        ),
        const SizedBox(width: DesignTokens.spaceMd),
        Expanded(
          child: _buildStatChip(
            label: 'Total Stok',
            value: total.toString(),
            color: DesignTokens.info,
          ),
        ),
        const SizedBox(width: DesignTokens.spaceMd),
        Expanded(
          child: _buildStatChip(
            label: 'Stok Menipis',
            value: low.toString(),
            color: DesignTokens.warning,
          ),
        ),
      ],
    );
  }

  Widget _buildStatChip({required String label, required String value, required Color color}) {
    return Container(
      padding: EdgeInsets.all(DesignTokens.spaceMd),
      decoration: BoxDecoration(
        color: DesignTokens.surface,
        borderRadius: BorderRadius.circular(DesignTokens.radiusMd),
        border: Border.all(color: DesignTokens.divider),
      ),
      child: Column(
        children: [
          Text(
            value,
            style: TextStyle(fontSize: 20, fontWeight: FontWeight.w700, color: color),
          ),
          const SizedBox(height: DesignTokens.spaceXs),
          Text(
            label,
            style: DesignTokens.bodySmall.copyWith(color: DesignTokens.textSecondary),
          ),
        ],
      ),
    );
  }

  Widget _buildEmptyState() {
    return Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(Icons.inventory_2_outlined, size: 48, color: DesignTokens.textAssistive),
          const SizedBox(height: DesignTokens.spaceSm),
          Text('Belum ada produk', style: DesignTokens.bodyMedium.copyWith(color: DesignTokens.textSecondary)),
          const SizedBox(height: DesignTokens.spaceXs),
          Text('Tambahkan produk baru untuk mulai mencatat stok.',
              style: DesignTokens.bodySmall.copyWith(color: DesignTokens.textAssistive)),
        ],
      ),
    );
  }
}
