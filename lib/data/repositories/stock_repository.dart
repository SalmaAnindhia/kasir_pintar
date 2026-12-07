/// Stok Repository Abstract.
///
/// Mengatur kontrak data stok barang (inventori toko).
/// Implementation sementara membaca dari dummy_data.dart.
/// Nanti diganti ke API/database tanpa mengubah UI.
///
/// Interface:
/// - List<Product> getLowStock()  // stok minim
/// - List<Product> getAll()
/// - Product? getById(String id)
/// - void add(Product product)
/// - void updateStock(String id, int quantity)
import 'package:flutter/material.dart';

import '../models/dummy_data.dart';

abstract class StockRepository {
  Future<List<Product>> getAll();

  Future<List<Product>> getLowStock();

  Future<Product?> getById(String id);

  Future<void> add(Product product);

  Future<void> updateStock(String id, int quantity);
}
