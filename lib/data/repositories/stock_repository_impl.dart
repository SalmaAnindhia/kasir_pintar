/// Implementasi sementara StockRepository.
///
/// Membaca data dari dummy_data.dart.
/// Nanti diganti ke API/database tanpa mengubah UI.
import '../models/dummy_data.dart';
import 'stock_repository.dart';

class StockRepositoryImpl implements StockRepository {
  @override
  Future<List<Product>> getAll() {
    return Future.value(kAllProducts);
  }

  @override
  Future<List<Product>> getLowStock() {
    return Future.value(
      kAllProducts.where((p) => p.stock < 20).toList(),
    );
  }

  @override
  Future<Product?> getById(String id) {
    return Future.value(
      kAllProducts.firstWhere(
        (p) => p.id == id,
        orElse: () => throw StateError('Product not found: $id'),
      ),
    );
  }

  @override
  Future<void> add(Product product) {
    return Future.value();
  }

  @override
  Future<void> updateStock(String id, int quantity) {
    return Future.value();
  }
}
