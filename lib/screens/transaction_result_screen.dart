import 'package:flutter/material.dart';
import '../tokens/design_tokens.dart';
import '../widgets/buttons.dart';
import '../../data/models/dummy_data.dart';

/// Halaman HASIL TRANSAKSI.
///
/// Tampilan sukses + struk setelah pembayaran selesai. Menyediakan tombol
/// "Lanjut belanja" (ke Home) dan "Cetak struk" (demo).
class TransactionResultScreen extends StatelessWidget {
  static const String routeName = '/transaction-result';

  const TransactionResultScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final last = kAllTransactions.firstOrNull ?? kAllTransactions.reversed.first;

    return Scaffold(
      body: Container(
        color: DesignTokens.background,
        child: SafeArea(
          child: SingleChildScrollView(
            padding: EdgeInsets.symmetric(
              horizontal: DesignTokens.spaceMd,
              vertical: DesignTokens.spaceXl,
            ),
            child: Column(
              children: [
                // Icon sukses.
                Container(
                  width: 88,
                  height: 88,
                  decoration: BoxDecoration(
                    color: DesignTokens.successContainer,
                    borderRadius: BorderRadius.circular(DesignTokens.radiusXl),
                  ),
                  alignment: Alignment.center,
                  child: const Icon(Icons.check_circle, size: 50, color: DesignTokens.success),
                ),
                const SizedBox(height: DesignTokens.spaceLg),
                Text('Transaksi Berhasil', style: DesignTokens.headlineLarge),
                const SizedBox(height: DesignTokens.spaceSm),
                Text(
                  'Permintaan Anda telah diproses',
                  style: DesignTokens.bodyMedium.copyWith(color: DesignTokens.textSecondary),
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: DesignTokens.spaceXxl),

                // Ringkasan struk.
                _buildStrukHeader(last),
                const SizedBox(height: DesignTokens.spaceMd),
                _buildItemRow(last.items),
                const SizedBox(height: DesignTokens.spaceMd),
                _buildStrukTotal(last.total),
                const SizedBox(height: DesignTokens.spaceLg),

                // Tombol aksi.
                AppButton(
                  label: 'Lanjut Belanja',
                  onPressed: () {
                    Navigator.of(context).popUntil((route) => route.isFirst);
                  },
                  icon: Icons.refresh_outlined,
                  fullWidth: true,
                  radius: DesignTokens.radiusLg,
                ),
                const SizedBox(height: DesignTokens.spaceSm),
                OutlinedButton(
                  onPressed: () {
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(content: Text('Cetak struk (demo)')),
                    );
                  },
                  style: OutlinedButton.styleFrom(
                    foregroundColor: DesignTokens.primary,
                    side: BorderSide(color: DesignTokens.primary),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(DesignTokens.radiusMd),
                    ),
                  ),
                  child: const Text('Cetak Struk'),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildStrukHeader(Transaction t) {
    return Card(
      color: DesignTokens.surface,
      elevation: 0,
      child: Padding(
        padding: EdgeInsets.all(DesignTokens.spaceMd),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text('Kasir Pintar', style: DesignTokens.titleLarge),
                Text(
                  t.id,
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                    color: DesignTokens.textAssistive,
                  ),
                ),
              ],
            ),
            const SizedBox(height: DesignTokens.spaceXs),
            Text(
              'Terima kasih telah berbelanja, ${kCurrentUser.name.split(' ').first}!',
              style: DesignTokens.bodySmall.copyWith(color: DesignTokens.textSecondary),
              textAlign: TextAlign.right,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildItemRow(List<TransactionItem> items) {
    if (items.isEmpty) {
      return const SizedBox();
    }
    return Column(
      children: [
        ...items.map((i) => Padding(
              padding: EdgeInsets.symmetric(vertical: DesignTokens.spaceXs),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    '${i.quantity} x ${i.product.name}',
                    style: DesignTokens.bodyMedium,
                  ),
                  Text(
                    _formatRupiah(i.total),
                    style: DesignTokens.bodyMedium.copyWith(fontWeight: FontWeight.w600),
                  ),
                ],
              ),
            )),
        const Divider(color: DesignTokens.divider, height: 24),
      ],
    );
  }

  Widget _buildStrukTotal(double total) {
    return Container(
      padding: EdgeInsets.all(DesignTokens.spaceMd),
      decoration: BoxDecoration(
        color: DesignTokens.surface,
        borderRadius: BorderRadius.circular(DesignTokens.radiusMd),
        border: Border.all(color: DesignTokens.divider),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text('Total Pembayaran', style: DesignTokens.bodyLarge.copyWith(color: DesignTokens.textSecondary)),
          Text(
            _formatRupiah(total),
            style: DesignTokens.headlineMedium.copyWith(fontWeight: FontWeight.w700, color: DesignTokens.primary),
          ),
        ],
      ),
    );
  }

  String _formatRupiah(double amount) {
    return 'Rp ${amount.toStringAsFixed(0).replaceAllMapped(RegExp(r'(\d{1,3})(?=(\d{3})+(?!\d))'), (m) => '${m[1]}.')}';
  }
}
