# Kasiran (Flutter POS)

Aplikasi **kasir sederhana (Point of Sale / POS)** untuk kebutuhan UMKM seperti warung, cafe, atau toko kecil. Aplikasi ini dibuat untuk tugas kuliah dan berjalan **tanpa backend** (data disimpan lokal di perangkat).

## Fitur Aplikasi

1. **Login Page (dummy)**
	- Validasi sederhana
	- Kredensial: `admin / admin`
2. **Dashboard**
	- Total transaksi hari ini
	- Total pendapatan hari ini
3. **Manajemen Produk**
	- Tambah produk (nama, harga, stok)
	- Edit produk
	- Hapus produk
	- Penyimpanan lokal menggunakan **Hive**
4. **Transaksi Kasir**
	- Pilih produk
	- Tambahkan ke keranjang
	- Hitung total otomatis
	- Input jumlah bayar
	- Hitung kembalian otomatis
	- Simpan transaksi + kurangi stok
5. **Riwayat Transaksi**
	- List transaksi
	- Detail transaksi (item, total, bayar, kembalian)
6. **Laporan Sederhana**
	- Total penjualan harian (hari ini)

## Teknologi yang Digunakan

- Flutter (stable terbaru)
- Dart
- State management: **Provider**
- Local database: **Hive**
- Utility: `intl` untuk format Rupiah & tanggal

## Struktur Folder (lib)

```
lib/
  models/
  services/
  providers/
  screens/
  widgets/
  utils/
  main.dart
```

## Cara Menjalankan Project

1. Pastikan Flutter sudah ter-install:
	- Cek dengan `flutter --version`
2. Masuk ke folder project:
	- `cd pos_kasir_umkm`
3. Install dependency:
	- `flutter pub get`
4. Jalankan aplikasi:
	- `flutter run`

Catatan Windows: jika muncul error symlink saat build plugin, aktifkan **Developer Mode** di Windows Settings.

## Link

- Github: https://github.com/USERNAME/REPO (placeholder)
- APK: https://drive.google.com/FILE (placeholder)
- Online Emulator: https://appetize.io/ (placeholder)

## Pengujian Aplikasi

| No | Fitur yang diuji | Skenario pengujian | Hasil yang diharapkan | Hasil aktual | Status (Berhasil/Gagal) |
|---:|---|---|---|---|---|
| 1 | Login | Input `admin / admin` lalu tekan **Masuk** | Masuk ke Dashboard | (isi saat pengujian) | (isi) |
| 2 | Login | Input username/password salah | Muncul pesan login gagal, tetap di halaman login | (isi saat pengujian) | (isi) |
| 3 | Produk | Tambah produk (nama terisi, harga & stok angka valid) | Produk tersimpan dan muncul di daftar | (isi saat pengujian) | (isi) |
| 4 | Kasir | Checkout dengan jumlah bayar < total | Ditolak dengan pesan **Uang bayar kurang** | (isi saat pengujian) | (isi) |
| 5 | Kasir + Riwayat | Checkout sukses lalu buka Riwayat | Transaksi tersimpan, muncul di Riwayat, stok berkurang | (isi saat pengujian) | (isi) |
| 6 | Produk | Hapus produk dari daftar | Produk hilang dari daftar | (isi saat pengujian) | (isi) |
