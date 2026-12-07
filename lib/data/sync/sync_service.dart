// TODO: Implementasi service sinkronisasi offline -> server.
//
// Tugas:
// - Mendeteksi state offline/online
// - Sinkronkan data yang belum tersinkronkan
// - Handle conflict (local vs server)
// - Batch upload data transaksi
// - Report status sinkronisasi ke UI
//
// Alur:
// 1. Cek network connectivity
// 2. Siapkan queue data yang masih offline
// 3. Upload batch ke server
// 4. Handle error & retry
// 5. Report status
