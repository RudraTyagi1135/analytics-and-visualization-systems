CREATE DATABASE IF NOT EXISTS laptops;

USE laptops;

-- Expected source table: laptops
-- Import data/laptops.csv into this table before running the script.

SELECT * FROM laptops;

-- 1. Create backup.
DROP TABLE IF EXISTS laptops_backup;
CREATE TABLE laptops_backup LIKE laptops;
INSERT INTO laptops_backup
SELECT * FROM laptops;

-- 2. Check number of rows.
SELECT COUNT(*) AS total_rows FROM laptops;

-- 3. Check memory consumption for reference.
SELECT
    table_name AS table_name,
    ROUND(((data_length + index_length) / 1024 / 1024), 2) AS size_mb
FROM information_schema.TABLES
WHERE table_schema = 'laptops'
  AND table_name = 'laptops';

-- 4. Rename imported CSV index column.
ALTER TABLE laptops RENAME COLUMN `Unnamed: 0` TO id;

-- 5. Drop rows where every business column is empty.
DELETE FROM laptops
WHERE Company IS NULL
  AND TypeName IS NULL
  AND Inches IS NULL
  AND ScreenResolution IS NULL
  AND Cpu IS NULL
  AND Ram IS NULL
  AND Memory IS NULL
  AND Gpu IS NULL
  AND OpSys IS NULL
  AND Weight IS NULL
  AND Price IS NULL;

-- 6. Drop duplicates.
CREATE TABLE temp_laptops AS
SELECT DISTINCT * FROM laptops;

TRUNCATE TABLE laptops;

INSERT INTO laptops
SELECT * FROM temp_laptops;

DROP TABLE temp_laptops;

-- 7. Clean RAM and convert to integer GB.
UPDATE laptops
SET Ram = REPLACE(Ram, 'GB', '');

ALTER TABLE laptops MODIFY COLUMN Ram INT;

-- 8. Clean weight and convert to numeric kg.
UPDATE laptops
SET Weight = NULL
WHERE Weight = '' OR Weight = ' ';

UPDATE laptops
SET Weight = TRIM(REPLACE(Weight, 'kg', ''))
WHERE Weight LIKE '%kg%';

ALTER TABLE laptops MODIFY COLUMN Weight DECIMAL(5, 2);

-- 9. Round price and convert to integer.
UPDATE laptops
SET Price = ROUND(Price);

ALTER TABLE laptops MODIFY COLUMN Price INT;

-- 10. Normalize high-cardinality text fields.
UPDATE laptops
SET OpSys = CASE
    WHEN OpSys LIKE 'Windows%' THEN 'Windows'
    WHEN OpSys LIKE 'macOS%' OR OpSys LIKE 'Mac OS%' THEN 'macOS'
    WHEN OpSys LIKE 'Linux%' THEN 'Linux'
    WHEN OpSys LIKE 'Chrome%' THEN 'Chrome OS'
    WHEN OpSys LIKE 'No OS%' THEN 'No OS'
    ELSE OpSys
END;

ALTER TABLE laptops ADD COLUMN cpu_brand VARCHAR(50);
ALTER TABLE laptops ADD COLUMN cpu_model VARCHAR(100);
ALTER TABLE laptops ADD COLUMN gpu_brand VARCHAR(50);
ALTER TABLE laptops ADD COLUMN resolution_width INT;
ALTER TABLE laptops ADD COLUMN resolution_height INT;
ALTER TABLE laptops ADD COLUMN touchscreen TINYINT(1);
ALTER TABLE laptops ADD COLUMN ips_panel TINYINT(1);

UPDATE laptops
SET
    cpu_brand = SUBSTRING_INDEX(Cpu, ' ', 1),
    cpu_model = TRIM(SUBSTRING_INDEX(Cpu, 'GHz', 1)),
    gpu_brand = SUBSTRING_INDEX(Gpu, ' ', 1),
    resolution_width = CAST(
        SUBSTRING_INDEX(SUBSTRING_INDEX(ScreenResolution, ' ', -1), 'x', 1) AS UNSIGNED
    ),
    resolution_height = CAST(
        SUBSTRING_INDEX(SUBSTRING_INDEX(ScreenResolution, ' ', -1), 'x', -1) AS UNSIGNED
    ),
    touchscreen = CASE WHEN ScreenResolution LIKE '%Touchscreen%' THEN 1 ELSE 0 END,
    ips_panel = CASE WHEN ScreenResolution LIKE '%IPS%' THEN 1 ELSE 0 END;

SELECT * FROM laptops;
