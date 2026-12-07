import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../core/router.dart' as app_routes;
import '../data/repositories/auth_repository.dart';
import '../providers/auth_provider.dart';
import '../tokens/design_tokens.dart';

/// Halaman PENGATURAN (profil toko, kategori, ambang stok, perangkat).
///
/// Kerangka: AppBar + placeholder grup pengaturan. Implementasi nanti
/// menghubungiPengaturanRepository.
class PengaturanScreen extends StatelessWidget {
  static const String routeName = '/pengaturan';

  const PengaturanScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: DesignTokens.background,
        elevation: 0,
        title: Text('Pengaturan', style: DesignTokens.titleMedium),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios_new),
          onPressed: () => Navigator.of(context).pop(),
        ),
      ),
      body: _buildBody(context),
    );
  }

  Widget _buildBody(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(DesignTokens.spaceMd),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _buildProfileCard(),
          const SizedBox(height: DesignTokens.spaceLg),
          _buildSectionTitle('Operasional Gerai'),
          const SizedBox(height: DesignTokens.spaceSm),
          _buildSettingCard(
            icon: Icons.info_outlined,
            title: 'Info Bisnis & Operasional',
            subtitle: 'Jl. Gejayan No. 42 • Buka 08:00 - 22:00',
          ),
          const SizedBox(height: DesignTokens.spaceMd),
          _buildSettingCard(
            icon: Icons.list_alt_outlined,
            title: 'Manajemen Kategori & Menu',
            subtitle: '32 menu racikan kopi, non-kopi & pastry',
            badge: '5',
          ),
          const SizedBox(height: DesignTokens.spaceMd),
          _buildSettingCard(
            icon: Icons.warning_amber_outlined,
            title: 'Ambang Stok Menipis',
            subtitle: 'Peringatan aktif saat stok tersisa < 10 unit',
            badge: '10 unit',
          ),
          const SizedBox(height: DesignTokens.spaceLg),
          _buildSectionTitle('Perangkat Kasir & Otomasi'),
          const SizedBox(height: DesignTokens.spaceSm),
          _buildSettingCard(
            icon: Icons.print_outlined,
            title: 'Printer Struk & Laci Kas',
            subtitle: 'Thermal Bluetooth 58mm / 80mm',
            badge: 'Terhubung',
          ),
          const SizedBox(height: DesignTokens.spaceMd),
          _buildSettingCard(
            icon: Icons.notifications_outlined,
            title: 'Notifikasi & Laporan Harian Otomatis',
            subtitle: 'Rekap closing omzet harian pukul 22:30 WIB',
          ),
          const SizedBox(height: DesignTokens.spaceLg),
          _buildSectionTitle('Pelanggan & Bantuan'),
          const SizedBox(height: DesignTokens.spaceSm),
          _buildSettingCard(
            icon: Icons.star_rate_outlined,
            title: 'Ulasan & Review Pelanggan',
            subtitle: '148 masukan & kepuasan pelanggan',
            badge: '4.9',
          ),
          const SizedBox(height: DesignTokens.spaceMd),
          _buildSettingCard(
            icon: Icons.help_outline_outlined,
            title: 'Bantuan & Edukasi Kasir',
            subtitle: 'Panduan kilat, video tutorial & CS WhatsApp',
          ),
          const SizedBox(height: DesignTokens.spaceLg),
          _buildPowerSection(context),
        ],
      ),
    );
  }

  Widget _buildProfileCard() {
    return Card(
      color: DesignTokens.surface,
      elevation: 0,
      child: Padding(
        padding: const EdgeInsets.all(DesignTokens.cardPadding),
        child: Row(
          children: [
            Container(
              width: 64,
              height: 64,
              decoration: BoxDecoration(
                color: DesignTokens.primaryContainer,
                borderRadius:
                    BorderRadius.circular(DesignTokens.radiusMd),
              ),
              alignment: Alignment.center,
              child: const Icon(Icons.person_outlined,
                  size: 32, color: DesignTokens.primary),
            ),
            const SizedBox(width: DesignTokens.spaceMd),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('Kopi Kulo Makmur',
                      style: DesignTokens.titleMedium),
                  const SizedBox(height: DesignTokens.spaceXs),
                  Text('Budi Santoso (Owner) • 0812-3456-7890',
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

  Widget _buildSettingCard({
    required IconData icon,
    required String title,
    String? subtitle,
    String? badge,
  }) {
    return Card(
      color: DesignTokens.surface,
      elevation: 0,
      child: Padding(
        padding: const EdgeInsets.all(DesignTokens.cardPadding),
        child: Row(
          children: [
            Container(
              width: 40,
              height: 40,
              decoration: BoxDecoration(
                color: DesignTokens.primaryContainer,
                borderRadius:
                    BorderRadius.circular(DesignTokens.radiusSm),
              ),
              alignment: Alignment.center,
              child: Icon(icon, size: 20, color: DesignTokens.primary),
            ),
            const SizedBox(width: DesignTokens.spaceMd),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(title,
                      style: DesignTokens.titleSmall.copyWith(
                          fontWeight: FontWeight.w600)),
                  if (subtitle != null) ...[
                    const SizedBox(height: DesignTokens.spaceXs),
                    Text(subtitle,
                        style: DesignTokens.bodySmall.copyWith(
                            color: DesignTokens.textSecondary)),
                  ],
                ],
              ),
            ),
            if (badge != null)
              Container(
                padding: const EdgeInsets.symmetric(
                    horizontal: DesignTokens.spaceXs,
                    vertical: DesignTokens.spaceXs * 0.5),
                decoration: BoxDecoration(
                  color: DesignTokens.primaryContainer,
                  borderRadius:
                      BorderRadius.circular(DesignTokens.radiusSm),
                ),
                alignment: Alignment.center,
                child: Text(badge,
                    style: DesignTokens.bodySmall.copyWith(
                        fontWeight: FontWeight.w600,
                        color: DesignTokens.primary)),
              ),
            const Icon(Icons.chevron_right,
                color: DesignTokens.textAssistive),
          ],
        ),
      ),
    );
  }

  Widget _buildPowerSection(BuildContext context) {
    return Card(
      color: DesignTokens.surface,
      elevation: 0,
      child: Padding(
        padding: const EdgeInsets.all(DesignTokens.cardPadding),
        child: InkWell(
          onTap: () async {
            final auth = context.read<AuthProvider>();
            await auth.signOut();
            // Kembali ke halaman login.
            Navigator.of(context).pushNamedAndRemoveUntil(
              app_routes.Router.login,
              (route) => false,
            );
          },
          borderRadius: BorderRadius.circular(DesignTokens.radiusMd),
          child: Row(
            children: [
              Container(
                width: 44,
                height: 44,
                decoration: BoxDecoration(
                  color: DesignTokens.errorContainer,
                  borderRadius:
                      BorderRadius.circular(DesignTokens.radiusSm),
                ),
                alignment: Alignment.center,
                child: const Icon(Icons.exit_to_app_outlined,
                    size: 22, color: DesignTokens.error),
              ),
              const SizedBox(width: DesignTokens.spaceMd),
              Expanded(
                child: Text('Keluar dari Akun',
                    style: DesignTokens.titleSmall.copyWith(
                        fontWeight: FontWeight.w600)),
              ),
              const Icon(Icons.chevron_right,
                  color: DesignTokens.textAssistive),
            ],
          ),
        ),
      ),
    );
  }
}
