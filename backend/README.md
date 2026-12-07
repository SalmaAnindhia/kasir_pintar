# Backend - Catatan Skema & Endpoint

> Fokus tugas: **kerangka** koneksi backend. Implementasi API/newsgroup belum dilakukan.

## Struktur Proyek
```
backend/
  README.md
  (skema database, dokumentasi endpoint, tools lokal: Postman/Swagger, dsb.)
```

## Skema Data (Data Model untuk UI)

### Product (Produk)
| Field | Tipe | Deskripsi |
|-------|------|-----------|
| id | String | ID unik produk |
| name | String | Nama produk |
| category | String | Kategori (Kopi, Non-Kopi, Makanan, Snack) |
| price | int | Harga jual |
| stock | int | Stok tersisa |
| image | String | URL/gambar produk |

### Transaction (Transaksi)
| Field | Tipe | Deskripsi |
|-------|------|-----------|
| id | String | ID unik transaksi |
| date | DateTime | Waktu transaksi |
| total | double | Total pembayaran |
| status | String | Selesai, Menunggu, Gagal |
| items | List<TransactionItem> | Daftar item belanja |

### TransactionItem (Item Transaksi)
| Field | Tipe | Deskripsi |
|-------|------|-----------|
| productId | String | ID produk |
| quantity | int | Jumlah |
| price | double | Harga per unit |

### Stock (Stok)
| Field | Tipe | Deskripsi |
|-------|------|-----------|
| id | String | ID unik |
| quantity | int | Jumlah stok |
| lastUpdated | DateTime | Waktu update terakhir |

## Endpoint API (placeholder)
| Method | Endpoint | Deskripsi |
|--------|----------|-----------|
| GET | /products | Daftar produk |
| GET | /products/{id} | Detail produk |
| POST | /products | Tambah produk |
| PUT | /products/{id} | Update produk |
| GET | /transactions | Daftar transaksi |
| GET | /transactions/{id} | Detail transaksi |
| POST | /transactions | Buat transaksi |
| GET | /stock | Stok barang |
| PUT | /stock/{id}/quantity | Update stok |

> Endpoint Endpoint di atas **placeholder**. Implementasi API belum tersedia.
> Konfirmasi detail endpoint dengan manajemen proyek sebelum implementasi.
