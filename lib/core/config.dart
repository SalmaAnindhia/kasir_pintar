/// Configurasi dasar aplikasi.
///
/// Berisikan konstanta yang tidak bersifat rahasia:
/// - base URL API (placeholder, diganti saat backend tersedia)
/// - daftar kategori produk
/// - konstanta tampilan lain yang berulang
///
/// Kata sandi / token / akun **jangan** disimpan di sini.
class Config {
  // -- Base URL API (placeholder) -------------------------------------------
  // Ganti dengan URL produksi/staging saat backend siap.
  static const String baseUrl = 'https://api.tokomu.example.com/v1';

  // -- Kategori default (bisa diganti API nanti) ---------------------------
  static const List<String> kategoriUsaha = [
    'Kopi',
    'Non-Kopi',
    'Makanan',
    'Snack',
  ];

  // -- Versi aplikasi -------------------------------------------------------
  static const String versi = '1.0.0';
}
