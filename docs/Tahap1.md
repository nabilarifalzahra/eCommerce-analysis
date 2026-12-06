## Evaluasi Kasus dan Definisi Masalah (Tahap 1)

### 1.1 Latar Belakang
Toko elektronik online merekam setiap interaksi pengunjung: melihat produk, memasukkan ke keranjang, sampai membeli. Rekaman ini menunjukkan di tahap mana calon pembeli berhenti, sesuatu yang tidak terlihat dari data transaksi saja.

Sebagian besar kunjungan ke toko online tidak berakhir dengan pembelian, dan peluang membeli berbeda antar kunjungan (Moe & Fader, 2004). Pada dataset yang dipakai, hanya 37.346 dari 885.129 *event* (**4,22%**) berupa *purchase*, sedangkan **89,68%** berupa *view*. Karena itu pengelola toko perlu mengukur konversi tiap tahap, bukan hanya total penjualan.

Project ini menganalisis log perilaku sebuah toko elektronik online untuk mengukur funnel pembelian, membandingkan performa kategori, merek, dan rentang harga, serta menemukan waktu aktivitas tertinggi. **Rumusan masalahnya:** *pada tahap, kelompok produk, dan waktu mana toko paling banyak kehilangan calon pembeli?*

### 1.2 Pertanyaan Analisis dan Indikator

| No | Pertanyaan Analisis | KPI / Metrik | Jenis Analisis |
| :--- | :--- | :--- | :--- |
| **Q1** | Berapa konversi sesi dari *view* ke *cart* sampai *purchase*, dan di tahap mana penurunan terbesar? | *View-to-cart rate*, *cart-to-purchase rate*, *view-to-purchase rate* | Deskriptif |
| **Q2** | Bagaimana perbedaan performa menurut kategori, merek, dan rentang harga? | *Conversion rate*, jumlah pembelian, pendapatan | Deskriptif dan Diagnostik |
| **Q3** | Bagaimana aktivitas dan konversi berubah menurut jam, hari, dan bulan? | Jumlah sesi, jumlah pembelian, *conversion rate* per waktu | Diagnostik |

Istilah konversi dipakai dengan tiga definisi berbeda dan selalu disebut jelas pada hasil:

| Ukuran | Rumus | Dipakai pada | Nilai Toko |
| :--- | :--- | :--- | :--- |
| *Conversion rate* sesi | sesi dengan *purchase* / seluruh sesi | A6, A7, dashboard V1 dan V7 | **4,96%** |
| *View-to-purchase* sesi | sesi *view* dan *purchase* / sesi dengan *view* | A1 | **4,57%** |
| *Purchase per view* (berbasis *event*) | *event purchase* / *event view* | A3, A4, A5 | **4,71%** |

### 1.3 Tujuan dan Manfaat
**Tujuan project:**
1. Mengukur konversi tiap tahap funnel pembelian.
2. Mengidentifikasi kategori, merek, dan rentang harga dengan performa tinggi dan rendah.
3. Menemukan pola waktu aktivitas dan pembelian.
4. Menyajikan hasil dalam dashboard interaktif.

**Manfaat:** bagi pengelola toko adalah dasar untuk menentukan prioritas perbaikan halaman produk, penempatan promosi, dan jadwal kampanye. Manfaat akademiknya adalah penerapan sembilan tahap siklus analitik big data (Erl dkk., 2016) dari awal sampai akhir.

### 1.4 Justifikasi Pendekatan Big Data
Dataset ini berukuran 100,86 MB sehingga masih bisa dibuka Pandas pada satu mesin. BigQuery dipilih karena rancangan alurnya tetap berlaku saat log bertambah, bukan karena data saat ini sudah melampaui kemampuan satu komputer.

| Pertimbangan | Penjelasan |
| :--- | :--- |
| Ukuran data dan laju pertumbuhan | 885.129 *event* dalam 158 hari (24 September 2020 sampai 28 Februari 2021), sekitar 5.600 *event* per hari. Log klik bertambah terus seiring jumlah pengunjung, dan analisis per sesi mengelompokkan data menjadi 490.398 sesi. |
| Keterbatasan alat konvensional | Satu lembar Excel hanya menampung 1.048.576 baris, dan data ini sudah mengisi 84,4% kapasitasnya sebelum kolom turunan ditambahkan. Pandas memuat seluruh data ke memori: CSV 100,86 MB menjadi 365,09 MB di memori (3,6 kali), dan proses *cleaning* menaikkan memori proses dari 521,8 MB menjadi 1.009,4 MB. |
| Manfaat platform yang dipilih | BigQuery memisahkan penyimpanan dan komputasi, memproses SQL secara paralel, menyimpan tabel analitik yang dipakai ulang, dan terhubung langsung ke Looker Studio. |
| Biaya dan kelayakan | Free tier BigQuery mencakup 10 GB penyimpanan dan 1 TB query per bulan, jauh di atas kebutuhan project ini. Project memakai BigQuery Sandbox (tanpa penagihan) yang menerapkan masa kedaluwarsa otomatis pada tabel dan partisi, sehingga tabel dibuat tanpa partisi dan data bersih juga disimpan sebagai Parquet (24,12 MB) sebagai cadangan. |

---
