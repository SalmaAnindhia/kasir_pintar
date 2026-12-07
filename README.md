# 🧾 Kasir Pro

**Aplikasi kasir (POS) pintar untuk UMKM** — cafe, warung, dan usaha makanan/minuman. Catat transaksi, pantau stok, dan lihat performa penjualan langsung dari HP.

> 🚧 Status: dalam pengembangan aktif

---

## ✨ Fitur

- **Transaksi cepat**: pilih barang, hitung total otomatis, bayar tunai, dan lihat ringkasan hasil transaksi
- **Manajemen stok**: tambah barang baru, ubah harga, dan pantau sisa stok secara real-time
- **Laporan penjualan**: rekap mingguan, bulanan, dan tahunan
- **Ranking produk terlaris**: tahu menu mana yang paling laku
- **Export ke Excel**: unduh laporan untuk pembukuan
- **Akun pengguna**: daftar, masuk, dan lupa password

## 📱 Tampilan

| Login | Home | Transaksi | Stok |
|:---:|:---:|:---:|:---:|
| <img src="img/kasir.jpg" width="180"/> | <img src="img/home.jpg" width="180"/> | 

## 📂 Struktur Proyek

```
kasir-pro/
├── lib/
│   ├── data/
│   │   ├── repository/   # penghubung UI dengan sumber data
│   │   ├── local/        # penyimpanan lokal (offline)
│   │   ├── remote/       # komunikasi dengan API backend
│   │   └── sync/         # sinkronisasi data lokal ↔ server
│   ├── models/
│   ├── screens/          # halaman: login, home, transaksi, stok, laporan
│   ├── widgets/
│   └── main.dart
├── backend/              # source code server/API
├── docs/
└── pubspec.yaml
```

## 🗺️ Roadmap

- [x] Desain UI di Figma
- [x] Kerangka frontend Flutter
- [ ] Autentikasi (login & daftar)
- [ ] Integrasi backend & sinkronisasi data
- [ ] Laporan penjualan + export Excel
- [ ] Metode pembayaran non-tunai (QRIS)
- [ ] Versi web untuk pemilik usaha
