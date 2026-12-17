# Q1. Write a simple 3-line query to see all columns from the customers table,
# filtered so only customers from 'Ranchi' appear.

SELECT *
FROM customers
WHERE city = 'Ranchi';


# Q2. Look at the orders table (order_id, customer_id, order_date, ship_date, status).
# Write a query to show order_id, order_date, status, and COALESCE(ship_date, 'Pending / Cancelled') AS shipping_status for all orders where ship_date is NULL.

SELECT order_id, order_date, status, coalesce(ship_date, 'Pending / Cancelled') AS shipping_status
FROM orders
WHERE ship_date IS NULL;


# Q3. Using the orders table, count how many orders each customer_id has placed, 
# and show only repeat customers who placed more than 1 order (HAVING COUNT(*) > 1).

SELECT customer_id, COUNT(*) AS total_orders
FROM orders
GROUP BY customer_id
HAVING COUNT(*) >1;

# Because names live in customers and orders live in orders, 
# we connect them using their shared customer_id column:

SELECT c.customer_name, c.city, o.order_id, o.status
FROM customers c
LEFT JOIN orders o ON c.customer_id = o.customer_id;


# Q4. Use a LEFT JOIN between customers c and orders o to find the inactive customer(s) 
# who signed up (customers) but have never placed an order (WHERE o.order_id IS NULL). 
# Show their customer_id, customer_name, and city.

SELECT c.customer_id, c.customer_name, c.city
FROM customers c
LEFT JOIN orders o ON c.customer_id = o.customer_id
WHERE o.order_id IS NULL ;

#Q5. Write a query on the orders table (WHERE status = 'Delivered') that shows: order_id, order_date, ship_date DATEDIFF(ship_date, order_date) AS days_to_ship,
# A CASE WHEN column named shipping_sla that labels orders taking <= 2 days as 'Fast (<=2 Days)' and anything else as 'Standard (3+ Days)'

SELECT order_id, order_date, ship_date, 
DATEDIFF(ship_date, order_date) AS days_to_ship,
CASE
    WHEN DATEDIFF(ship_date, order_date) <= 2 THEN 'Fast (<=2 Days)'
    ELSE 'Standard (3+ Days)'
END AS shipping_sla
FROM orders
WHERE status = 'Delivered';


# Q6. Using that exact 3-table INNER JOIN pattern above, write a query to find the 
# Top-Selling Products for 'Delivered' orders

SELECT p.product_name,
       SUM(oi.quantity) AS total_units_sold,
       ROUND(SUM(oi.quantity * p.unit_price * (1 - oi.discount_pct)),2) AS net_revenue
FROM orders o
INNER JOIN order_items oi ON o.order_id = oi.order_id
INNER JOIN products p ON oi.product_id = p.product_id
WHERE o.status = 'Delivered'
GROUP BY p.product_name
ORDER BY net_revenue DESC; 


# Lesson 7: Subqueries (A query inside another query)
# Like a Helper column in Excel.
# write a query on the products table to find low-cost budget products whose 
# unit_price is LESS THAN (<) the average unit_price of all products.

SELECT product_name, category, unit_price
FROM products
WHERE unit_price < (SELECT AVG(unit_price) FROM products)
ORDER BY unit_price ASC;


# Lesson 8: CREATE VIEW (Saving a Virtual Table for Dashboards & Managers)

CREATE OR REPLACE VIEW vw_product_performance AS
SELECT p.product_name,
       p.category,
       SUM(oi.quantity) AS total_units_sold,
       ROUND(SUM(oi.quantity * p.unit_price * (1 - oi.discount_pct)), 2) AS net_revenue
FROM orders o
INNER JOIN order_items oi ON o.order_id = oi.order_id
INNER JOIN products p     ON oi.product_id = p.product_id
WHERE o.status = 'Delivered'
GROUP BY p.product_name, p.category;

SELECT * FROM vw_product_performance
ORDER BY net_revenue DESC;







