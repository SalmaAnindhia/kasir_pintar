/// State management provider untuk autentikasi.
///
/// Menjembatani UI (layar login/signup/logout) dengan AuthRepository.
/// Tipe yang dipakai: ChangeNotifier + InheritedWidget (bawaan Flutter,
/// tidak menambah package).

import 'package:flutter/material.dart';

import '../data/models/dummy_data.dart';
import '../data/repositories/auth_repository.dart';

/// Provider yang mengelola aliran autentikasi aplikasi.
///
/// Tipe: ChangeNotifier + ChangeNotifierProvider (provider package).
/// UI mengakses lewat authRepo (di dalam provider) atau select/listen.
class AuthProvider with ChangeNotifier {
  AuthProvider(this._repo);

  final AuthRepository _repo;

  Stream<CurrentUser?> get authStateChanges => _repo.authStateChanges;

  CurrentUser? get currentUser => _repo.currentUser;

  List<UserAccount> get accounts => _repo.accounts;

  bool get isLoggedIn => _repo.currentUser != null;

  Future<void> signUp({
    required String name,
    required String email,
    required String password,
  }) async {
    await _repo.signUp(name: name, email: email, password: password);
    notifyListeners();
  }

  Future<CurrentUser?> signIn({
    required String email,
    required String password,
  }) async {
    final user = await _repo.signIn(email: email, password: password);
    notifyListeners();
    return user;
  }

  Future<void> signOut() async {
    await _repo.signOut();
    notifyListeners();
  }
}
