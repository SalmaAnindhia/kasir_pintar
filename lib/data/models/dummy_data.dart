library kasir_pintar;

/// Data dummy (dummy data) untuk aplikasi Kasir Pintar.
///
/// Menggantikan data asli sampai ada backend/API. Semua layar membacanya.

class Product {
  final String id;
  final String name;
  final String category;
  final double price;
  final int stock;
  final String image;

  Product({
    required this.id,
    required this.name,
    required this.category,
    required this.price,
    required this.stock,
    this.image = 'assets/images/product.png',
  });

  double get subtotal => price;
}

class TransactionItem {
  final Product product;
  final int quantity;

  TransactionItem({required this.product, required this.quantity});

  double get total => product.price * quantity;
}

class Transaction {
  final String id;
  final DateTime date;
  final double total;
  final String status;
  final List<TransactionItem> items;

  Transaction({
    required this.id,
    required this.date,
    required this.total,
    required this.status,
    required this.items,
  });

  String get formattedDate =>
      '${date.day}/${date.month}/${date.year} ${date.hour}:${date.minute.toString().padLeft(2, '0')}';
}

/// Data produk tetap (dummy).
final List<Product> kAllProducts = [
  Product(id: 'p1', name: 'Kopi Espresso', category: 'Minuman', price: 25000, stock: 120),
  Product(id: 'p2', name: 'Kopi Susu', category: 'Minuman', price: 28000, stock: 80),
  Product(id: 'p3', name: 'Cappuccino', category: 'Minuman', price: 30000, stock: 60),
  Product(id: 'p4', name: 'Teh Tarik', category: 'Minuman', price: 18000, stock: 90),
  Product(id: 'p5', name: 'Roti Bakar', category: 'Makanan', price: 15000, stock: 40),
  Product(id: 'p6', name: 'Sandwich Tuna', category: 'Makanan', price: 22000, stock: 35),
  Product(id: 'p7', name: 'Brownies', category: 'Makanan', price: 12000, stock: 50),
  Product(id: 'p8', name: 'Kohe Boba', category: 'Minuman', price: 22000, stock: 45),
  Product(id: 'p9', name: 'Nescafe', category: 'Minuman', price: 14000, stock: 70),
  Product(id: 'p10', name: 'Croissant', category: 'Makanan', price: 16000, stock: 55),
];

/// Riwayat transaksi dummy.
final List<Transaction> kAllTransactions = [
  Transaction(
    id: 'T-0001',
    date: DateTime(2026, 11, 11, 10, 25),
    total: 142000,
    status: 'Selesai',
    items: [
      TransactionItem(product: kAllProducts[0], quantity: 2),
      TransactionItem(product: kAllProducts[3], quantity: 3),
      TransactionItem(product: kAllProducts[6], quantity: 2),
    ],
  ),
  Transaction(
    id: 'T-0002',
    date: DateTime(2026, 11, 11, 09, 10),
    total: 187000,
    status: 'Selesai',
    items: [
      TransactionItem(product: kAllProducts[1], quantity: 1),
      TransactionItem(product: kAllProducts[2], quantity: 2),
      TransactionItem(product: kAllProducts[8], quantity: 2),
    ],
  ),
  Transaction(
    id: 'T-0003',
    date: DateTime(2026, 11, 10, 18, 05),
    total: 97000,
    status: 'Selesai',
    items: [
      TransactionItem(product: kAllProducts[4], quantity: 2),
      TransactionItem(product: kAllProducts[5], quantity: 1),
      TransactionItem(product: kAllProducts[9], quantity: 1),
    ],
  ),
  Transaction(
    id: 'T-0004',
    date: DateTime(2026, 11, 10, 14, 40),
    total: 215000,
    status: 'Selesai',
    items: [
      TransactionItem(product: kAllProducts[1], quantity: 2),
      TransactionItem(product: kAllProducts[3], quantity: 2),
      TransactionItem(product: kAllProducts[6], quantity: 2),
      TransactionItem(product: kAllProducts[7], quantity: 1),
    ],
  ),
  Transaction(
    id: 'T-0005',
    date: DateTime(2026, 11, 10, 11, 30),
    total: 64000,
    status: 'Selesai',
    items: [
      TransactionItem(product: kAllProducts[2], quantity: 1),
      TransactionItem(product: kAllProducts[7], quantity: 2),
    ],
  ),
];

/// Current user (dummy auth).
class CurrentUser {
  final String name;
  final String email;
  CurrentUser({required this.name, required this.email});
}

/// Akun pengguna (dummy auth - disimpan lokal).
class UserAccount {
  final String email;
  final String password;
  final String name;

  UserAccount({
    required this.email,
    required this.password,
    required this.name,
  });
}

/// User yang login (dummy). Diganti saat ada auth real.
final CurrentUser kCurrentUser = CurrentUser(
  name: 'Andi Wijaya',
  email: 'andi@kasirpintar.co',
);
