# Food Delivery SQL Analysis

A MySQL case study for analyzing customer behavior, restaurant performance, menu coverage, revenue, and delivery metrics from a Zomato-style relational dataset.

## Project Structure

```text
FOOD_DELIVERY_SQL_ANALYSIS/
|-- SQL_CASE_STUDY.sql
|-- zomato-schema.xlsx
|-- LICENSE
`-- README.md
```

## Expected Tables

- `users`
- `orders`
- `order_details`
- `restaurants`
- `menu`
- `food`
- `delivery_partner`

## Run

1. Create and select the database:

```sql
CREATE DATABASE IF NOT EXISTS zomato;
USE zomato;
```

2. Create the tables from `zomato-schema.xlsx`.
3. Execute `SQL_CASE_STUDY.sql`.

## Analysis Covered

- Total ordered items.
- Random customer sampling.
- Missing restaurant rating cleanup.
- Orders per customer.
- Dishes per restaurant.
- Restaurant ratings and revenue.
- Most common menu item.
- Inactive users.
- Repeat dish ordering by customer.
- Budget-friendly restaurants.
- Delivery partner salary estimate.
- Average order value.
- Delivery time and rating correlation using a MySQL-compatible Pearson formula.
- Highest revenue month.
- Strictly vegetarian restaurants.
- Customer spending ranges.

## Notes

- The script now uses explicit aliases and complete semicolons throughout.
- MySQL does not include a portable `CORR()` aggregate, so correlation is calculated manually.
- Queries are written as analysis statements; review update statements before running them on production data.
