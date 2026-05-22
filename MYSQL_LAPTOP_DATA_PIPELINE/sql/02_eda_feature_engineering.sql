USE laptops;

-- 1. DATA INSPECTION: View head, tail, and random samples.
SELECT * FROM laptops ORDER BY id LIMIT 5;

SELECT * FROM laptops ORDER BY id DESC LIMIT 5;

SELECT * FROM laptops ORDER BY RAND() LIMIT 5;

-- 2. UNIVARIATE ANALYSIS: Descriptive statistics for price.
SELECT
    COUNT(Price) AS total_count,
    MIN(Price) AS min_price,
    MAX(Price) AS max_price,
    ROUND(AVG(Price), 2) AS avg_price,
    ROUND(STD(Price), 2) AS std_dev
FROM laptops;

-- Approximate quartiles using NTILE for MySQL compatibility.
WITH price_quartiles AS (
    SELECT Price, NTILE(4) OVER (ORDER BY Price) AS quartile
    FROM laptops
    WHERE Price IS NOT NULL
)
SELECT
    MAX(CASE WHEN quartile = 1 THEN Price END) AS q1,
    MAX(CASE WHEN quartile = 2 THEN Price END) AS median,
    MAX(CASE WHEN quartile = 3 THEN Price END) AS q3
FROM price_quartiles;

-- 3. OUTLIER DETECTION: Rows outside 1.5 * IQR.
WITH price_quartiles AS (
    SELECT Price, NTILE(4) OVER (ORDER BY Price) AS quartile
    FROM laptops
    WHERE Price IS NOT NULL
),
quartile_values AS (
    SELECT
        MAX(CASE WHEN quartile = 1 THEN Price END) AS q1,
        MAX(CASE WHEN quartile = 3 THEN Price END) AS q3
    FROM price_quartiles
)
SELECT l.*
FROM laptops l
CROSS JOIN quartile_values q
WHERE l.Price < q.q1 - (1.5 * (q.q3 - q.q1))
   OR l.Price > q.q3 + (1.5 * (q.q3 - q.q1));

-- 4. DATA DISTRIBUTION: Price buckets.
SELECT t.bucket, REPEAT('*', CEIL(COUNT(*) / 5)) AS distribution_bar, COUNT(*) AS laptop_count
FROM (
    SELECT
        CASE
            WHEN Price BETWEEN 0 AND 25000 THEN '0-25K'
            WHEN Price BETWEEN 25001 AND 50000 THEN '25K-50K'
            WHEN Price BETWEEN 50001 AND 75000 THEN '50K-75K'
            WHEN Price BETWEEN 75001 AND 100000 THEN '75K-100K'
            ELSE '>100K'
        END AS bucket
    FROM laptops
) t
GROUP BY t.bucket
ORDER BY MIN(
    CASE t.bucket
        WHEN '0-25K' THEN 1
        WHEN '25K-50K' THEN 2
        WHEN '50K-75K' THEN 3
        WHEN '75K-100K' THEN 4
        ELSE 5
    END
);

-- 5. BIVARIATE ANALYSIS: Price behavior across laptop brands.
SELECT
    Company,
    COUNT(*) AS laptop_count,
    MIN(Price) AS min_price,
    MAX(Price) AS max_price,
    ROUND(AVG(Price), 2) AS avg_price,
    ROUND(STD(Price), 2) AS std_price
FROM laptops
GROUP BY Company
ORDER BY avg_price DESC;

-- 6. CROSS-TABULATION: Feature counts by brand.
SELECT
    Company,
    SUM(CASE WHEN touchscreen = 1 THEN 1 ELSE 0 END) AS touchscreen_yes,
    SUM(CASE WHEN touchscreen = 0 THEN 1 ELSE 0 END) AS touchscreen_no,
    SUM(CASE WHEN cpu_brand = 'Intel' THEN 1 ELSE 0 END) AS intel_cpu,
    SUM(CASE WHEN cpu_brand = 'AMD' THEN 1 ELSE 0 END) AS amd_cpu
FROM laptops
GROUP BY Company;

-- 7. HANDLING MISSING VALUES: Impute missing prices using average price by company.
UPDATE laptops l1
JOIN (
    SELECT Company, ROUND(AVG(Price)) AS avg_price
    FROM laptops
    WHERE Price IS NOT NULL
    GROUP BY Company
) l2 ON l1.Company = l2.Company
SET l1.Price = l2.avg_price
WHERE l1.Price IS NULL;

-- 8. FEATURE ENGINEERING: PPI and screen size.
ALTER TABLE laptops ADD COLUMN ppi INT;

UPDATE laptops
SET ppi = ROUND(SQRT(POW(resolution_width, 2) + POW(resolution_height, 2)) / Inches)
WHERE resolution_width IS NOT NULL
  AND resolution_height IS NOT NULL
  AND Inches IS NOT NULL
  AND Inches > 0;

ALTER TABLE laptops ADD COLUMN screen_size VARCHAR(20) AFTER Inches;

UPDATE laptops
SET screen_size =
    CASE
        WHEN Inches < 14.0 THEN 'Small'
        WHEN Inches >= 14.0 AND Inches < 17.0 THEN 'Medium'
        ELSE 'Large'
    END;

-- 9. PREPARATION FOR MACHINE LEARNING: One-hot encoding preview.
SELECT
    gpu_brand,
    CASE WHEN gpu_brand = 'Intel' THEN 1 ELSE 0 END AS is_intel,
    CASE WHEN gpu_brand = 'AMD' THEN 1 ELSE 0 END AS is_amd,
    CASE WHEN gpu_brand = 'Nvidia' THEN 1 ELSE 0 END AS is_nvidia,
    CASE WHEN gpu_brand = 'ARM' THEN 1 ELSE 0 END AS is_arm
FROM laptops;
