import 'package:flutter/material.dart';

/// Design tokens aplikasi Kasir Pro.
///
/// Semua warna, tipografi, radius, dan spacing ditaruh di sini supaya
/// konsisten di seluruh layar. Layar dan widget HANYA boleh memakai token ini,
/// jangan menulis warna/font hard-coded.
///
/// Keterangan:
///  [Figma]    = nilai diambil dari desain Figma layar Login.
///  [Perkiraan]= diturunkan dari palet coral+krem. Cek lagi di Figma
///               (get_variable_defs) lalu sesuaikan kalau berbeda.
class DesignTokens {
  // -- Warna brand (coral) --------------------------------------------------
  static const Color primary = Color(0xFFF56859); // [Figma] coral utama
  static const Color primaryLight = Color(0xFFF98C80); // [Perkiraan]
  static const Color primaryDark = Color(0xFFAC3329); // [Figma] coral tua
  static const Color primaryContainer = Color(0xFFFEE2DB); // [Perkiraan] coral 15% di atas krem
  static const Color primaryVariant = Color(0xFFFBCBC4); // [Perkiraan]

  // -- Warna latar ----------------------------------------------------------
  static const Color background = Color(0xFFFFF8F2); // [Figma] krem
  static const Color surface = Color(0xFFFFFFFF); // [Figma] kartu/modal
  static const Color surfaceVariant = Color(0xFFFAF2EA); // [Figma] kolom input
  static const Color surfaceBright = Color(0xFFFFFFFF);

  // -- Warna aksi / status --------------------------------------------------
  static const Color error = Color(0xFFD92D2D); // [Perkiraan] cek Figma
  static const Color errorContainer = Color(0xFFFDECEC); // [Perkiraan]
  static const Color success = Color(0xFF68B84B); // [Figma] hijau
  static const Color successContainer = Color(0xFFE9F5E3); // [Perkiraan]
  static const Color warning = Color(0xFFF3A51F); // [Figma] kuning
  static const Color warningContainer = Color(0xFFFEF1DA); // [Perkiraan]
  static const Color info = Color(0xFF3B82F6); // [Perkiraan] cek Figma
  static const Color infoContainer = Color(0xFFE8F1FE); // [Perkiraan]

  // -- Warna teks -----------------------------------------------------------
  static const Color textPrimary = Color(0xFF1E1B17); // [Figma]
  static const Color textSecondary = Color(0xFF8A817C); // [Figma]
  static const Color textAssistive = Color(0x998A817C); // [Figma] placeholder (60%)
  static const Color divider = Color(0xFFEFE6DD); // [Perkiraan]

  // -- Aksen dekor ----------------------------------------------------------
  static const Color accentDark = Color(0xFFAC3329); // [Figma] teks badge "POS"
  static const Color accentYellow = Color(0xFFF3A51F); // [Figma] lingkaran dekor
  static const Color accentCoralSoft = Color(0x19F56859); // [Figma] lingkaran dekor (10%)
  static const Color accentYellowSoft = Color(0x26F3A51F); // [Figma] lingkaran dekor (15%)
  static const Color badgeCoralBg = Color(0x26F56859); // [Figma] latar badge (15%)

  // -- LEGACY: token splash --------------------------------------------------
  // Dipertahankan hanya agar widget lama tidak error saat splash dihapus.
  // Hapus bagian ini kalau sudah tidak ada yang memakainya.
  static const Color splashBg = background;
  static const Color brandPrimary = primary;
  static const Color brandRed = Color(0xFFD92D2D);
  static const Color greenAccent = Color(0xFF68B84B);
  static const Color textWhite = Color(0xFFFFFFFF);
  static const Color textWhite90 = Color.fromRGBO(255, 255, 255, 0.9);
  static const Color textWhite40 = Color.fromRGBO(255, 255, 255, 0.4);
  static const Color badgeBg = Color.fromRGBO(122, 37, 31, 0.27);
  static const Color badgeBorder = Color.fromRGBO(255, 255, 255, 0.18);
  static const Color pillarBg = Color.fromRGBO(117, 37, 31, 0.25);
  static const Color pillarBorder = Color.fromRGBO(255, 255, 255, 0.14);
  static const Color versionBg = Color.fromRGBO(112, 33, 28, 0.3);
  static const Color blurWhite = Color.fromRGBO(255, 255, 255, 0.1);
  static const Color blurDark = Color.fromRGBO(100, 0, 3, 0.1);

  // -- Warna form -----------------------------------------------------------
  static const Color inputFill = Color(0xFFFAF2EA); // [Figma]
  static const Color inputBorder = Color(0xFFEADFD5); // [Perkiraan]
  static const Color inputBorderFocused = primary; // coral
  static const Color inputLabel = Color(0xFF58413E); // [Figma]

  // -- Font -----------------------------------------------------------------
  // Ganti di sini saja kalau pasangan font berubah. Pastikan terdaftar di
  // pubspec.yaml (family: 'Plus Jakarta Sans' dan 'Nunito Sans').
  static const String fontHeading = 'Plus Jakarta Sans'; // [Figma]
  static const String fontBody = 'Nunito Sans'; // [Figma]

  // Alias lama supaya kode yang masih memakai nama ini tidak error.
  static const String fontFamily = fontBody;
  static const String fontFamilyNunito = fontBody;
  static const String fontFamilyBaloo2 = fontHeading;

  // -- Gaya teks ------------------------------------------------------------
  static const TextStyle displayLarge = TextStyle(
    fontSize: 32,
    fontWeight: FontWeight.w800,
    color: textPrimary,
    fontFamily: fontHeading,
    height: 1.25,
  );
  static const TextStyle displayMedium = TextStyle(
    fontSize: 28,
    fontWeight: FontWeight.w700,
    color: textPrimary,
    fontFamily: fontHeading,
    height: 1.25,
  );
  static const TextStyle headlineLarge = TextStyle(
    fontSize: 24,
    fontWeight: FontWeight.w700, // [Figma] "Selamat Datang Kembali!"
    color: textPrimary,
    fontFamily: fontHeading,
    height: 1.25,
    letterSpacing: -0.24,
  );
  static const TextStyle headlineMedium = TextStyle(
    fontSize: 20,
    fontWeight: FontWeight.w700,
    color: textPrimary,
    fontFamily: fontHeading,
    height: 1.25,
  );
  static const TextStyle titleLarge = TextStyle(
    fontSize: 18,
    fontWeight: FontWeight.w700,
    color: textPrimary,
    fontFamily: fontHeading,
  );
  static const TextStyle titleMedium = TextStyle(
    fontSize: 16,
    fontWeight: FontWeight.w600,
    color: textPrimary,
    fontFamily: fontBody,
  );
  static const TextStyle titleSmall = TextStyle(
    fontSize: 14,
    fontWeight: FontWeight.w700, // [Figma] teks tombol
    color: textPrimary,
    fontFamily: fontBody,
  );
  static const TextStyle bodyLarge = TextStyle(
    fontSize: 15,
    fontWeight: FontWeight.w400,
    color: textPrimary,
    fontFamily: fontBody,
  );
  static const TextStyle bodyMedium = TextStyle(
    fontSize: 14,
    fontWeight: FontWeight.w400, // [Figma] teks pendukung
    color: textSecondary,
    fontFamily: fontBody,
    height: 1.43,
  );
  static const TextStyle bodySmall = TextStyle(
    fontSize: 13,
    fontWeight: FontWeight.w400,
    color: textSecondary,
    fontFamily: fontBody,
  );
  static const TextStyle labelMedium = TextStyle(
    fontSize: 12,
    fontWeight: FontWeight.w700, // [Figma] label "Alamat Email"
    color: inputLabel,
    fontFamily: fontBody,
    height: 1.33,
  );
  static const TextStyle labelSmall = TextStyle(
    fontSize: 11,
    fontWeight: FontWeight.w500,
    color: textSecondary,
    fontFamily: fontBody,
  );

  // -- Radius ---------------------------------------------------------------
  static const double radiusSm = 8.0;
  static const double radiusMd = 12.0; // [Figma] kartu & input
  static const double radiusLg = 16.0;
  static const double radiusXl = 24.0;
  static const double radiusFull = 100.0; // pill (tombol)

  // -- Spacing --------------------------------------------------------------
  static const double spaceXs = 4.0;
  static const double spaceSm = 8.0;
  static const double spaceMd = 16.0;
  static const double spaceLg = 24.0;
  static const double spaceXl = 32.0;
  static const double spaceXxl = 48.0;
  static const double spaceXxxl = 64.0;

  // -- Ukuran elemen --------------------------------------------------------
  static const double cardPadding = 16.0;
  static const double buttonHeight = 52.0; // [Figma]
  static const double inputHeight = 48.0; // [Figma]
  static const double appBarHeight = 56.0;
}