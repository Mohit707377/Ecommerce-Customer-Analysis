# Optional Power BI Dashboard Guide
- KPI cards: Delivered Revenue, Total Orders, Unique Customers, Average Order Value
- Line chart: Monthly delivered sales
- Bar chart: Revenue by category and top 10 customers
- Donut chart: Order status distribution
- Bar chart: Payment method preference
- Slicers: Category, City, Payment Method, Order Status

Suggested measures:
```DAX
Total Orders = DISTINCTCOUNT(ecommerce_orders[OrderID])
Unique Customers = DISTINCTCOUNT(ecommerce_orders[CustomerID])
Delivered Revenue = CALCULATE(SUM(ecommerce_orders[Sales]), ecommerce_orders[OrderStatus] = "Delivered")
Average Order Value = DIVIDE([Delivered Revenue], CALCULATE([Total Orders], ecommerce_orders[OrderStatus] = "Delivered"))
```
