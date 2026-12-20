use hardware_store;

-- 1.Total revenue by customer showing customer name and total revenue
CREATE VIEW customer_total_revenue AS
SELECT
c.name AS customer_name,
SUM(o.amount) AS total_revenue
FROM customers c
JOIN orders o
    ON c.customer_id = o.customer_id
GROUP BY c.customer_id, c.name;
SELECT * FROM customer_total_revenue;


-- 2.Customers with at least 3 orders showing customer name and order count
CREATE VIEW customers_with_3_orders AS
SELECT
c.name AS customer_name,
COUNT(o.order_id) AS order_count
FROM customers c
JOIN orders o
    ON c.customer_id = o.customer_id
GROUP BY c.customer_id, c.name
HAVING COUNT(o.order_id) >= 3;
select * from customers_with_3_orders;

-- 3.Average order value per customer showing customer name and average amount
CREATE VIEW customer_average_order AS
SELECT
c.name AS customer_name,
AVG(o.amount) AS average_amount
FROM customers c
JOIN orders o
    ON c.customer_id = o.customer_id
GROUP BY c.customer_id, c.name;

-- 4.Total revenue by product showing product name and total revenue
CREATE VIEW product_total_revenue AS
SELECT
p.product_name,
SUM(o.amount) AS total_revenue
FROM products p
JOIN orders o
    ON p.product_id = o.product_id
GROUP BY p.product_id, p.product_name;

-- 5.Total quantity sold by product showing product name and total quantity sold
CREATE VIEW product_total_quantity AS
SELECT
p.product_name,
SUM(o.quantity) AS total_quantity_sold
FROM products p
JOIN orders o
    ON p.product_id = o.product_id
GROUP BY p.product_id, p.product_name;


-- 6.Number of orders per day showing order date and order count
CREATE VIEW daily_order_count AS
SELECT
    order_date,
    COUNT(order_id) AS order_count
FROM orders
GROUP BY order_date;


-- 7.Total sales per day showing order date and daily sales amount
CREATE VIEW daily_total_sales AS
SELECT
    order_date,
    SUM(amount) AS daily_sales_amount
FROM orders
GROUP BY order_date;
select * from daily_total_sales;


-- 8.Total payments by payment method showing payment method and total collected
CREATE VIEW total_payments_by_method AS
SELECT
payment_method,
SUM(payment_amount) AS total_collected
FROM payments
GROUP BY payment_method;


-- 9.Total payments per day showing payment date and total payment amount
CREATE VIEW daily_total_payments AS
SELECT
payment_date,
SUM(payment_amount) AS total_payment_amount
FROM payments
GROUP BY payment_date;


-- 10.Shipment summary by carrier showing carrier name, shipment count, first shipping date, and last shipping date
CREATE VIEW shipment_summary AS
SELECT
carrier,
COUNT(shipment_id) AS shipment_count,
MIN(shipping_date) AS first_shipping_date,
MAX(shipping_date) AS last_shipping_date
FROM shipments
GROUP BY carrier;
select* from  shipment_summary;




-- 1.Orders with shipping status: order ID, customer name, order date, shipped_status (shipped / not_shipped) 
CREATE VIEW orders_shipping_status AS
SELECT
o.order_id,
c.name AS customer_name,
o.order_date,
    CASE
        WHEN s.shipment_id IS NOT NULL THEN 'shipped'
        ELSE 'not_shipped'
    END AS shipping_status
FROM orders o
JOIN customers c
    ON o.customer_id = c.customer_id
LEFT JOIN shipments s
    ON o.order_id = s.order_id;
    
-- 2.Product price rank band: product name, price, price_band based on price (budget/standard/premium)
CREATE VIEW product_price_rank_band AS
SELECT
product_name,
price,
    CASE
        WHEN price < 100 THEN 'budget'
        WHEN price <= 500 THEN 'standard'
        ELSE 'premium'
    END AS price_band
FROM products;