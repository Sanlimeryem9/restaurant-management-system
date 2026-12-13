-- Sample queries for the RestaurantSystem database (Microsoft SQL Server)
USE [RestaurantSystem];
GO

-- 1. Items, quantities and line totals of a single order
SELECT  o.order_id,
        d.table_no,
        w.full_name              AS waiter,
        p.product_name,
        oi.quantity,
        p.price,
        oi.quantity * p.price    AS line_total
FROM Orders o
JOIN DiningTable d  ON o.table_id   = d.table_id
JOIN Waiter w       ON o.waiter_id  = w.waiter_id
JOIN Order_Item oi  ON o.order_id   = oi.order_id
JOIN Product p      ON oi.product_id = p.product_id
WHERE o.order_id = 1;
GO

-- 2. Reservations on a given day, with customer and table
SELECT  r.reservation_id,
        c.full_name,
        c.phone,
        d.table_no,
        r.date_time,
        r.guest_count
FROM Reservation r
JOIN Customer c     ON r.customer_id = c.customer_id
JOIN DiningTable d  ON r.table_id    = d.table_id
WHERE CAST(r.date_time AS date) = '2026-05-20'
ORDER BY r.date_time;
GO

-- 3. Best-selling product (from archived, completed orders)
SELECT TOP 1
        p.product_name,
        SUM(aoi.quantity) AS total_sold
FROM ArchivedOrderItems aoi
JOIN Product p ON aoi.product_id = p.product_id
GROUP BY p.product_name
ORDER BY total_sold DESC;
GO

-- 4. Daily revenue
SELECT  CAST(ao.closed_date AS date) AS [day],
        COUNT(*)                     AS closed_orders,
        SUM(ao.total_price)          AS revenue
FROM ArchivedOrders ao
GROUP BY CAST(ao.closed_date AS date)
ORDER BY [day] DESC;
GO

-- 5. Sales performance per waiter
SELECT  w.full_name           AS waiter,
        COUNT(ao.archived_order_id) AS orders_served,
        SUM(ao.total_price)   AS total_sales
FROM ArchivedOrders ao
JOIN Waiter w ON ao.waiter_id = w.waiter_id
GROUP BY w.full_name
ORDER BY total_sales DESC;
GO

-- 6. Table usage frequency
SELECT  d.table_no,
        COUNT(ao.archived_order_id) AS times_used
FROM DiningTable d
LEFT JOIN ArchivedOrders ao ON ao.table_id = d.table_id
GROUP BY d.table_no
ORDER BY times_used DESC;
GO
