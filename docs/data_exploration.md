# Data exploration

Source: Olist Brazilian E-Commerce (Kaggle), 9 CSV files.

## orders

- **Grain:** one row = one order (99,441 rows, 8 columns)
- **Primary key:** `order_id` (unique, no nulls)
- **Period:** 2016-09-04 to 2018-10-17

### Partition date

Partition on `order_purchase_timestamp`: it is never null and never changes.
The delivery date is empty for 2,965 orders, so it can't be used.

### Data quality issues

- 8 orders have the status `delivered` but no delivery date.
- 6 orders have a delivery date but another status.
- Both cases to cover with dbt tests.

### Traps

- `customer_id` is created per order. Use `customer_unique_id` for repeat customers.
- Zip codes must be loaded as text, or leading zeros are lost.
- Review comments contain line breaks, so `wc -l` overcounts the rows.
