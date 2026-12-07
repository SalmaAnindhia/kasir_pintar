import 'package:flutter/material.dart';

import '../tokens/design_tokens.dart';

/// Halaman RIWAYAT (transaksi hari ini & daftar belanja).
///
/// Kerangka: AppBar + placeholder daftar riwayat. Implementasi nanti
/// menghubungi TransaksiService.
class RiwayatScreen extends StatelessWidget {
  static const String routeName = '/riwayat';

  const RiwayatScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: DesignTokens.background,
        elevation: 0,
        title: Text('Riwayat', style: DesignTokens.titleMedium),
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
          _buildSummaryCards(),
          const SizedBox(height: DesignTokens.spaceLg),
          _buildSectionTitle('Transaksi Hari Ini'),
          const SizedBox(height: DesignTokens.spaceSm),
          _buildEmptyState(),
        ],
      ),
    );
  }

  Widget _buildSummaryCards() {
    return Row(
      children: [
        _SummaryPill(
          icon: Icons.attach_money_outlined,
          label: 'Omzet Hari Ini',
          value: 'Rp 1.485.000',
          color: DesignTokens.success,
        ),
        const SizedBox(width: DesignTokens.spaceMd),
        _SummaryPill(
          icon: Icons.receipt_long_outlined,
          label: 'Jumlah Transaksi',
          value: '42',
          color: DesignTokens.info,
        ),
      ],
    );
  }

  Widget _buildSectionTitle(String title) {
    return Row(
      children: [
        Text(title,
            style: DesignTokens.titleMedium.copyWith(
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

  Widget _buildEmptyState() {
    return Card(
      color: DesignTokens.surface,
      elevation: 0,
      child: const Padding(
        padding: EdgeInsets.all(DesignTokens.cardPadding),
        child: Column(
          children: [
            Icon(Icons.schedule_send_outlined,
                size: 48, color: DesignTokens.textAssistive),
            SizedBox(height: DesignTokens.spaceSm),
            Text('Belum ada transaksi hari ini.',
                style: DesignTokens.bodyMedium),
            SizedBox(height: DesignTokens.spaceSm),
            Text('Mulai input pesanan di halaman Kasir.',
                style: DesignTokens.bodySmall),
          ],
        ),
      ),
    );
  }
}

class _SummaryPill extends StatelessWidget {
  final IconData icon;
  final String label;
  final String value;
  final Color color;

  const _SummaryPill({
    required this.icon,
    required this.label,
    required this.value,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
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
}
