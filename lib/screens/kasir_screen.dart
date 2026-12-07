import 'package:flutter/material.dart';

import '../tokens/design_tokens.dart';
import '../widgets/headers.dart';

/// Halaman KASIR (operasional utama: daftar pesanan & scan).
///
/// Kerangka: AppBar + placeholder isi. Implementasi nanti
/// menghubungkan ke ProdukRepository / TransaksiService.
class KasirScreen extends StatelessWidget {
  static const String routeName = '/kasir';

  const KasirScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: DesignTokens.background,
        elevation: 0,
        title: Text('Kasir', style: DesignTokens.titleMedium),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios_new),
          onPressed: () => Navigator.of(context).pop(),
        ),
        actions: [
          BadgePending(),
        ],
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
          _buildHeaderCard(),
          const SizedBox(height: DesignTokens.spaceLg),
          _buildSectionTitle('Pesanan Aktif'),
          const SizedBox(height: DesignTokens.spaceSm),
          _buildPlaceholderCard(
            icon: Icons.local_pizza_outlined,
            title: 'Pesanan sedang diproses',
            subtitle: '3 item, meja 04',
          ),
          const SizedBox(height: DesignTokens.spaceLg),
          _buildSectionTitle('Riwayat Singkat'),
          const SizedBox(height: DesignTokens.spaceSm),
          _buildPendingList(),
        ],
      ),
    );
  }

  Widget _buildHeaderCard() {
    return Card(
      color: DesignTokens.surface,
      elevation: 0,
      child: Padding(
        padding: const EdgeInsets.all(DesignTokens.cardPadding),
        child: Row(
          children: [
            Container(
              width: 48,
              height: 48,
              decoration: BoxDecoration(
                color: DesignTokens.primaryContainer,
                borderRadius:
                    BorderRadius.circular(DesignTokens.radiusMd),
              ),
              alignment: Alignment.center,
              child: const Icon(Icons.storefront_outlined,
                  size: 22, color: DesignTokens.primary),
            ),
            const SizedBox(width: DesignTokens.spaceMd),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('Kasir Siap Melayani',
                      style: DesignTokens.titleMedium),
                  const SizedBox(height: DesignTokens.spaceXs),
                  Text('Shift Pagi • 08:00 WIB',
                      style: DesignTokens.bodySmall.copyWith(
                          color: DesignTokens.textSecondary)),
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

  Widget _buildPlaceholderCard({
    required IconData icon,
    required String title,
    required String subtitle,
  }) {
    return Card(
      color: DesignTokens.surface,
      elevation: 0,
      child: Padding(
        padding: const EdgeInsets.all(DesignTokens.cardPadding),
        child: Row(
          children: [
            Container(
              width: 48,
              height: 48,
              decoration: BoxDecoration(
                color: DesignTokens.primaryContainer,
                borderRadius:
                    BorderRadius.circular(DesignTokens.radiusMd),
              ),
              alignment: Alignment.center,
              child: Icon(icon, size: 22, color: DesignTokens.primary),
            ),
            const SizedBox(width: DesignTokens.spaceMd),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(title,
                      style: DesignTokens.titleSmall),
                  const SizedBox(height: DesignTokens.spaceXs),
                  Text(subtitle,
                      style: DesignTokens.bodySmall.copyWith(
                          color: DesignTokens.textSecondary)),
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

  Widget _buildPendingList() {
    return const Column(
      children: [
        _PendingRow(icon: Icons.shopping_cart_outlined, text: 'Es Kopi Susu Aren x2'),
        _PendingRow(icon: Icons.shopping_cart_outlined, text: 'Americano x2'),
        _PendingRow(icon: Icons.shopping_cart_outlined, text: 'Butter Croissant Artisan x1'),
      ],
    );
  }
}

class _PendingRow extends StatelessWidget {
  final IconData icon;
  final String text;

  const _PendingRow({required this.icon, required this.text});

  @override
  Widget build(BuildContext context) {
    return ListTile(
      leading: CircleAvatar(
        backgroundColor: DesignTokens.primaryContainer,
        child: Icon(icon, size: 18, color: DesignTokens.primary),
      ),
      title: Text(text,
          style: DesignTokens.bodyLarge.copyWith(
              fontWeight: FontWeight.w600)),
      trailing: Container(
        padding: const EdgeInsets.symmetric(
            horizontal: DesignTokens.spaceXs,
            vertical: DesignTokens.spaceXs * 0.5),
        decoration: BoxDecoration(
          color: DesignTokens.warningContainer,
          borderRadius:
              BorderRadius.circular(DesignTokens.radiusSm),
        ),
        alignment: Alignment.center,
        child: Text('Baru',
            style: TextStyle(
                color: DesignTokens.warning,
                fontSize: 11,
                fontWeight: FontWeight.w600)),
      ),
    );
  }
}

/// Badge kecil "Aktif • Kasir" di AppBar.
class BadgePending extends StatelessWidget {
  final String label;

  const BadgePending({super.key, this.label = 'Kasir Online'});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      decoration: BoxDecoration(
        color: DesignTokens.primaryContainer,
        borderRadius: BorderRadius.circular(DesignTokens.radiusSm),
      ),
      child: Text(label,
          style: DesignTokens.bodySmall.copyWith(
              fontWeight: FontWeight.w600, color: DesignTokens.primary)),
    );
  }
}
