-- E-Commerce Customer & Sales Analysis
SELECT COUNT(DISTINCT OrderID) AS total_orders,
 COUNT(DISTINCT CustomerID) AS unique_customers,
 SUM(CASE WHEN OrderStatus='Delivered' THEN Sales ELSE 0 END) AS delivered_revenue,
 AVG(Sales) AS average_order_value
FROM ecommerce_orders;

-- Monthly delivered sales
SELECT strftime('%Y-%m', OrderDate) AS month, SUM(Sales) AS revenue
FROM ecommerce_orders WHERE OrderStatus='Delivered'
GROUP BY month ORDER BY month;

-- Revenue by category
SELECT Category, SUM(Sales) AS revenue FROM ecommerce_orders
WHERE OrderStatus='Delivered' GROUP BY Category ORDER BY revenue DESC;

-- Top 10 customers
SELECT CustomerID, SUM(Sales) AS revenue, COUNT(*) AS orders
FROM ecommerce_orders WHERE OrderStatus='Delivered'
GROUP BY CustomerID ORDER BY revenue DESC LIMIT 10;

-- Order status and payment preferences
SELECT OrderStatus, COUNT(*) FROM ecommerce_orders GROUP BY OrderStatus;
SELECT PaymentMethod, COUNT(*) FROM ecommerce_orders GROUP BY PaymentMethod;

-- Repeat customers
SELECT COUNT(*) AS repeat_customers FROM
(SELECT CustomerID FROM ecommerce_orders WHERE OrderStatus='Delivered'
 GROUP BY CustomerID HAVING COUNT(*)>1) x;

-- Return rate by category
SELECT Category, 100.0*SUM(CASE WHEN OrderStatus='Returned' THEN 1 ELSE 0 END)/COUNT(*) AS return_rate
FROM ecommerce_orders GROUP BY Category;
