## Pemanfaatan Hasil (Tahap 9)

### 9.1 Insight Utama

| No | Temuan | Bukti (Angka / Visual) | Makna atau Penyebab | Rekomendasi |
| :--- | :--- | :--- | :--- | :--- |
| 1 | Penurunan terbesar funnel ada pada tahap *view* ke *cart* | A1: 488.360 sesi *view* menjadi 41.256 sesi *cart* (8,45%), sehingga 91,55% berhenti. *Cart-to-purchase* 50,31%, *view-to-purchase* 4,57%. 3.582 sesi *purchase* (14,71%) tanpa *cart* | Sebagian besar pengunjung hanya menjelajah/membandingkan produk, sedangkan setelah masuk keranjang separuh sesi membeli. Pembelian tanpa *cart* menunjukkan jalur beli langsung atau *event* tidak tercatat | **Tim produk & UX:** perbaiki halaman produk (info harga, stok, tombol keranjang) dan uji A/B.<br>**Tim marketing:** rancang pengingat bagi pengunjung yang meninggalkan keranjang (20.508 sesi) |
| 2 | Kategori `computers` menyumbang 72,76% pendapatan, tetapi 37,48% *cart*-nya tidak berujung *purchase* | A2: `3.728.835,55` dari total `5.125.113,92` dengan 16.870 pembelian. A5: *cart-to-purchase* 62,52% (`stationery` 90,29%, `appliances` 75,02%); 26.982 *cart* menjadi 16.870 *purchase* | Pendapatan sangat bergantung pada satu kategori bernilai rata-rata 221,03 per pembelian; tiap kenaikan 1 poin *cart-to-purchase* setara ~270 pembelian atau ~59,6 ribu pendapatan | **Tim marketing & merchandising:** prioritaskan perbaikan *checkout* dan pengingat keranjang untuk `computers`, lalu uji A/B |
| 3 | Kategori `appliances`, `auto`, dan `construction` memiliki konversi di bawah rata-rata toko | A5: rata-rata toko 4,71%; `appliances` 2,32% (38.938 *view*, *view-to-cart* 3,09%), `auto` 3,32%, `construction` 3,48%. Tujuh dari sembilan kategori berlabel di bawah rata-rata | Pengunjung banyak melihat tetapi jarang menambah ke keranjang. Pada `appliances` 75,02% *cart* berlanjut ke *purchase*, sehingga masalah diduga di tahap awal | **Tim merchandising:** tinjau halaman, harga, dan kelengkapan informasi produk ketiga kategori, lalu ukur ulang *view-to-cart* |
| 4 | Pendapatan terkonsentrasi pada beberapa merek, terutama di `auto` dan `computers` | A3: `msi`, `gigabyte`, `palit` = 37,17% pendapatan merek berlabel; 10 teratas 64,45%. A8: `pioneer` 39,99% pada `auto`, `electronics` tersebar (3 teratas 28,08%). `sapphire` konversi 11,44%, `powercolor` 7,76% | Masalah stok atau harga pada satu merek teratas berdampak besar; merek konversi tinggi dengan *view* rendah bisa berasal dari pembeli berniat spesifik | **Tim pengadaan:** jaga ketersediaan `msi`, `gigabyte`, dan `palit`.<br>**Tim merchandising:** uji tambahan eksposur `sapphire` & `powercolor` dengan A/B, kurangi ketergantungan pada `pioneer` di `auto` |
| 5 | Rentang harga 250 sampai < 500 paling bernilai, dan 500 ke atas paling sulit dikonversi | A4: `R4` konversi 5,11% dan 38,93% pendapatan dari 14,79% pembelian. `R5` konversi 3,90% (18,72% pendapatan). `R2` 36,55% pembelian (13,75% pendapatan) | Pendapatan ditentukan produk menengah ke atas, volume oleh produk murah. Produk ≥ 500 memerlukan pertimbangan lebih panjang | **Tim marketing:** tempatkan promosi utama di rentang 250–<500.<br>**Tim produk:** tambahkan spesifikasi & garansi untuk rentang ≥ 500 |
| 6 | Konversi naik Sep–Jan lalu turun tipis; hari kerja dan jam 05–12 UTC paling kuat; hanya Singles Day melonjak | A7b: konversi 4,13% (Sep) → 5,57% (Jan) → 5,51% (Feb); Jan+Feb = 55,45% pendapatan. A7a: Senin 3.352 sesi/hari vs Sabtu 2.815. A6: puncak jam 09–12 UTC (konversi tertinggi jam 09: 5,48%, terendah jam 01: 3,69%). A7c: Singles Day +35,8% sesi & +30,9% pendapatan; Black Friday 4,19% | Aktivitas dan konversi berubah menurut waktu; pada jam 18 UTC trafik tinggi (27.322 sesi) namun konversi hanya 4,56% | **Tim marketing:** pusatkan kampanye pada hari kerja, Singles Day, dan jam 05–12 UTC (konversi ke waktu lokal); evaluasi anggaran Black Friday dan konversi sore–malam |

### 9.2 Jawaban atas Pertanyaan Analisis

| Pertanyaan | Jawaban Singkat Berbasis Data |
| :--- | :--- |
| **Q1.** Berapa konversi sesi dari *view* ke *cart* sampai *purchase*, dan di tahap mana penurunan terbesar? | *View-to-cart* **8,45%**, *cart-to-purchase* **50,31%**, dan *view-to-purchase* **4,57%** dari 490.398 sesi (A1). Penurunan terbesar ada pada *view* ke *cart*: **91,55%** sesi *view* tidak menambah produk ke keranjang. |
| **Q2.** Bagaimana perbedaan performa menurut kategori, merek, dan rentang harga? | **Kategori:** `computers` menyumbang 72,76% pendapatan dengan konversi 6,18% per *view*, sedangkan `appliances` (2,32%), `auto` (3,32%), dan `construction` (3,48%) di bawah rata-rata toko 4,71% (A2, A5). **Merek:** `msi` (14,20%), `gigabyte` (12,28%), dan `palit` (10,69%) teratas (A3), dan `pioneer` menguasai 39,99% pendapatan merek berlabel di `auto` (A8). **Harga:** rentang 250 sampai < 500 memberi 38,93% pendapatan dengan konversi tertinggi 5,11%, sedangkan ≥ 500 memiliki konversi terendah 3,90% (A4). |
| **Q3.** Bagaimana aktivitas dan konversi berubah menurut jam, hari, dan bulan? | **Bulan:** konversi naik dari 4,13% (Sep 2020) sampai 5,57% (Jan 2021) lalu 5,51% (Feb 2021); sesi/hari tertinggi November 2020 (3.591) dan pendapatan tertinggi Januari 2021 (`1.503.661,54`) (A7b). **Hari:** Senin 3.352 sesi/hari dan Sabtu 2.815, konversi 4,80%–5,11% (A7a). **Jam:** sesi memuncak pada jam 09–12 UTC (sampai 29.801/jam), konversi tertinggi 5,48% (jam 09) dan terendah 3,69% (jam 01) (A6). **Tanggal khusus:** hanya Singles Day yang melonjak (A7c). |

### 9.3 Rekomendasi Tindakan
- **Tim produk dan UX:** perbaiki halaman produk untuk menaikkan *view-to-cart* dari 8,45% dan sederhanakan *checkout* (insight 1). Uji setiap perubahan dengan *A/B test* dan ukur ulang memakai definisi KPI pada Bab 1.2.
- **Tim marketing:** terapkan pengingat keranjang bagi 20.508 sesi *cart* yang tidak membeli, dengan prioritas kategori `computers` (insight 1 dan 2). Pusatkan promosi pada rentang harga 250 sampai kurang dari 500 (insight 5), jadwalkan kampanye pada hari kerja, Singles Day, dan jam 05 sampai 12 UTC, evaluasi ulang anggaran Black Friday, dan tinjau konversi rendah pada sore sampai malam UTC (insight 6).
- **Tim merchandising dan pengadaan:** tinjau halaman dan harga `appliances`, `auto`, dan `construction` (insight 3). Jaga ketersediaan `msi`, `gigabyte`, dan `palit` yang menyumbang 37,17% pendapatan merek berlabel, kurangi ketergantungan pada `pioneer` di `auto` (39,99%), dan uji eksposur lebih untuk `sapphire` dan `powercolor` (insight 4).
- **Tim data:** catat *event cart* pada jalur beli langsung (3.582 sesi *purchase* tanpa *cart*), lengkapi `brand` dan `category_code` yang kosong (24,00% dan 26,69% baris *clean*), dan simpan zona waktu toko agar analisis jam dapat disesuaikan.

### 9.4 Keterbatasan dan Pengembangan
- **Cakupan:** hanya satu toko pada 24 September 2020 sampai 28 Februari 2021 (September hanya mulai tanggal 24).
- **Kualitas data:** 24,00% baris berlabel `brand` `unknown` dan 26,69% `category_code` `unknown` (`unknown` menyumbang 9,64% pendapatan).
- **Definisi funnel:** dihitung per sesi (dapat terpotong di awal/akhir periode); terdapat 3.582 sesi *purchase* tanpa *cart* dan 2.032 tanpa *view*.
- **Ukuran konversi:** tiga definisi konversi dipakai sehingga angkanya tidak boleh dibandingkan langsung.
- **Konsentrasi:** kategori `computers` menyumbang 72,76% pendapatan sehingga agregat toko banyak ditentukan satu kategori.
- **Pendapatan:** tidak ada kolom jumlah barang, diskon, ongkos kirim, pengembalian, atau mata uang (diasumsikan 1 unit per *event purchase*).
- **Waktu:** seluruh analisis memakai UTC; setiap tanggal khusus hanya satu hari sehingga berupa petunjuk, bukan bukti sebab-akibat.
- **Outlier harga:** 7,49% baris berada di atas batas IQR 436,54 dan hanya ditandai.
- **Model ML:** daya prediksi lemah (ROC AUC 0,577) dan terdapat risiko kebocoran data ringan pada fitur agregat sesi.
- **Performa query (7.3):** tidak terkontrol dan dapat dipengaruhi *cache*.
- **Alat:** Pandas memakai memori ~3,6× ukuran CSV, BigQuery Sandbox membatasi partisi, dan Looker Studio tidak memiliki grafik funnel bawaan.
- **Pengembangan:** analisis kategori per bulan untuk menjelaskan lonjakan Januari–Februari, perbaikan fitur model ML (produk & durasi sesi), pemindahan *cleaning* ke BigQuery SQL/PySpark, integrasi data kampanye pemasaran, uji A/B, dan analisis riwayat kunjungan per pengguna.

### 9.5 Refleksi Etika
- **Privasi:** `user_id` dan `user_session` adalah pengenal semu; tidak ada nama, kontak, atau alamat.
- **Anonimisasi:** tidak ada re-identifikasi pengguna atau penggabungan dengan data identitas; dashboard hanya menampilkan agregat.
- **Bias data:** hasil mewakili satu toko pada satu periode; ~seperempat data tanpa merek/kategori dapat memengaruhi hasil per merek/kategori.
- **Keamanan data:** tidak ada kunci atau kredensial disimpan di repository (otentikasi BigQuery lewat login Colab), dan akses dashboard dibatasi sebagai penampil.
- **Atribusi:** dataset dan REES46 dicantumkan di laporan, repository, dan dashboard sesuai ketentuan penggunaan.

---
