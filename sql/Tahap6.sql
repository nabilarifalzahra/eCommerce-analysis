-- create tabel dim_calendar 
CREATE TABLE `capable-arbor-516707-d9.ecommerce_analysis.dim_calendar` AS
SELECT
  d AS date_key,
  FORMAT_DATE('%Y-%m', d) AS month_key,
  EXTRACT(DAYOFWEEK FROM d) AS dow_num, -- 1 = Minggu, sampai 7 = Sabtu
  FORMAT_DATE('%A', d) AS day_name,
  EXTRACT(DAYOFWEEK FROM d) IN (1, 7) AS is_weekend,
  CASE d
    WHEN DATE '2020-11-11' THEN 'Singles Day (11.11)'
    WHEN DATE '2020-11-27' THEN 'Black Friday'
    WHEN DATE '2020-11-30' THEN 'Cyber Monday'
    WHEN DATE '2020-12-25' THEN 'Natal'
    WHEN DATE '2021-01-01' THEN 'Tahun Baru'
    WHEN DATE '2021-02-14' THEN 'Valentine'
    ELSE 'Hari biasa'
  END AS special_day
FROM UNNEST(GENERATE_DATE_ARRAY(DATE '2020-09-24', DATE '2021-02-28')) AS d;

-- create tabel events_enriched : 1 baris = satu event, +fitur turunan (20 kolom)
-- cluster : event_type, category_main, brand.
CREATE TABLE `capable-arbor-516707-d9.ecommerce_analysis.events_enriched`
CLUSTER BY event_type, category_main, brand AS
SELECT
  e.event_time,
  e.event_date,
  e.event_type,
  e.product_id,
  e.category_id,
  e.category_code,
  e.brand,
  e.price,
  e.user_id,
  e.user_session,
  e.is_price_outlier,
  
  -- fitur turunan
  SPLIT(e.category_code, '.')[OFFSET(0)] AS category_main,
  COALESCE(SPLIT(e.category_code, '.')[SAFE_OFFSET(1)], 'unknown') AS category_sub,
  CASE
    WHEN e.price < 25  THEN 'R1: < 25'
    WHEN e.price < 100 THEN 'R2: 25 - 99,99'
    WHEN e.price < 250 THEN 'R3: 100 - 249,99'
    WHEN e.price < 500 THEN 'R4: 250 - 499,99'
    ELSE 'R5: >= 500'
  END AS price_range,
  EXTRACT(HOUR FROM e.event_time) AS event_hour,
  c.month_key AS event_month,
  c.dow_num,
  c.day_name,
  c.is_weekend,
  c.special_day
FROM `capable-arbor-516707-d9.ecommerce_analysis.events_clean` AS e
LEFT JOIN `capable-arbor-516707-d9.ecommerce_analysis.dim_calendar` AS c
  ON e.event_date = c.date_key;

-- verifikasi 
SELECT
  (SELECT COUNT(*) FROM `capable-arbor-516707-d9.ecommerce_analysis.events_clean`)    AS baris_clean,
  (SELECT COUNT(*) FROM `capable-arbor-516707-d9.ecommerce_analysis.events_enriched`) AS baris_enriched,
  (SELECT COUNTIF(special_day IS NULL)
   FROM `capable-arbor-516707-d9.ecommerce_analysis.events_enriched`) AS tanpa_kalender;

-- session_funnel : satu baris = satu sesi (19 kolom)
-- cluster : session_month, start_hour
CREATE TABLE `capable-arbor-516707-d9.ecommerce_analysis.session_funnel`
CLUSTER BY session_month, start_hour
AS
WITH s AS (
  SELECT
    user_session,
    ANY_VALUE(user_id) AS user_id,
    MIN(event_time) AS session_start,
    COUNTIF(event_type = 'view') AS n_view,
    COUNTIF(event_type = 'cart') AS n_cart,
    COUNTIF(event_type = 'purchase') AS n_purchase,
    COUNT(DISTINCT product_id) AS n_product,
    ROUND(AVG(price), 2) AS avg_price,
    ROUND(SUM(IF(event_type = 'purchase', price, 0)), 2) AS revenue
  FROM `capable-arbor-516707-d9.ecommerce_analysis.events_enriched`
  GROUP BY user_session
)
SELECT
  s.user_session,
  s.user_id,
  s.session_start,
  DATE(s.session_start) AS session_date,
  EXTRACT(HOUR FROM s.session_start) AS start_hour,
  c.month_key AS session_month,
  c.dow_num,
  c.day_name,
  c.is_weekend,
  c.special_day,
  s.n_view,
  s.n_cart,
  s.n_purchase,
  s.n_product,
  s.avg_price,
  s.revenue,
  IF(s.n_view > 0, 1, 0) AS has_view,
  IF(s.n_cart > 0, 1, 0) AS has_cart,
  IF(s.n_purchase > 0, 1, 0) AS has_purchase
FROM s
JOIN `capable-arbor-516707-d9.ecommerce_analysis.dim_calendar` AS c
  ON DATE(s.session_start) = c.date_key;

-- verifikasi session_funnel
SELECT
  COUNT(*) AS total_sesi,
  SUM(n_view + n_cart + n_purchase) AS total_event,
  SUM(has_view) AS sesi_view,
  SUM(has_cart) AS sesi_cart,
  SUM(has_purchase) AS sesi_purchase,
  (SELECT COUNT(*) FROM (
     SELECT user_session
     FROM `capable-arbor-516707-d9.ecommerce_analysis.events_enriched`
     GROUP BY user_session
     HAVING COUNT(DISTINCT user_id) > 1)) AS sesi_multi_user
FROM `capable-arbor-516707-d9.ecommerce_analysis.session_funnel`;
