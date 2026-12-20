# E-Commerce Sales Analysis (SQL)

I analysed 3,200 e-commerce orders (20 Jul to 29 Aug 2025) using SQL to find where the business
makes and loses money, mainly during a 7-day Anniversary Sale.

## Files
- `schema.sql` creates 3 tables: customers, products, orders
- `data/` has the 3 CSV files
- `queries_simple.sql` has 11 queries (JOIN, GROUP BY, CASE, HAVING, subquery, RANK)

## How to run (SQLite)
1. Open DB Browser for SQLite and create a new database.
2. Run `schema.sql`.
3. File > Import > Table from CSV file, and import each CSV into its table.
4. Run the queries in `queries_simple.sql` one at a time.

## Main findings
- Revenue Rs 2.68 Cr, profit Rs 70.5 L, margin 26.3%.
- Electronics is 57% of revenue.
- Sale days earned about 3x more revenue per day, but margin fell from 34.0% to 13.9%.
- Discounts of 35% and above gave negative margin (-5.0%); 276 orders made a loss.
- 74.9% of customers ordered more than once. UPI is the top payment method with the lowest return rate (5.6%).

Note: this looks like a practice dataset, not a real company's data.
