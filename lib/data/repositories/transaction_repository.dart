/// Mengatur kontrak data transaksi (riwayat penjualan).
/// Implementation sementara membaca dari dummy_data.dart.
/// Nanti diganti ke API/database tanpa mengubah UI.
///
/// Interface:
/// - List<Transaction> getAll()
/// - List<Transaction> getByDateRange(DateTime start, DateTime end)
/// - Transaction? getById(String id)
/// - void add(Transaction transaction)
import 'package:flutter/material.dart';

import '../models/dummy_data.dart';
abstract class TransactionRepository {
  Future<List<Transaction>> getAll();

  Future<List<Transaction>> getByDateRange(
      DateTime start, DateTime end);

  Future<Transaction?> getById(String id);

  Future<void> add(Transaction transaction);
}
