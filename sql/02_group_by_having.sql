-- Khách hàng đặt từ 3 đơn trở lên và tổng chi tiêu > 5.000.000
SELECT
    c.customer_id AS customer_id,
    c.customer_name AS customer_name,
    COUNT(o.order_id) AS order_count,
    SUM(o.total_amount) AS total_spent
FROM ecommerce.customers AS c
         INNER JOIN ecommerce.orders AS o
                    ON c.customer_id = o.customer_id
GROUP BY
    c.customer_id,
    c.customer_name
HAVING
    COUNT(o.order_id) >= 3
   AND SUM(o.total_amount) > 5000000
ORDER BY
    total_spent DESC;