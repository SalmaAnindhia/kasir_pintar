import 'package:flutter/material.dart';

import '../tokens/design_tokens.dart';

/// Halaman PRODUK (katalog menu + varian + stok).
///
/// Kerangka: AppBar + placeholder tampilan katalog. Implementasi nanti
/// menghubungi ProdukRepository.
class ProdukScreen extends StatelessWidget {
  static const String routeName = '/produk';

  const ProdukScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: DesignTokens.background,
        elevation: 0,
        title: Text('Produk', style: DesignTokens.titleMedium),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios_new),
          onPressed: () => Navigator.of(context).pop(),
        ),
      ),
      body: _buildBody(),
    );
  }

  Widget _buildBody() {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(DesignTokens.spaceMd),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _buildSummaryRow(),
          const SizedBox(height: DesignTokens.spaceLg),
          _buildSectionTitle('Kategori'),
          const SizedBox(height: DesignTokens.spaceSm),
          _buildCategoryPill('Kopi'),
          _buildCategoryPill('Non-Kopi'),
          _buildCategoryPill('Makanan'),
          _buildCategoryPill('Snack'),
          const SizedBox(height: DesignTokens.spaceLg),
          _buildSectionTitle('Daftar Produk'),
          const SizedBox(height: DesignTokens.spaceSm),
          _buildProductTile(
            'Es Kopi Susu Aren',
            'Minuman',
            'Rp 22.000',
            '38% omzet',
            stock: 2,
          ),
          _buildProductTile(
            'Americano x2 (Less Sugar)',
            'Minuman',
            'Rp 36.000',
            'Rata-rata',
            stock: 42,
          ),
          _buildProductTile(
            'Butter Croissant Artisan',
            'Makanan',
            'Rp 1.485.000',
            'Harian',
            stock: 15,
          ),
        ],
      ),
    );
  }

  Widget _buildSummaryRow() {
    return Card(
      color: DesignTokens.surface,
      elevation: 0,
      child: Padding(
        padding: const EdgeInsets.all(DesignTokens.cardPadding),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Ringkasan Hari Ini',
                style: DesignTokens.titleSmall),
            const SizedBox(height: DesignTokens.spaceXs),
            Row(
              children: [
                _StatPill(label: 'Laris', value: 'Rp 58.000'),
                const SizedBox(width: DesignTokens.spaceSm),
                _StatPill(label: 'Berhasil', value: '42'),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _StatPill({required String label, required String value}) {
    Color color = DesignTokens.primary;
    IconData icon = Icons.attach_money_outlined;
    if (label == 'Laris') {
      color = DesignTokens.success;
      icon = Icons.local_offer_outlined;
    } else if (label == 'Berhasil') {
      color = DesignTokens.info;
      icon = Icons.check_circle_outlined;
    }
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(
          width: 44,
          height: 44,
          decoration: BoxDecoration(
            color: color.withValues(alpha: 0.12),
            borderRadius:
                BorderRadius.circular(DesignTokens.radiusSm),
          ),
          alignment: Alignment.center,
          child: Icon(icon, size: 20, color: color),
        ),
        const SizedBox(height: DesignTokens.spaceXs),
        Text(value,
            style: DesignTokens.titleLarge.copyWith(
                fontWeight: FontWeight.w700, color: color)),
        const SizedBox(height: DesignTokens.spaceXs * 0.3),
        Text(label,
            style: DesignTokens.bodySmall.copyWith(
                color: DesignTokens.textSecondary)),
      ],
    );
  }

  Widget _buildSectionTitle(String title) {
    return Row(
      children: [
        Icon(Icons.list_alt_outlined,
            size: 18, color: DesignTokens.textAssistive),
        const SizedBox(width: DesignTokens.spaceSm),
        Text(title,
            style: DesignTokens.titleSmall.copyWith(
                fontWeight: FontWeight.w600)),
        const Spacer(),
        InkWell(
          onTap: () {},
          child: Text('Ubah',
              style: DesignTokens.bodySmall.copyWith(
                  color: DesignTokens.primary)),
        ),
      ],
    );
  }

  Widget _buildCategoryPill(String label) {
    return Chip(
      label: Text(label,
          style: DesignTokens.bodySmall.copyWith(
              fontWeight: FontWeight.w600, color: DesignTokens.primary)),
      backgroundColor: DesignTokens.primaryContainer,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(DesignTokens.radiusSm),
      ),
    );
  }

  Widget _buildProductTile(String name, String category, String price,
      String subtitle, {required int stock}) {
    return Card(
      color: DesignTokens.surface,
      elevation: 0,
      child: Padding(
        padding: const EdgeInsets.all(DesignTokens.cardPadding),
        child: Row(
          children: [
            // Placeholder gambar produk.
            Container(
              width: 56,
              height: 56,
              decoration: BoxDecoration(
                color: DesignTokens.primaryContainer,
                borderRadius:
                    BorderRadius.circular(DesignTokens.radiusSm),
              ),
              alignment: Alignment.center,
              child: Text(name.isNotEmpty ? name[0].toUpperCase() : 'A',
                  style: DesignTokens.titleSmall.copyWith(
                      color: DesignTokens.primary,
                      fontWeight: FontWeight.w700)),
            ),
            const SizedBox(width: DesignTokens.spaceMd),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(name,
                      style: DesignTokens.titleSmall.copyWith(
                          fontWeight: FontWeight.w600)),
                  const SizedBox(height: DesignTokens.spaceXs),
                  Text(category,
                      style: DesignTokens.bodySmall.copyWith(
                          color: DesignTokens.textAssistive)),
                  const SizedBox(height: DesignTokens.spaceXs),
                  Text(price,
                      style: DesignTokens.bodyLarge.copyWith(
                          fontWeight: FontWeight.w700,
                          color: DesignTokens.primary)),
                  const SizedBox(height: DesignTokens.spaceXs),
                  Text(subtitle,
                      style: DesignTokens.bodySmall.copyWith(
                          color: DesignTokens.textAssistive)),
                ],
              ),
            ),
            Column(
              children: [
                Container(
                  padding: const EdgeInsets.symmetric(
                      horizontal: DesignTokens.spaceXs,
                      vertical: DesignTokens.spaceXs * 0.5),
                  decoration: BoxDecoration(
                    color: stock < 10
                        ? DesignTokens.warningContainer
                        : DesignTokens.successContainer,
                    borderRadius:
                        BorderRadius.circular(DesignTokens.radiusSm),
                  ),
                  alignment: Alignment.center,
                  child: Text('$stock stok',
                      style: DesignTokens.bodySmall.copyWith(
                          fontWeight: FontWeight.w600,
                          color: stock < 10
                              ? DesignTokens.warning
                              : DesignTokens.success)),
                ),
                const SizedBox(height: DesignTokens.spaceXs),
                OutlinedButton(
                  onPressed: () {},
                  style: OutlinedButton.styleFrom(
                    foregroundColor: DesignTokens.primary,
                    side: BorderSide(
                        color: DesignTokens.primary, width: 1.0),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(
                          DesignTokens.radiusSm),
                    ),
                    padding:
                        const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                  ),
                  child: const Text('Detail'),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
