/// Abstract class untuk autentikasi (login / signup / logout).
/// Semua implementasi harus mengimplementasikan kontrak ini.
/// UI hanya mengakses lewat provider (AuthProvider), bukan langsung ke repo.

import 'package:flutter/foundation.dart';
import '../models/dummy_data.dart';

abstract class AuthRepository {
  /// Stream yang watchable: emit CurrentUser saat login/signout terjadi.
  Stream<CurrentUser?> get authStateChanges;

  /// Current user yang sedang login. Null jika belum login.
  CurrentUser? get currentUser;

  /// Daftar akun yang tersimpan (dummy).
  List<UserAccount> get accounts;

  /// Daftar akun baru (signUp). Validasi di UI lebih dulu.
  Future<void> signUp({
    required String name,
    required String email,
    required String password,
  });

  /// Login dengan email & password.
  /// Return CurrentUser jika berhasil, null jika gagal.
  Future<CurrentUser?> signIn({
    required String email,
    required String password,
  });

  /// Logout & hapus sesi.
  Future<void> signOut();
}
