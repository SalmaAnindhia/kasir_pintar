/// Router untuk aplikasi Kasir Pro UMKM.
///
/// Semua rute didefinisikan di sini agar main.dart tetap bersih.
/// Halaman awal (initialRoute) = '/login'.

import 'package:flutter/material.dart';

import '../screens/beranda_screen.dart';
import '../screens/kasir_screen.dart';
import '../screens/payment_screen.dart';
import '../screens/produk_screen.dart';
import '../screens/riwayat_screen.dart';
import '../screens/laporan_screen.dart';
import '../screens/pengaturan_screen.dart';
import '../screens/login_screen.dart';
import '../screens/signup_screen.dart';
import '../screens/forgot_password_screen.dart';
import '../screens/stock_screen.dart';

class Router {
  // -- Konstanta route ------------------------------------------------------
  static const String login = '/login';
  static const String signup = '/signup';
  static const String forgotPassword = '/forgot-password';
  static const String beranda = '/beranda';
  static const String kasir = '/kasir';
  static const String pembayaran = '/pembayaran';
  static const String produk = '/produk';
  static const String stok = '/stok';
  static const String riwayat = '/riwayat';
  static const String laporan = '/laporan';
  static const String pengaturan = '/pengaturan';

  // -- Daftar route (diimpor dari layar masing-masing) ----------------------
  static final Map<String, Widget Function(BuildContext)> routes = {
    login: (context) => const LoginScreen(),
    signup: (context) => const SignUpScreen(),
    forgotPassword: (context) => const ForgotPasswordScreen(),
    beranda: (context) => const BerandaScreen(),
    kasir: (context) => const KasirScreen(),
    pembayaran: (context) => const PaymentScreen(),
    produk: (context) => const ProdukScreen(),
    stok: (context) => const StockScreen(),
    riwayat: (context) => const RiwayatScreen(),
    laporan: (context) => const LaporanScreen(),
    pengaturan: (context) => const PengaturanScreen(),
  };
}
