# Analisis Perilaku Pengunjung, Konversi Funnel Pembelian, dan Performa Produk pada Toko Elektronik Online Menggunakan Google BigQuery dan Looker Studio

Proyek analitik Big Data *end-to-end* berbasis **9 tahap siklus analitik Big Data (Erl et al., 2016)** untuk mengidentifikasi di tahap, kelompok produk, dan waktu mana sebuah toko elektronik online paling banyak kehilangan calon pembeli.

- **Dataset:** [eCommerce events history in electronics store — Kaggle / REES46](https://www.kaggle.com/datasets/mkechinov/ecommerce-events-history-in-electronics-store) (`events.csv`, 100,86 MB, 885.129 *event*, 24 Sep 2020 – 28 Feb 2021 UTC)
- **Dashboard Interaktif:** [Looker Studio — Visitor Behavior Analysis Dashboard](https://datastudio.google.com/reporting/a12b7c91-939d-4054-9257-6f0bd9490442)
- **Tech Stack:** Python (Pandas, KaggleHub) · Google Colab · Google BigQuery & BigQuery ML · Apache Parquet · Looker Studio

---

## 1. Masalah & Tujuan Analisis
Dari **885.129 *event*** perilaku pengunjung selama 158 hari, **89,68%** berupa penelusuran produk (*view*), **6,10%** penambahan ke keranjang (*cart*), dan hanya **4,22%** berupa transaksi pembelian (*purchase*). Proyek ini dirancang untuk menjawab tiga pertanyaan utama:
1. **Q1 (Funnel):** Berapa konversi sesi dari *view → cart → purchase*, dan di tahap mana penurunan terbesar terjadi?
2. **Q2 (Produk):** Bagaimana perbedaan performa menurut kategori, merek, dan rentang harga?
3. **Q3 (Waktu):** Bagaimana pola aktivitas dan konversi berubah menurut jam, hari, bulan, dan tanggal khusus?

---

## 2. Arsitektur & Alur Pipeline Data

```text
KaggleHub (events.csv: 885.129 baris, 100,86 MB)
   │
   ▼
[Raw Layer]       BigQuery: ecommerce_analysis.events (885.129 baris)
   │
   ▼  Validasi & Cleaning (Pandas di Colab: 29,45 detik)
[Clean Layer]     BigQuery: events_clean (884.312 baris) + Parquet (24,12 MB, -76,1%)
   │
   ▼  Enrichment & Agregasi (BigQuery SQL + dim_calendar 158 hari)
[Analytics Layer] events_enriched (884.312 baris) & session_funnel (490.398 sesi)
   │
   ├──► [Analisis & ML]  8 Query SQL (A1–A8) + Regresi Logistik BigQuery ML
   └──► [Visualisasi]    Dashboard Looker Studio (8 Visual, 6 Filter)
```

- **Pembersihan Data:** Menghapus 165 baris tanpa `user_session` dan 652 duplikat persis, mengisi nilai kosong pada `brand` (24,00%) dan `category_code` (26,69%) dengan `'unknown'`, serta menandai 66.308 *outlier* harga (`> 436,54` batas atas IQR) pada `is_price_outlier` tanpa menghapusnya.
- **Optimasi BigQuery Sandbox:** Karena BigQuery Sandbox menghapus partisi historis secara otomatis, tabel dioptimasi dengan ***clustering*** (`event_date`, `event_type`, `brand`, `session_month`, `start_hour`) dan tabel pra-agregasi `session_funnel`, yang memangkas data terproses dari **15,5 MB → 11,2 MB (-27,7%)** dan waktu eksekusi dari **0,25 detik → 0,08 detik (-68%)**.

---

## 3. Temuan Utama (Q1–Q3) & Pemodelan

### Q1 — Funnel Pembelian (`490.398` Sesi)
- **Titik drop-off terbesar ada di tahap *view → cart*:** Dari 488.360 sesi dengan *view*, hanya **8,45%** (41.256 sesi) yang berlanjut ke *cart* (**91,55% berhenti**).
- Setelah produk masuk ke keranjang, **50,31%** sesi berakhir dengan pembelian.
- Sebanyak **3.582 sesi *purchase* (14,71%)** terjadi tanpa *event cart* (indikasi jalur beli langsung atau pencatatan *event* yang terlewat).

### Q2 — Performa Kategori, Merek & Rentang Harga (`Total Pendapatan: 5.125.113,92`)
- **Kategori:** `computers` menyumbang **72,76% pendapatan** (`3.728.835,55`), tetapi **37,48%** *event cart*-nya tidak berujung pembelian. Kategori `appliances` (2,32%), `auto` (3,32%), dan `construction` (3,48%) memiliki konversi di bawah rata-rata toko (**4,71%**).
- **Merek:** Tiga merek teratas (**msi** 14,20%, **gigabyte** 12,28%, **palit** 10,69%) menguasai **37,17%** pendapatan merek berlabel, sementara **sapphire** mencatat konversi tertinggi (**11,44%**). Di kategori `auto`, `pioneer` mendominasi 39,99%, sedangkan `electronics` tersebar merata.
- **Rentang Harga:** Segmen **R4 (`250–<500`)** mencatat konversi tertinggi (**5,11%**) dan menyumbang porsi pendapatan terbesar (**38,93%**). Segmen **R5 (`>=500`)** memiliki konversi terendah (**3,90%**).

### Q3 — Pola Waktu (UTC)
- **Jam:** Trafik dan pendapatan memuncak pada **09–12 UTC** (konversi tertinggi jam 09 sebesar **5,48%**, terendah jam 01 sebesar **3,69%**).
- **Hari & Bulan:** Hari kerja lebih ramai daripada akhir pekan (Senin 3.352 sesi/hari vs Sabtu 2.815). Konversi bulanan naik dari **4,13%** (Sep 2020) menjadi **5,57%** (Jan 2021) dan **5,51%** (Feb 2021).
- **Tanggal Khusus:** Hanya **Singles Day (11.11)** yang menunjukkan lonjakan jelas (**+35,8%** sesi, **+30,9%** pendapatan), sedangkan *Black Friday* tidak melonjak.

### Pemodelan BigQuery ML
Model regresi logistik (`model_purchase_lr`) pada 41.270 sesi *cart* menghasilkan **ROC AUC 0,577** dan *accuracy* **55,6%**. Daya prediksi dinilai lemah sehingga belum layak untuk keputusan operasional tanpa fitur tambahan (misalnya kategori/merek di keranjang dan durasi sesi).

---

## 4. Dashboard Looker Studio
Dashboard menyajikan **8 komponen visual (`V1`–`V8`)** dengan **6 filter interaktif** (rentang tanggal, kategori utama, merek, rentang harga, hari kerja/akhir pekan, dan tanggal khusus):
- `V1`: Scorecard KPI utama (490.398 sesi, 37.343 pembelian, pendapatan 5.125.113,92, konversi sesi 4,96%)
- `V2`: Funnel sesi (*view → cart → purchase*)
- `V3` & `V5`: Grafik kombinasi pendapatan dan konversi per kategori & rentang harga
- `V4` & `V8`: Top 10 merek berdasarkan pendapatan & Top 3 merek per kategori
- `V6`: Heatmap pivot sesi menurut jam dan hari
- `V7`: Tren bulanan sesi dan *conversion rate*

---

## 5. Rekomendasi Utama & Keterbatasan
- **Produk & UX:** Perbaiki halaman produk (info harga, stok, tombol *cart*) untuk menaikkan *view-to-cart* dari 8,45% dan sederhanakan *checkout*, lalu validasi dengan *A/B testing*.
- **Marketing:** Jalankan pengingat keranjang untuk **20.508 sesi *cart*** terbengkalai (prioritas kategori `computers`), pusatkan promo pada rentang harga **`250–<500`**, jadwalkan kampanye pada hari kerja, Singles Day, dan jam 05–12 UTC, serta evaluasi anggaran *Black Friday*.
- **Merchandising & Data:** Tinjau halaman/harga `appliances`, `auto`, dan `construction`; jaga stok `msi`, `gigabyte`, `palit`; catat *event cart* pada jalur beli langsung; dan lengkapi label kosong serta zona waktu lokal toko.
- **Keterbatasan & Etika:** Data mencakup 1 toko (waktu UTC, tanpa info unit/diskon/ongkir, ~24–27% berlabel `unknown`). Seluruh analisis menggunakan pengenal semu tanpa PII, hanya menampilkan data agregat, dan tidak menyimpan kredensial di repositori.

---

> **Atribusi:** Dataset *eCommerce events history in electronics store* oleh **Michael Kechinov / REES46 Marketing Platform** digunakan untuk keperluan akademik (non-komersial).
