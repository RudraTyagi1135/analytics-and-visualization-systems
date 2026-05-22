# MySQL Laptop Data Pipeline

A SQL-based data cleaning, exploratory analysis, and feature engineering pipeline for laptop product data.

## Workflow

```text
data/laptops.csv
  -> MySQL table import
  -> sql/01_data_cleaning.sql
  -> sql/02_eda_feature_engineering.sql
  -> analysis-ready laptop table
```

## Project Structure

```text
MYSQL_LAPTOP_DATA_PIPELINE/
|-- data/
|   `-- laptops.csv
|-- sql/
|   |-- 01_data_cleaning.sql
|   `-- 02_eda_feature_engineering.sql
|-- LICENSE
`-- README.md
```

## Setup

1. Create or connect to a MySQL instance.
2. Import `data/laptops.csv` into a table named `laptops`.
3. Run the scripts in order:

```sql
SOURCE sql/01_data_cleaning.sql;
SOURCE sql/02_eda_feature_engineering.sql;
```

## Cleaning Steps

- Creates a backup table before transformation.
- Renames the imported CSV index column to `id`.
- Removes fully empty rows and duplicate rows.
- Converts `Ram`, `Weight`, and `Price` into numeric fields.
- Normalizes operating system names.
- Extracts CPU brand, GPU brand, screen resolution, touchscreen flag, and IPS panel flag.

## Analysis and Feature Engineering

- Head, tail, and random sample inspection.
- Price descriptive statistics and approximate quartiles.
- IQR-based outlier detection.
- Price bucket distribution.
- Brand-level price summaries.
- Touchscreen and CPU cross-tabulation.
- Missing price imputation by company average.
- PPI and screen size feature creation.
- One-hot encoding preview for GPU brands.

## Notes

- The scripts assume MySQL 8 or later for window functions such as `NTILE`.
- `PERCENTILE_CONT` was avoided because it is not available in common MySQL installations.
- Re-running the scripts without resetting the imported table may fail on repeated `ALTER TABLE ADD COLUMN` statements.
