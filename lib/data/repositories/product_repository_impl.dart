/// Implementasi sementara ProductRepository.
///
/// Membaca data dari dummy_data.dart (satu arah: UI -> repo -> data).
/// Nanti diganti ke implementation API/database tanpa mengubah UI.
import '../models/dummy_data.dart';
import 'product_repository.dart';

class ProductRepositoryImpl implements ProductRepository {
  @override
  Future<List<Product>> getAll() {
    return Future.value(kAllProducts);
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
    // TODO: simpan ke DB/API. Saat ini hanya return.
    return Future.value();
  }

  @override
  Future<void> update(Product product) {
    return Future.value();
  }

  @override
  Future<void> delete(String id) {
    return Future.value();
  }
}
