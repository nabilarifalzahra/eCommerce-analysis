## Identifikasi Data (Tahap 2)

### 2.1 Sumber Data

| Aspek | Keterangan |
| :--- | :--- |
| Nama dataset | *eCommerce events history in electronics store* |
| Penyedia dan tautan | Michael Kechinov / REES46 Marketing Platform, https://www.kaggle.com/datasets/mkechinov/ecommerce-events-history-in-electronics-store |
| Lisensi dan ketentuan penggunaan | *Data files © Original Authors*. Digunakan untuk tugas kuliah (non-komersial) dengan mencantumkan Michael Kechinov dan REES46 sebagai sumber |
| Rentang waktu dan cakupan | 24 September 2020 11:57:06 sampai 28 Februari 2021 23:59:09 (UTC), 158 hari, satu toko elektronik online |
| Format | CSV, satu berkas yaitu `events.csv`, 100,86 MB |
| Struktur | Terstruktur (log *event*) |

### 2.2 Bukti Karakteristik 5V

| V | Bukti pada Dataset | Memenuhi |
| :--- | :--- | :--- |
| **Volume** | 885.129 baris, 100,86 MB | Ya |
| **Velocity** | Diproses secara *batch*. Sumber aslinya log klik yang terbentuk terus-menerus, tetapi berkas ini tidak diperbarui secara *streaming* | Sebagian |
| **Variety** | 9 kolom bertipe waktu, kategorikal, teks berhierarki, ID, dan numerik. Semuanya terstruktur | Sebagian |
| **Veracity** | `category_code` kosong 26,69%, `brand` 23,99%, `user_session` sekitar 0,02%, dan 655 duplikat persis | Ya, ada masalah kualitas nyata |
| **Value** | Mendukung keputusan perbaikan funnel, pemilihan produk promosi, dan jadwal kampanye | Ya |

### 2.3 Data Dictionary Awal

| Nama Kolom | Tipe Data | Deskripsi | Contoh Nilai |
| :--- | :--- | :--- | :--- |
| `event_time` | `TIMESTAMP` | Waktu *event* dalam UTC | `2020-09-24 11:57:06 UTC` |
| `event_type` | `STRING` | Jenis aksi: `view`, `cart`, `purchase` | `view` |
| `product_id` | `STRING` | ID produk | `1996170` |
| `category_id` | `STRING` | ID kategori | `2144415922528452715` |
| `category_code` | `STRING` | Hierarki kategori dipisah titik | `electronics.telephone` |
| `brand` | `STRING` | Nama merek | `zalman` |
| `price` | `FLOAT` | Harga produk (mata uang tidak dinyatakan pada berkas data) | `31.90` |
| `user_id` | `STRING` | ID pengguna anonim | `1515915625519388267` |
| `user_session` | `STRING` | ID sesi kunjungan | `LJuJVLEjPT` |

> **Catatan:** Tipe pada tabel di atas adalah tipe tabel *clean*. Pada tabel *raw* BigQuery (*autodetect*), `product_id`, `category_id`, dan `user_id` terbaca `INTEGER`. Kolom `is_price_outlier` dan `event_date` ditambahkan pada tabel *clean*. Karena mata uang tidak dinyatakan, harga dan pendapatan dilaporkan dalam satuan harga dataset.

### 2.4 Aspek Legal dan Etika
- Lisensi dan ketentuan penggunaan dataset dipatuhi sesuai halaman sumber.
- Data tidak memuat nama, kontak, atau alamat. `user_id` dan `user_session` adalah pengenal semu.
- Tidak dilakukan upaya mengidentifikasi ulang pengguna atau menggabungkan data dengan sumber lain yang berisi identitas.
- Dashboard hanya menampilkan angka agregat, bukan riwayat per pengguna.
- Sumber dataset dan REES46 dicantumkan di laporan, repository, dan dashboard.
- Hasil mewakili satu toko pada satu periode dan tidak digeneralisasi ke seluruh *e-commerce*.

---
