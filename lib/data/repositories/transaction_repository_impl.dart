/// Implementasi sementara TransactionRepository.
///
/// Membaca data dari dummy_data.dart.
/// Nanti diganti ke API/database tanpa mengubah UI.
import 'package:flutter/material.dart';

import '../models/dummy_data.dart';
import 'transaction_repository.dart';

class TransactionRepositoryImpl implements TransactionRepository {
  @override
  Future<List<Transaction>> getAll() {
    return Future.value(kAllTransactions);
  }

  @override
  Future<List<Transaction>> getByDateRange(
      DateTime start, DateTime end) {
    return Future.value(
      kAllTransactions.where((t) {
        return t.date.isAfter(start) && t.date.isBefore(end);
      }).toList(),
    );
  }

  @override
  Future<Transaction?> getById(String id) {
    return Future.value(
      kAllTransactions.firstWhere(
        (t) => t.id == id,
        orElse: () => throw StateError('Transaction not found: $id'),
      ),
    );
  }

  @override
  Future<void> add(Transaction transaction) {
    // TODO: simpan ke DB/API.
    return Future.value();
  }
}
