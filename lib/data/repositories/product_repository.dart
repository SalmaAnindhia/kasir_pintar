/// Produk Repository Abstract.
///
/// Mengatur kontrak baca/tulis data produk (menu/daging).
/// Implementation sementara membaca dari dummy_data.dart.
/// Nanti tinggal diganti ke implementation API/database tanpa
/// mengubah layar (UI).
///
/// Interface:
/// - List<Product> getAll()
/// - Product? getById(String id)
/// - void add(Product product)
/// - void update(Product product)
/// - void delete(String id)
import 'package:flutter/material.dart';

import '../models/dummy_data.dart';

abstract class ProductRepository {
  Future<List<Product>> getAll();

  Future<Product?> getById(String id);

  Future<void> add(Product product);

  Future<void> update(Product product);

  Future<void> delete(String id);
}
