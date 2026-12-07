import 'package:flutter/material.dart';

import '../tokens/design_tokens.dart';

/// Halaman LAPORAN (laporan harian/mingguan/bulanan + export Excel).
///
/// Kerangka: AppBar + placeholder pemilih rentang waktu + daftar laporan.
class LaporanScreen extends StatelessWidget {
  static const String routeName = '/laporan';

  const LaporanScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: DesignTokens.background,
        elevation: 0,
        title: Text('Laporan', style: DesignTokens.titleMedium),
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
          _buildRangeSelector(),
          const SizedBox(height: DesignTokens.spaceLg),
          _buildSummaryCards(),
          const SizedBox(height: DesignTokens.spaceLg),
          _buildSectionTitle('Laporan Terpilih'),
        ],
      ),
    );
  }

  Widget _buildRangeSelector() {
    return Card(
      color: DesignTokens.surface,
      elevation: 0,
      child: Padding(
        padding: const EdgeInsets.all(DesignTokens.cardPadding),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Pilih Rentang Waktu',
                style: DesignTokens.titleSmall),
            const SizedBox(height: DesignTokens.spaceSm),
            _buildRangePill('Harian'),
            _buildRangePill('Mingguan'),
            _buildRangePill('Bulanan'),
            _buildRangePill('Kustom'),
          ],
        ),
      ),
    );
  }

  Widget _buildRangePill(String label) {
    return FilterChip(
      label: Text(label,
          style: DesignTokens.bodySmall.copyWith(
              fontWeight: FontWeight.w600,
              color: DesignTokens.primary)),
      selected: false,
      onSelected: (bool selected) {},
      backgroundColor: DesignTokens.primaryContainer,
      side: BorderSide(color: DesignTokens.divider, width: 1),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(DesignTokens.radiusSm),
      ),
    );
  }

  Widget _buildSummaryCards() {
    return Column(
      children: [
        _SummaryCard(
          label: 'Total Omzet',
          value: 'Rp 10.840.000',
          icon: Icons.attach_money_outlined,
          color: DesignTokens.primary,
        ),
        const SizedBox(height: DesignTokens.spaceSm),
        _SummaryCard(
          label: 'Rata-rata / Trx',
          value: 'Rp 1.548.000',
          icon: Icons.calculate_outlined,
          color: DesignTokens.primaryLight,
        ),
        const SizedBox(height: DesignTokens.spaceSm),
        _SummaryCard(
          label: 'Produk Terlaris',
          value: 'Es Kopi Susu Aren',
          icon: Icons.local_offer_outlined,
          color: DesignTokens.success,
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
            Icon(Icons.downloading_outlined,
                size: 48, color: DesignTokens.textAssistive),
            SizedBox(height: DesignTokens.spaceSm),
            Text('Pilih rentang waktu untuk generate laporan.',
                style: DesignTokens.bodyMedium),
            SizedBox(height: DesignTokens.spaceSm),
            Text('Ekspor .xlsx, .csv, atau share via WhatsApp.',
                style: DesignTokens.bodySmall),
          ],
        ),
      ),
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
}

class _SummaryCard extends StatelessWidget {
  final String label;
  final String value;
  final IconData icon;
  final Color color;

  const _SummaryCard({
    required this.label,
    required this.value,
    required this.icon,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      color: DesignTokens.surface,
      elevation: 0,
      child: Padding(
        padding: const EdgeInsets.all(DesignTokens.cardPadding),
        child: Row(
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
            const SizedBox(width: DesignTokens.spaceMd),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(label,
                      style: DesignTokens.bodySmall.copyWith(
                          color: DesignTokens.textSecondary)),
                  const SizedBox(height: DesignTokens.spaceXs),
                  Text(value,
                      style: DesignTokens.titleLarge.copyWith(
                          fontWeight: FontWeight.w700, color: color)),
                ],
              ),
            ),
            const Icon(Icons.chevron_right,
                color: DesignTokens.textAssistive),
          ],
        ),
      ),
    );
  }
}
