-- A1 (Q1) : funnel sesi view > cart > purchase
-- penyebut view-to-cart dan view-to-purchase = sesi yang punya view
-- penyebut cart-to-purchase = sesi yang punya cart
-- purchase_tanpa_cart menguji dugaan pembelian tanpa event cart
SELECT
  COUNT(*) AS total_sesi,
  SUM(has_view) AS sesi_view,
  SUM(has_cart) AS sesi_cart,
  SUM(has_purchase) AS sesi_purchase,
  SUM(has_view * has_cart) AS sesi_view_dan_cart,
  SUM(has_cart * has_purchase) AS sesi_cart_dan_purchase,
  SUM(has_view * has_purchase) AS sesi_view_dan_purchase,
  ROUND(100 * SAFE_DIVIDE(SUM(has_view * has_cart), SUM(has_view)), 2) AS view_to_cart_pct,
  ROUND(100 * SAFE_DIVIDE(SUM(has_cart * has_purchase), SUM(has_cart)), 2) AS cart_to_purchase_pct,
  ROUND(100 * SAFE_DIVIDE(SUM(has_view * has_purchase), SUM(has_view)), 2) AS view_to_purchase_pct,
  SUM(IF(has_purchase = 1 AND has_cart = 0, 1, 0)) AS purchase_tanpa_cart,
  SUM(IF(has_purchase = 1 AND has_view = 0, 1, 0)) AS purchase_tanpa_view
FROM `capable-arbor-516707-d9.ecommerce_analysis.session_funnel`;

-- A2 : performa kategori utama (10 teratas)
SELECT
  category_main,
  COUNTIF(event_type = 'view') AS n_view,
  COUNTIF(event_type = 'cart') AS n_cart,
  COUNTIF(event_type = 'purchase') AS n_purchase,
  ROUND(SUM(IF(event_type = 'purchase', price, 0)), 2) AS revenue,
  ROUND(100 * SAFE_DIVIDE(
          SUM(IF(event_type = 'purchase', price, 0)),
          SUM(SUM(IF(event_type = 'purchase', price, 0))) OVER ()), 2) AS revenue_share_pct
FROM `capable-arbor-516707-d9.ecommerce_analysis.events_enriched`
GROUP BY category_main
ORDER BY revenue DESC
LIMIT 10;

-- A3 : performa merek (10 teratas, tanpa 'unknown')
SELECT
  brand,
  COUNTIF(event_type = 'view') AS n_view,
  COUNTIF(event_type = 'cart') AS n_cart,
  COUNTIF(event_type = 'purchase') AS n_purchase,
  ROUND(SUM(IF(event_type = 'purchase', price, 0)), 2) AS revenue,
  ROUND(100 * SAFE_DIVIDE(
          SUM(IF(event_type = 'purchase', price, 0)),
          SUM(SUM(IF(event_type = 'purchase', price, 0))) OVER ()), 2) AS revenue_share_pct
FROM `capable-arbor-516707-d9.ecommerce_analysis.events_enriched`
WHERE brand != 'unknown'
GROUP BY brand
ORDER BY revenue DESC
LIMIT 10;

-- A4 : performa per rentang harga
SELECT
  price_range,
  COUNT(*) AS n_event,
  COUNTIF(event_type = 'view') AS n_view,
  COUNTIF(event_type = 'cart') AS n_cart,
  COUNTIF(event_type = 'purchase') AS n_purchase,
  ROUND(100 * SAFE_DIVIDE(COUNTIF(event_type = 'purchase'),
                          COUNTIF(event_type = 'view')), 2) AS purchase_per_view_pct,
  ROUND(SUM(IF(event_type = 'purchase', price, 0)), 2) AS revenue,
  ROUND(100 * SAFE_DIVIDE(
          SUM(IF(event_type = 'purchase', price, 0)),
          SUM(SUM(IF(event_type = 'purchase', price, 0))) OVER ()), 2) AS revenue_share_pct
FROM `capable-arbor-516707-d9.ecommerce_analysis.events_enriched`
GROUP BY price_range
ORDER BY price_range;

-- A5 : kategori dengan konversi di bawah rata-rata toko
-- rasio berbasis event (pendekatan, bukan konversi sesi)
-- hanya kategori berlabel dengan minimal 1.000 view
-- selisih_poin negatif = konversi di bawah rata-rata toko
WITH kat AS (
  SELECT
    category_main,
    COUNTIF(event_type = 'view') AS n_view,
    COUNTIF(event_type = 'cart') AS n_cart,
    COUNTIF(event_type = 'purchase') AS n_purchase
  FROM `capable-arbor-516707-d9.ecommerce_analysis.events_enriched`
  WHERE category_main != 'unknown'
  GROUP BY category_main
),
total AS (
  SELECT SAFE_DIVIDE(COUNTIF(event_type = 'purchase'),
                     COUNTIF(event_type = 'view')) AS rata_rata
  FROM `capable-arbor-516707-d9.ecommerce_analysis.events_enriched`
)
SELECT
  k.category_main,
  k.n_view, k.n_cart, k.n_purchase,
  ROUND(100 * SAFE_DIVIDE(k.n_cart, k.n_view), 2) AS view_to_cart_pct,
  ROUND(100 * SAFE_DIVIDE(k.n_purchase, k.n_cart), 2) AS cart_to_purchase_pct,
  ROUND(100 * SAFE_DIVIDE(k.n_purchase, k.n_view), 2) AS purchase_per_view_pct,
  ROUND(100 * t.rata_rata, 2) AS rata_rata_toko_pct,
  ROUND(100 * (SAFE_DIVIDE(k.n_purchase, k.n_view) - t.rata_rata), 2) AS selisih_poin
FROM kat AS k
CROSS JOIN total AS t
WHERE k.n_view >= 1000
ORDER BY selisih_poin ASC;

-- A6 : sesi dan konversi per jam (UTC)
-- conversion_rate = sesi dengan purchase / total sesi
SELECT
  start_hour,
  COUNT(*) AS total_sesi,
  SUM(has_purchase) AS sesi_purchase,
  SUM(n_purchase) AS jumlah_pembelian,
  ROUND(100 * SAFE_DIVIDE(SUM(has_purchase), COUNT(*)), 2) AS conversion_rate_pct,
  ROUND(SUM(revenue), 2) AS revenue
FROM `capable-arbor-516707-d9.ecommerce_analysis.session_funnel`
GROUP BY start_hour
ORDER BY start_hour;

-- A7 hari, bulan, dan tanggal khusus
-- a. per hari dalam seminggu
SELECT
  dow_num,
  day_name,
  COUNT(*) AS total_sesi,
  SUM(has_purchase) AS sesi_purchase,
  SUM(n_purchase) AS jumlah_pembelian,
  ROUND(100 * SAFE_DIVIDE(SUM(has_purchase), COUNT(*)), 2) AS conversion_rate_pct,
  ROUND(SUM(revenue), 2) AS revenue
FROM `capable-arbor-516707-d9.ecommerce_analysis.session_funnel`
GROUP BY dow_num, day_name
ORDER BY dow_num;

-- b. per bulan (september 2020 hanya mulai 24 September)
SELECT
  session_month,
  COUNT(DISTINCT session_date) AS jumlah_hari_data,
  COUNT(*) AS total_sesi,
  SUM(has_purchase) AS sesi_purchase,
  SUM(n_purchase) AS jumlah_pembelian,
  ROUND(100 * SAFE_DIVIDE(SUM(has_purchase), COUNT(*)), 2) AS conversion_rate_pct,
  ROUND(SUM(revenue), 2) AS revenue
FROM `capable-arbor-516707-d9.ecommerce_analysis.session_funnel`
GROUP BY session_month
ORDER BY session_month;

-- c. tanggal khusus dibanding hari biasa (rata-rata sesi per hari)
SELECT
  special_day,
  COUNT(DISTINCT session_date) AS jumlah_hari,
  COUNT(*) AS total_sesi,
  ROUND(SAFE_DIVIDE(COUNT(*), COUNT(DISTINCT session_date)), 0) AS rata_sesi_per_hari,
  SUM(n_purchase) AS jumlah_pembelian,
  ROUND(100 * SAFE_DIVIDE(SUM(has_purchase), COUNT(*)), 2) AS conversion_rate_pct,
  ROUND(SUM(revenue), 2) AS revenue
FROM `capable-arbor-516707-d9.ecommerce_analysis.session_funnel`
GROUP BY special_day
ORDER BY rata_sesi_per_hari DESC;

-- A8 : JOIN + window function
-- tiga merek teratas menurut pendapatan pada 5 kategori utama
-- berpendapatan terbesar, beserta pangsanya di dalam kategori
WITH brand_rev AS (
  SELECT
    category_main,
    brand,
    COUNTIF(event_type = 'purchase') AS n_purchase,
    SUM(IF(event_type = 'purchase', price, 0)) AS revenue
  FROM `capable-arbor-516707-d9.ecommerce_analysis.events_enriched`
  WHERE brand != 'unknown' AND category_main != 'unknown'
  GROUP BY category_main, brand
),
top_cat AS (
  SELECT category_main, SUM(revenue) AS cat_revenue
  FROM brand_rev
  GROUP BY category_main
  ORDER BY cat_revenue DESC
  LIMIT 5
),
ranked AS (
  SELECT
    b.category_main,
    b.brand,
    b.n_purchase,
    b.revenue,
    RANK() OVER (PARTITION BY b.category_main ORDER BY b.revenue DESC) AS peringkat,
    SAFE_DIVIDE(b.revenue, SUM(b.revenue) OVER (PARTITION BY b.category_main)) AS pangsa
  FROM brand_rev AS b
  JOIN top_cat AS t USING (category_main)
)
SELECT
  category_main,
  peringkat,
  brand,
  n_purchase,
  ROUND(revenue, 2) AS revenue,
  ROUND(100 * pangsa, 2) AS pangsa_pct
FROM ranked
WHERE peringkat <= 3
ORDER BY category_main, peringkat;

-- Machine Learning : regresi logistik
-- prediksi apakah sesi yang sudah punya cart berakhir dengan purchase
-- catatan : n_cart dan avg_price dihitung dari seluruh sesi, sehingga ada
-- risiko kebocoran data ringan
CREATE MODEL `capable-arbor-516707-d9.ecommerce_analysis.model_purchase_lr`
OPTIONS (
  model_type = 'LOGISTIC_REG',
  input_label_cols = ['label'],
  auto_class_weights = TRUE
) AS
SELECT
  has_purchase AS label,
  n_view,
  n_cart,
  n_product,
  avg_price,
  CAST(start_hour AS STRING) AS start_hour,
  CAST(is_weekend AS STRING) AS is_weekend
FROM `capable-arbor-516707-d9.ecommerce_analysis.session_funnel`
WHERE has_cart = 1;

-- metrik evaluasi (accuracy, precision, recall, f1_score, roc_auc)
SELECT *
FROM ML.EVALUATE(MODEL `capable-arbor-516707-d9.ecommerce_analysis.model_purchase_lr`);

-- matrik konfusi
SELECT *
FROM ML.CONFUSION_MATRIX(MODEL `capable-arbor-516707-d9.ecommerce_analysis.model_purchase_lr`);

-- untuk dashboard (bab 8)
-- funnel stage : satu baris = tanggal x tahap (visual V2)
CREATE OR REPLACE TABLE `capable-arbor-516707-d9.ecommerce_analysis.funnel_stage` AS
SELECT
  session_date,
  session_month,
  is_weekend,
  tahap,
  urutan,
  SUM(v) AS jumlah_sesi
FROM `capable-arbor-516707-d9.ecommerce_analysis.session_funnel`,
UNNEST([
  STRUCT('1. View'     AS tahap, 1 AS urutan, has_view     AS v),
  STRUCT('2. Cart'     AS tahap, 2 AS urutan, has_cart     AS v),
  STRUCT('3. Purchase' AS tahap, 3 AS urutan, has_purchase AS v)
])
GROUP BY session_date, session_month, is_weekend, tahap, urutan;

-- verifikasi 
SELECT tahap, SUM(jumlah_sesi) AS total
FROM `capable-arbor-516707-d9.ecommerce_analysis.funnel_stage`
GROUP BY tahap ORDER BY tahap;

-- top_brand_per_category : hasil A8 disimpan sebagai tabel (visual V8)
CREATE OR REPLACE TABLE `capable-arbor-516707-d9.ecommerce_analysis.top_brand_per_category` AS
WITH brand_rev AS (
  SELECT
    category_main,
    brand,
    COUNTIF(event_type = 'purchase') AS n_purchase,
    SUM(IF(event_type = 'purchase', price, 0)) AS revenue
  FROM `capable-arbor-516707-d9.ecommerce_analysis.events_enriched`
  WHERE brand != 'unknown' AND category_main != 'unknown'
  GROUP BY category_main, brand
),
top_cat AS (
  SELECT category_main
  FROM brand_rev
  GROUP BY category_main
  ORDER BY SUM(revenue) DESC
  LIMIT 5
),
ranked AS (
  SELECT
    b.category_main, b.brand, b.n_purchase, b.revenue,
    RANK() OVER (PARTITION BY b.category_main ORDER BY b.revenue DESC) AS peringkat,
    SAFE_DIVIDE(b.revenue, SUM(b.revenue) OVER (PARTITION BY b.category_main)) AS pangsa
  FROM brand_rev AS b
  JOIN top_cat   AS t USING (category_main)
)
SELECT
  category_main,
  peringkat,
  brand,
  n_purchase,
  ROUND(revenue, 2) AS revenue,
  ROUND(100 * pangsa, 2) AS pangsa_pct
FROM ranked
WHERE peringkat <= 3;
