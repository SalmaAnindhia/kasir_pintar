import 'package:flutter/material.dart';
import '../tokens/design_tokens.dart';
import '../widgets/buttons.dart';
import '../../data/models/dummy_data.dart';

/// Halaman REVIEW transaksi.
///
/// Pengguna melihat ringkasan belanja, total, dan tombol "Bayar" (ke
/// Pembayaran Cash) atau "Selesai" (ke Hasil Transaksi).
class ReviewScreen extends StatelessWidget {
  static const String routeName = '/review';

  const ReviewScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final items = kAllTransactions.first.items;
    final subtotal = items.fold<double>(0.0, (s, i) => s + i.total);
    final total = subtotal;

    return Scaffold(
      appBar: AppBar(
        backgroundColor: DesignTokens.background,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios_new),
          onPressed: () => Navigator.of(context).pop(),
        ),
        title: const Text('Review Transaksi'),
      ),
      body: SingleChildScrollView(
        padding: EdgeInsets.all(DesignTokens.spaceMd),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Ringkasan belanja.
            _buildCartSummary(),
            const SizedBox(height: DesignTokens.spaceLg),
            _buildSectionHeader('Detail Belanja'),
            const SizedBox(height: DesignTokens.spaceSm),
            if (items.isEmpty)
              _buildEmptyState()
            else
              ...items.map((i) => _buildItemRow(i)),
            const SizedBox(height: DesignTokens.spaceLg),
            Divider(color: DesignTokens.divider),
            const SizedBox(height: DesignTokens.spaceXs),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text('Total', style: DesignTokens.bodyMedium.copyWith(color: DesignTokens.textSecondary)),
                Text(
                  _formatRupiah(total),
                  style: DesignTokens.bodyLarge.copyWith(fontWeight: FontWeight.w700, color: DesignTokens.primary),
                ),
            ],
        ),
            const SizedBox(height: DesignTokens.spaceLg),

            // Tombol aksi.
            AppButton(
              label: 'Bayar (Cash)',
              onPressed: () {
                Navigator.pushNamed(context, '/payment');
              },
              icon: Icons.money_outlined,
              fullWidth: true,
              radius: DesignTokens.radiusLg,
            ),
            const SizedBox(height: DesignTokens.spaceMd),
            OutlinedButton(
              onPressed: () {
                // Selesai langsung ke Hasil Transaksi.
                Navigator.pushNamed(context, '/transaction-result');
              },
              style: OutlinedButton.styleFrom(
                foregroundColor: DesignTokens.success,
                side: BorderSide(color: DesignTokens.success),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(DesignTokens.radiusMd),
                ),
              ),
              child: const Text('Selesai (Lanjut Transaksi)'),
            ),
            const SizedBox(height: DesignTokens.spaceLg),
            Text(
              'Periksa kembali daftar dan total sebelum membayar.',
              style: DesignTokens.bodySmall.copyWith(color: DesignTokens.textAssistive),
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSectionHeader(String title) {
    return Row(
      children: [
        Icon(Icons.receipt_long_outlined, size: 18, color: DesignTokens.textAssistive),
        const SizedBox(width: DesignTokens.spaceSm),
        Text(
          title,
          style: DesignTokens.titleSmall.copyWith(fontWeight: FontWeight.w600),
        ),
        const Spacer(),
        InkWell(
          onTap: () {},
          child: Text(
            'Ubah',
            style: DesignTokens.bodySmall.copyWith(color: DesignTokens.primary),
          ),
        ),
      ],
    );
  }

  Widget _buildCartSummary() {
    return Card(
      color: DesignTokens.surface,
      elevation: 0,
      child: Padding(
        padding: EdgeInsets.all(DesignTokens.spaceMd),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('Ringkasan Belanja', style: DesignTokens.titleSmall.copyWith(fontWeight: FontWeight.w600)),
                const SizedBox(height: DesignTokens.spaceXs),
                Text('${kAllTransactions.first.items.length} item', style: DesignTokens.bodySmall.copyWith(color: DesignTokens.textAssistive)),
              ],
            ),
            Container(
              padding: EdgeInsets.symmetric(horizontal: DesignTokens.spaceMd, vertical: DesignTokens.spaceSm * 0.6),
              decoration: BoxDecoration(
                color: DesignTokens.primaryContainer,
                borderRadius: BorderRadius.circular(DesignTokens.radiusMd),
              ),
              child: Text('Total: $_formatRupiah(kAllTransactions.first.total)', style: TextStyle(fontSize: 13, fontWeight: FontWeight.w600, color: DesignTokens.primary)),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildItemRow(TransactionItem item) {
    return Padding(
      padding: EdgeInsets.symmetric(vertical: DesignTokens.spaceXs),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Row(
            children: [
              Container(
                width: 40,
                height: 40,
                decoration: BoxDecoration(
                  color: DesignTokens.primaryContainer,
                  borderRadius: BorderRadius.circular(DesignTokens.radiusSm),
                ),
                alignment: Alignment.center,
                child: Text(item.product.name.isNotEmpty ? item.product.name[0].toUpperCase() : 'A'),
              ),
              const SizedBox(width: DesignTokens.spaceMd),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(item.product.name, style: DesignTokens.bodyMedium),
                  Text(item.product.category, style: DesignTokens.bodySmall.copyWith(color: DesignTokens.textAssistive)),
                ],
              ),
            ],
          ),
          Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Text('${item.quantity} x Rp ${item.product.price.toStringAsFixed(0)}', style: DesignTokens.bodyMedium.copyWith(color: DesignTokens.textSecondary)),
              Text(_formatRupiah(item.total), style: DesignTokens.bodyLarge.copyWith(fontWeight: FontWeight.w600, color: DesignTokens.textPrimary)),
            ],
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
          Icon(Icons.shopping_cart_outlined, size: 48, color: DesignTokens.textAssistive),
          const SizedBox(height: DesignTokens.spaceSm),
          Text('Keranjang kosong', style: DesignTokens.bodyMedium.copyWith(color: DesignTokens.textSecondary)),
        ],
      ),
    );
  }

  String _formatRupiah(double amount) {
    return 'Rp ${amount.toStringAsFixed(0).replaceAllMapped(RegExp(r'(\d{1,3})(?=(\d{3})+(?!\d))'), (m) => '${m[1]}.')}';
  }
}
