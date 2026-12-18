# E-Commerce Customer & Sales Analysis

End-to-end Data Analyst portfolio project using Excel, SQL, Python and an interactive HTML dashboard.

## Dataset
- 1,500 synthetic order records and 473 customer IDs.
- Date range: 2025-01-02 to 2026-11-30.
- Includes order/customer IDs, date, category, product, quantity, price, discount, sales, cost, status, payment, city and demographics.

**Note:** This is synthetic practice data, not real company or customer information.

## Business Questions
1. What are delivered revenue and average order value?
2. How do sales change month by month?
3. Which categories generate the most revenue?
4. Who are the top customers?
5. What proportion of orders are delivered, returned or cancelled?
6. Which payment methods are most popular?
7. How many customers place repeat orders?
8. Which categories have higher return rates?

## Repository Structure
- `data/` — CSV and Excel datasets
- `sql/analysis.sql` — business queries
- `python/analysis.py` — analysis and chart
- `powerbi/dashboard_guide.md` — optional Power BI guide
- `index.html` — interactive web dashboard
- `screenshots/` — dashboard screenshot

## Run Python
```bash
pip install -r requirements.txt
python python/analysis.py
```

Publish with GitHub Pages from `main` branch and `/ (root)`.
