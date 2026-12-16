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


## order_items

- **Grain:** one row = one item in an order (112,650 rows, 7 columns)
- **Primary key:** `order_id` + `order_item_id` (composite, unique, no nulls)
- **Link to orders:** every item has an existing order (0 orphans)
- **Partition date:** none in this table, taken from `orders` by joining on `order_id`

### Things to know

- 775 orders have no items, 767 of them `unavailable` or `canceled`.
  Use a LEFT JOIN from `orders` to keep them.
- `price` and `freight_value` are money: store them as decimal, not float.

## Other tables

| Table | Rows | Primary key |
|---|---|---|
| customers | 99,441 | `customer_id` |
| products | 32,951 | `product_id` |
| sellers | 3,095 | `seller_id` |
| payments | 103,886 | `order_id` + `payment_sequential` |
| reviews | 99,224 | `review_id` + `order_id` |
| category translation | 71 | `product_category_name` |
| geolocation | 1,000,163 | none (several points per zip prefix) |

### Things to know

- 96,096 real customers (`customer_unique_id`) for 99,441 orders.
- 610 products have no category: label them `unknown`.
- 2 categories have no English translation: use a LEFT JOIN and keep the original name.
- geolocation is left out: no business question needs it, and joining it would multiply rows.