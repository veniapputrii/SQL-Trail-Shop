# 🚨 SQL-Trail-Shop 🚨
### HOW TO STUDY
- Connect to trailshop.db using DBeaver's SQLite connection.
- Open this script in a SQL editor associated with that connection.
- Write your answer under each numbered question, then execute only
your answer (select it and use Execute SQL Statement).
- Sections A and B use the original data. Section C uses a separate
practice table; do not modify the original tables.

### BUSINESS CONTEXT
TrailShop sells outdoor equipment. Prices and balances are in USD.
product. Price is the current catalogue price.
order_line. Unit_price is the price at the time of sale.
Revenue = order_line.quantity * order_line.unit_price.
Order dates are in YYYY-MM-DD format; all recorded orders are sales.

### RELATIONSHIPS (PK = primary key, FK = foreign key)
- sales_rep [rep_id PK]
 1 ---- many customer [customer_id PK, rep_id FK (nullable)]

- customer 
1 ---- many sales_order [order_id PK, customer_id FK]

- sales_order 
1 ---- many order_line [order_id PK/FK, product_id PK/FK]

- product [product_id PK]
1 ---- many order_line
order_line has a composite primary key (order_id, product_id).

```
CATEGORY CODES: BAG = Bags, CAMP = Camping, GEAR = Equipment,
CLOTH = Clothing.
