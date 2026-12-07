import 'package:flutter/material.dart';
import '../tokens/design_tokens.dart';
import '../widgets/buttons.dart';
import '../widgets/inputs.dart';
import '../../data/models/dummy_data.dart';

/// Halaman PEMBAYARAN CASH.
///
/// Menampilkan daftar item belanja, subtotal, diskon (opsional), total,
/// masukan uang tunai, dan uang kembalian. Setelah "Selesai Bayar"
/// akan masuk ke Review screen.
class PaymentScreen extends StatefulWidget {
  static const String routeName = '/payment';

  const PaymentScreen({super.key});

  @override
  State<PaymentScreen> createState() => _PaymentScreenState();
}

class _PaymentScreenState extends State<PaymentScreen> {
  final _cart = <TransactionItem>[];
  final _discount = 0.0;
  final _cashController = TextEditingController();

  @override
  void initState() {
    super.initState();
    _initCart();
  }

  @override
  void dispose() {
    _cashController.dispose();
    super.dispose();
  }

  void _initCart() {
    _cart.clear();
    _cart.addAll(kAllTransactions.first.items);
  }

  double _subtotal() {
    return _cart.fold(0, (sum, i) => sum + i.total);
  }

  double get total => _subtotal() - _discount;

  double _change() => (double.tryParse(_cashController.text) ?? 0.0) - total;

  void _onBayar() {
    if (_cashController.text.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Masukkan jumlah uang tunai')),
      );
      return;
    }
    final parsedCash = double.tryParse(_cashController.text);
    if (parsedCash == null || parsedCash < total) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Uang tunai kurang dari total belanja')),
      );
      return;
    }
    // Lanjut ke review.
    Navigator.pushNamed(context, '/review');
  }

  @override
  Widget build(BuildContext context) {
    final subtotal = _subtotal();
    final totalValue = total;
    final change = _change();

    return Scaffold(
      appBar: AppBar(
        backgroundColor: DesignTokens.background,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios_new),
          onPressed: () => Navigator.of(context).pop(),
        ),
        title: const Text('Pembayaran Cash'),
      ),
      body: SingleChildScrollView(
        padding: EdgeInsets.all(DesignTokens.spaceMd),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Ringkasan belanja.
            _buildCartSummary(),
            const SizedBox(height: DesignTokens.spaceLg),
            _buildSectionHeader('Ringkasan Belanja'),
            const SizedBox(height: DesignTokens.spaceSm),
            _buildSummaryRow('Subtotal', _formatRupiah(subtotal)),
            if (_discount > 0) ...[
              const SizedBox(height: DesignTokens.spaceXs),
              _buildSummaryRow('Diskon', 'Rp ${_discount.toInt()}'),
            ],
            const SizedBox(height: DesignTokens.spaceLg),
            Divider(color: DesignTokens.divider),
            const SizedBox(height: DesignTokens.spaceXs),
            _buildSummaryRow(
              'Total',
              _formatRupiah(totalValue),
              bold: true,
              color: DesignTokens.primary,
            ),
            const SizedBox(height: DesignTokens.spaceLg),

            // Uang tunai.
            _buildSectionHeader('Uang Tunai'),
            const SizedBox(height: DesignTokens.spaceSm),
            AppInput(
              label: 'Uang Tunai (Rp)',
              controller: _cashController,
              keyboardType: TextInputType.number,
              validator: (v) {
                if (v == null || v.isEmpty) return 'Masukkan uang tunai';
                final val = double.tryParse(v);
                if (val == null || val < total) {
                  return 'Kurang dari total ${_formatRupiah(total)}';
                }
                return null;
              },
            ),
            const SizedBox(height: DesignTokens.spaceLg),
            Row(
              children: [
                Expanded(
                  child: AppButton(
                    label: 'Selesai Bayar',
                    onPressed: _onBayar,
                    icon: Icons.check,
                    radius: DesignTokens.radiusLg,
                  ),
                ),
                const SizedBox(width: DesignTokens.spaceMd),
                Expanded(
                  child: OutlinedButton(
                    onPressed: () => Navigator.of(context).pop(),
                    style: OutlinedButton.styleFrom(
                      foregroundColor: DesignTokens.primary,
                      side: BorderSide(color: DesignTokens.primary),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(DesignTokens.radiusMd),
                      ),
                    ),
                    child: const Text('Batal'),
                  ),
                ),
              ],
            ),
            const SizedBox(height: DesignTokens.spaceLg),
            if (change >= 0) ...[
              _buildSummaryRow(
                'Uang Kembalian',
                _formatRupiah(change),
                bold: true,
                color: DesignTokens.success,
              ),
              const SizedBox(height: DesignTokens.spaceSm),
              Container(
                padding: EdgeInsets.symmetric(
                  horizontal: DesignTokens.spaceMd,
                  vertical: DesignTokens.spaceSm * 0.8,
                ),
                decoration: BoxDecoration(
                  color: DesignTokens.successContainer,
                  borderRadius: BorderRadius.circular(DesignTokens.radiusMd),
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const Icon(Icons.check_circle, color: DesignTokens.success, size: 20),
                    const SizedBox(width: DesignTokens.spaceSm),
                    Text(
                      'Uang tunai ${_cashController.text} diterima',
                      style: DesignTokens.bodyMedium.copyWith(color: DesignTokens.success),
                    ),
                  ],
                ),
              ),
            ],
          ],
        ),
      ),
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
                Text(
                  'Daftar Belanja',
                  style: DesignTokens.titleSmall.copyWith(fontWeight: FontWeight.w600),
                ),
                const SizedBox(height: DesignTokens.spaceXs),
                Text(
                  '${_cart.length} item',
                  style: DesignTokens.bodySmall.copyWith(color: DesignTokens.textAssistive),
                ),
              ],
            ),
            Container(
              padding: EdgeInsets.symmetric(
                horizontal: DesignTokens.spaceMd,
                vertical: DesignTokens.spaceSm * 0.6,
              ),
              decoration: BoxDecoration(
                color: DesignTokens.primaryContainer,
                borderRadius: BorderRadius.circular(DesignTokens.radiusMd),
              ),
              child: Text(
                'Total: ${_formatRupiah(total)}',
                style: TextStyle(
                  fontSize: 13,
                  fontWeight: FontWeight.w700,
                  color: DesignTokens.primary,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSummaryRow(String label, String value, {bool bold = false, Color? color}) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          label,
          style: DesignTokens.bodyMedium.copyWith(color: DesignTokens.textSecondary),
        ),
        Text(
          value,
          style: DesignTokens.bodyLarge.copyWith(
            fontWeight: FontWeight.w600,
            color: color ?? DesignTokens.textPrimary,
          ),
        ),
      ],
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

  String _formatRupiah(double amount) {
    return 'Rp ${amount.toStringAsFixed(0).replaceAllMapped(
      RegExp(r'(\d{1,3})(?=(\d{3})+(?!\d))'),
      (m) => '${m[1]}.',
    )}';
  }
}
