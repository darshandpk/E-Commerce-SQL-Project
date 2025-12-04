# E-commerce SQL Project

This repository contains a complete SQL schema, sample data, and example queries for an E-commerce application. It's designed for learning, demos, or as a starter for building a real project.

## Files included
- `README.md` — this file, with instructions and overview.
- `schema.sql` — SQL DDL statements to create all tables, constraints, and indexes.
- `data.sql` — sample `INSERT` statements to populate the database with example data.
- `final_queries.sql` — 20+ example queries (easy to advanced) that demonstrate common e-commerce reporting and transactional queries.

## Supported RDBMS
The SQL provided uses standard SQL and is compatible with **PostgreSQL** and **MySQL** with minimal changes. Notes:
- Column types use `SERIAL`/`BIGSERIAL` style for Postgres. For MySQL, you can replace `SERIAL`/`BIGSERIAL` with `INT AUTO_INCREMENT` / `BIGINT AUTO_INCREMENT` and adjust boolean types (`BOOLEAN` / `TINYINT(1)`).
- Adjust `NOW()` usage if your SQL dialect differs.

## How to use
1. Create a new database (Postgres example):
   ```sql
   CREATE DATABASE ecommerce_demo;
   \c ecommerce_demo
   ```
2. Run the schema file to create tables:
   ```bash
   psql -d ecommerce_demo -f schema.sql
   ```
3. Load sample data:
   ```bash
   psql -d ecommerce_demo -f data.sql
   ```
4. Explore queries:
   ```bash
   psql -d ecommerce_demo -f final_queries.sql
   ```

## Schema overview (short)
- `users` — customers and basic account info.
- `addresses` — shipping/billing addresses.
- `categories` — hierarchical product categories.
- `products`, `product_images`, `product_variants` — product catalogue with variants.
- `inventory` — SKU stock tracking.
- `carts`, `cart_items` — temporary shopping carts.
- `orders`, `order_items`, `payments`, `shipments` — ordering flow.
- `reviews`, `coupons` — ratings and discounts.
- `order_status_history` — order lifecycle audit trail.

## License
This content is provided for learning and demonstration. Feel free to copy, adapt, and publish to your GitHub repository. No warranty provided.
