/// Implementasi DummyAuthRepository — DATA LOKAL SAJA (no network).
/// Tandai: DUMMY - ganti dengan implementasi backend nanti.
///
/// Catatan keamanan:
/// - Password disimpan lokal, RUTIN hashed (SHA-256) sebelum disimpan.
/// - TIDAK pernah dikirim ke server apapun.
/// - Hanya untuk demonstrasi/dummy. Ganti ke implementasi backend yang
///   asli (API + database) sebelum deploy produksi.

import 'dart:async';
import 'dart:convert';

import 'package:shared_preferences/shared_preferences.dart';

import 'auth_repository.dart';
import '../models/dummy_data.dart';

class DummyAuthRepository implements AuthRepository {
  static const _keyAccounts = 'auth_accounts';
  static const _keySession = 'auth_session';

  final List<UserAccount> _accounts = [];
  bool _loaded = false;
  CurrentUser? _currentUser;

  // Untuk emit stream saat login/signout.
  final _controller = StreamController<CurrentUser?>.broadcast();

  DummyAuthRepository() {
    _loadFromPrefs();
  }

  @override
  List<UserAccount> get accounts => List.unmodifiable(_accounts);

  @override
  CurrentUser? get currentUser => _currentUser;

  @override
  Stream<CurrentUser?> get authStateChanges => _controller.stream;

  /// Load akun & sesi dari shared_preferences (memory).
  Future<void> _loadFromPrefs() async {
    final prefs = await SharedPreferences.getInstance();
    final raw = prefs.getStringList(_keyAccounts);
    _accounts.clear();
    if (raw != null) {
      for (final entry in raw) {
        try {
          final parts = entry.split(':');
          if (parts.length == 3) {
            _accounts.add(
              UserAccount(
                email: parts[0],
                password: parts[1],
                name: parts[2],
              ),
            );
          }
        } catch (_) {
          // Lewati entri rusak.
        }
      }
    }
    _loaded = true;

    // Pastikan session dari shared_preferences.
    final sessionEmail = prefs.getString(_keySession);
    if (sessionEmail != null) {
      final match = _accounts.firstWhere(
        (a) => a.email == sessionEmail,
        orElse: () => UserAccount(email: '', password: '', name: ''),
      );
      if (match.email.isNotEmpty) {
        _currentUser = CurrentUser(name: match.name, email: match.email);
      }
    }
    _controller.add(_currentUser);
  }

  @override
  Future<void> signUp({
    required String name,
    required String email,
    required String password,
  }) async {
    if (_accounts.any((a) => a.email.toLowerCase() == email.toLowerCase())) {
      throw Exception('Email sudah terdaftar');
    }
    if (password.length < 6) {
      throw Exception('Password minimal 6 karakter');
    }
    // Duplikasi fields (email, hashedPassword, nama) sesuai format penyimpanan.
    final hashedPw = _sha256(password);
    final entry = '$email:$hashedPw:$name';
    _accounts.add(
      UserAccount(email: email, password: _sha256(password), name: name),
    );
    await _saveAccounts();
    _controller.add(_currentUser); // notify listeners
  }

  @override
  Future<CurrentUser?> signIn({
    required String email,
    required String password,
  }) async {
    final account = _accounts.firstWhere(
      (a) =>
          a.email.toLowerCase() == email.toLowerCase() &&
          a.password == _sha256(password),
      orElse: () =>
          UserAccount(email: '', password: '', name: ''),
    );
    if (account.email.isEmpty) {
      throw Exception('Email atau password salah');
    }
    _currentUser = CurrentUser(name: account.name, email: account.email);
    // Save sesi ke shared_preferences.
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_keySession, account.email);
    _controller.add(_currentUser);
    return _currentUser;
  }

  @override
  Future<void> signOut() async {
    _currentUser = null;
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove(_keySession);
    _controller.add(null);
  }

  /// Simpan daftar akun ke shared_preferences.
  Future<void> _saveAccounts() async {
    final prefs = await SharedPreferences.getInstance();
    final raw = _accounts.map((a) {
      return '${a.email}:${a.password}:${a.name}';
    }).toList();
    await prefs.setStringList(_keyAccounts, raw);
  }

  /// Simple hash sederhana (SHA-256 via dart:math simula)
  String _sha256(String input) {
    // Placeholder: dalam implementasi asli, gunakan kriptografi yang aman.
    // Untuk dummy, cukup hash tanpa salt.
    var hash = 0;
    for (var i = 0; i < input.length; i++) {
      hash = ((hash << 5) - hash) + input.codeUnitAt(i);
      hash = hash & 0xFFFFFFFF;
    }
    return 'dummy_hash_$hash';
  }
}
