import 'package:flutter/material.dart';
import '../tokens/design_tokens.dart';
import '../widgets/cards.dart';
import '../widgets/headers.dart';
import '../../data/models/dummy_data.dart';
import '../screens/add_item_screen.dart';
import '../screens/stock_screen.dart';
import '../screens/payment_screen.dart';
import '../screens/review_screen.dart';

/// Halaman BERANDA (dashboard utama).
class BerandaScreen extends StatefulWidget {
  static const String routeName = '/';

  const BerandaScreen({super.key});

  @override
  State<BerandaScreen> createState() => _BerandaScreenState();
}

class _BerandaScreenState extends State<BerandaScreen> {
  int _selectedIndex = 0;

  static final List<BottomNavItem> _navItems = [
    BottomNavItem(icon: Icons.home_outlined, label: 'Beranda'),
    BottomNavItem(icon: Icons.add_circle_outline, label: 'Tambah'),
    BottomNavItem(icon: Icons.storage_outlined, label: 'Stok'),
    BottomNavItem(icon: Icons.payment_outlined, label: 'Pembayaran'),
    BottomNavItem(icon: Icons.schedule_outlined, label: 'Review'),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: DesignTokens.background,
        elevation: 0,
        title: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              width: 36,
              height: 36,
              decoration: BoxDecoration(
                color: DesignTokens.primary,
                borderRadius: BorderRadius.circular(DesignTokens.radiusSm),
              ),
              alignment: Alignment.center,
              child: const Icon(Icons.storefront_outlined, size: 20, color: DesignTokens.textWhite),
            ),
            const SizedBox(width: DesignTokens.spaceSm),
            Text('Kasir Pintar', style: DesignTokens.titleMedium),
          ],
        ),
        centerTitle: false,
      ),
      body: _buildCurrentScreen(),
      bottomNavigationBar: AppBottomNav(
        currentIndex: _selectedIndex,
        onTap: (i) => setState(() => _selectedIndex = i),
        items: _navItems,
      ),
    );
  }

  // -- Konten tiap tab ------------------------------------------------------

  Widget _buildCurrentScreen() {
    switch (_selectedIndex) {
      case 0:
        return _buildBeranda(context);
      case 1:
        return const AddItemScreen();
      case 2:
        return const StockScreen();
      case 3:
        return const PaymentScreen();
      case 4:
        return const ReviewScreen();
      default:
        return _buildBeranda(context);
    }
  }

  Widget _buildBeranda(BuildContext context) {
    return SingleChildScrollView(
      padding: EdgeInsets.all(DesignTokens.spaceMd),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // -- Greeting -------------------------------------------------------
          Row(
            children: [
              Container(
                width: 48,
                height: 48,
                decoration: BoxDecoration(
                  color: DesignTokens.primaryContainer,
                  borderRadius: BorderRadius.circular(DesignTokens.radiusMd),
                ),
                alignment: Alignment.center,
                child: Text(
                  kCurrentUser.name.isNotEmpty ? kCurrentUser.name[0].toUpperCase() : 'A',
                  style: DesignTokens.titleSmall.copyWith(
                    color: DesignTokens.primary,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
              const SizedBox(width: DesignTokens.spaceMd),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Halo, ${kCurrentUser.name.split(' ').first}👋',
                    style: DesignTokens.titleLarge,
                  ),
                  const SizedBox(height: DesignTokens.spaceXs),
                  Text(
                    'Selamat datang kembali!',
                    style: DesignTokens.bodySmall.copyWith(color: DesignTokens.textSecondary),
                  ),
                ],
              ),
            ],
          ),
          const SizedBox(height: DesignTokens.spaceXl),

          // -- Statistik jual ---------------------------------------------------
          _buildStatCard(
            label: 'Total Penjualan Hari Ini',
            value: _formatRupiah(_totalToday()),
            icon: Icons.attach_money_outlined,
            color: DesignTokens.success,
          ),
          const SizedBox(height: DesignTokens.spaceSm),
          _buildStatCard(
            label: 'Jumlah Transaksi',
            value: kAllTransactions.length.toString(),
            icon: Icons.receipt_long_outlined,
            color: DesignTokens.info,
          ),
          const SizedBox(height: DesignTokens.spaceSm),
          _buildStatCard(
            label: 'Produk Terjual Hari Ini',
            value: _totalSoldToday().toString(),
            icon: Icons.local_offer_outlined,
            color: DesignTokens.primary,
          ),
          const SizedBox(height: DesignTokens.spaceLg),

          // -- Quick action ----------------------------------------------------
          Row(
            children: [
              Expanded(
                child: _buildQuickCard(
                  icon: Icons.add_circle_outline,
                  label: 'Tambah Barang',
                  onTap: () => _openScreen(context, '/add-item'),
                ),
              ),
              const SizedBox(width: DesignTokens.spaceMd),
              Expanded(
                child: _buildQuickCard(
                  icon: Icons.storage,
                  label: 'Manajemen Stok',
                  onTap: () => _openScreen(context, '/stock'),
                ),
              ),
            ],
          ),
          const SizedBox(height: DesignTokens.spaceSm),
          Row(
            children: [
              Expanded(
                child: _buildQuickCard(
                  icon: Icons.payment,
                  label: 'Pembayaran',
                  onTap: () => _openScreen(context, '/payment'),
                ),
              ),
              const SizedBox(width: DesignTokens.spaceMd),
              Expanded(
                child: _buildQuickCard(
                  icon: Icons.schedule,
                  label: 'Review Transaksi',
                  onTap: () => _openScreen(context, '/review'),
                ),
              ),
            ],
          ),
          const SizedBox(height: DesignTokens.spaceLg),

          // -- Daftar produk yang paling laris ----------------------------------
          Text(
            'Produk Terlaris',
            style: DesignTokens.titleMedium,
          ),
          const SizedBox(height: DesignTokens.spaceSm),
          ..._topProducts().map((p) => ProductCard(
                key: ValueKey(p.id),
                name: p.name,
                category: p.category,
                price: p.price,
                stock: p.stock,
                onTap: () => _openScreen(context, '/stock'),
              )),
          const SizedBox(height: DesignTokens.spaceLg),

          // -- Riwayat transaksi ------------------------------------------------
          Text(
            'Riwayat Transaksi',
            style: DesignTokens.titleMedium,
          ),
          const SizedBox(height: DesignTokens.spaceSm),
          if (kAllTransactions.isEmpty)
            _buildEmptyState('Belum ada transaksi')
          else
            ...kAllTransactions.map((t) => _buildTransactionTile(t)),
        ],
      ),
    );
  }

  Widget _buildStatCard({
    required String label,
    required String value,
    required IconData icon,
    required Color color,
  }) {
    return Card(
      color: DesignTokens.surface,
      elevation: 0,
      child: Container(
        height: 96,
        padding: EdgeInsets.all(DesignTokens.spaceMd),
        decoration: BoxDecoration(
          color: DesignTokens.surface,
          borderRadius: BorderRadius.circular(DesignTokens.radiusMd),
          border: Border.all(color: DesignTokens.divider),
        ),
        child: Row(
          children: [
            Container(
              width: 44,
              height: 44,
              decoration: BoxDecoration(
                color: color.withValues(alpha: 0.12),
                borderRadius: BorderRadius.circular(DesignTokens.radiusSm),
              ),
              alignment: Alignment.center,
              child: Icon(icon, size: 22, color: color),
            ),
            const SizedBox(width: DesignTokens.spaceMd),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    label,
                    style: DesignTokens.bodySmall.copyWith(
                      color: DesignTokens.textSecondary,
                      fontWeight: FontWeight.w500,
                    ),
                    maxLines: 1,
                  ),
                  const SizedBox(height: DesignTokens.spaceXs),
                  Text(
                    value,
                    style: DesignTokens.titleLarge.copyWith(
                      fontWeight: FontWeight.w700,
                      color: color,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildQuickCard({
    required IconData icon,
    required String label,
    required VoidCallback onTap,
  }) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(DesignTokens.radiusMd),
      child: Container(
        decoration: BoxDecoration(
          color: DesignTokens.surface,
          borderRadius: BorderRadius.circular(DesignTokens.radiusMd),
          border: Border.all(color: DesignTokens.divider),
        ),
        child: Column(
          children: [
            Icon(icon, color: DesignTokens.primary, size: 30),
            const SizedBox(height: DesignTokens.spaceXs),
            Text(
              label,
              style: DesignTokens.bodySmall.copyWith(fontWeight: FontWeight.w600),
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildEmptyState(String message) {
    return Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(Icons.schedule_send_outlined, size: 48, color: DesignTokens.textAssistive),
          const SizedBox(height: DesignTokens.spaceSm),
          Text(
            message,
            style: DesignTokens.bodyMedium.copyWith(color: DesignTokens.textSecondary),
          ),
        ],
      ),
    );
  }

  Widget _buildTransactionTile(Transaction t) {
    return Card(
      color: DesignTokens.surface,
      elevation: 0,
      child: ListTile(
        leading: CircleAvatar(
          backgroundColor: DesignTokens.primaryContainer,
          child: Text(
            t.id.substring(0, 2).toUpperCase(),
            style: DesignTokens.titleSmall.copyWith(color: DesignTokens.primary),
          ),
        ),
        title: Text(
          t.id,
          style: DesignTokens.titleSmall.copyWith(fontWeight: FontWeight.w600),
        ),
        subtitle: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              t.formattedDate,
              style: DesignTokens.bodySmall.copyWith(color: DesignTokens.textAssistive),
            ),
            const SizedBox(height: DesignTokens.spaceXs),
            Row(
              children: [
                Text(
                  _formatRupiah(t.total),
                  style: DesignTokens.bodyLarge.copyWith(
                    fontWeight: FontWeight.w600,
                    color: DesignTokens.textPrimary,
                  ),
                ),
                const SizedBox(width: DesignTokens.spaceSm),
                Container(
                  padding: EdgeInsets.symmetric(horizontal: DesignTokens.spaceXs, vertical: DesignTokens.spaceXs * 0.5),
                  decoration: BoxDecoration(
                    color: t.status == 'Selesai' ? DesignTokens.successContainer : DesignTokens.warningContainer,
                    borderRadius: BorderRadius.circular(DesignTokens.radiusSm),
                  ),
                  alignment: Alignment.center,
                  child: Text(
                    t.status,
                    style: TextStyle(
                      color: t.status == 'Selesai' ? DesignTokens.success : DesignTokens.warning,
                      fontSize: 11,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
        trailing: Icon(Icons.chevron_right, color: DesignTokens.textAssistive),
      ),
    );
  }

  // -- Helper ---------------------------------------------------------------

  double _totalToday() {
    return kAllTransactions
        .where((t) => t.date.year == DateTime.now().year &&
            t.date.month == DateTime.now().month &&
            t.date.day == DateTime.now().day)
        .fold(0.0, (sum, t) => sum + t.total);
  }

  int _totalSoldToday() {
    final now = DateTime.now();
    return kAllTransactions
        .where((t) => t.date.year == now.year &&
            t.date.month == now.month &&
            t.date.day == now.day)
        .fold(0, (sum, t) => sum + t.items.fold(0, (s, i) => s + i.quantity));
  }

  List<Product> _topProducts() {
    return List.from(kAllProducts)..sort((a, b) => b.stock.compareTo(a.stock));
  }

  String _formatRupiah(double amount) {
    return 'Rp ${amount.toStringAsFixed(0).replaceAllMapped(RegExp(r'(\d{1,3})(?=(\d{3})+(?!\d))'), (m) => '${m[1]}.')}';
  }

  void _openScreen(BuildContext context, String route) {
    Navigator.pushNamed(context, route);
  }
}
