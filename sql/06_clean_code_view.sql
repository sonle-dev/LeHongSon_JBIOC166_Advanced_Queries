-- 1. Cập nhật total_amount trong orders theo tổng tiền từ order_items
UPDATE ecommerce.orders AS o
SET total_amount =
        (
            SELECT
                SUM(oi.quantity * oi.unit_price)
            FROM ecommerce.order_items AS oi
            WHERE
                oi.order_id = o.order_id
        )
WHERE EXISTS
          (
              SELECT
                  1
              FROM ecommerce.order_items AS oi
              WHERE
                  oi.order_id = o.order_id
          );

-- 2. Tạo View tổng hợp thông tin khách hàng
CREATE VIEW ecommerce.vw_customer_summary AS
SELECT
    c.customer_name AS customer_name,
    COUNT(o.order_id) AS total_orders,
    COALESCE(SUM(o.total_amount), 0) AS total_spent
FROM ecommerce.customers AS c
         LEFT JOIN ecommerce.orders AS o
                   ON c.customer_id = o.customer_id
GROUP BY
    c.customer_id,
    c.customer_name;

-- Kiểm tra View
SELECT
    customer_name,
    total_orders,
    total_spent
FROM ecommerce.vw_customer_summary;

-- 3. Tìm thành phố có doanh thu cao nhất trong năm 2026
SELECT
    c.city AS city,
    SUM(o.total_amount) AS total_revenue
FROM ecommerce.customers AS c
         INNER JOIN ecommerce.orders AS o
                    ON c.customer_id = o.customer_id
WHERE
    EXTRACT(YEAR FROM o.order_date) = 2026
GROUP BY
    c.city
HAVING
    SUM(o.total_amount) =
    (
        SELECT
            MAX(city_revenue)
        FROM
            (
                SELECT
                    c2.city AS city,
                    SUM(o2.total_amount) AS city_revenue
                FROM ecommerce.customers AS c2
                         INNER JOIN ecommerce.orders AS o2
                                    ON c2.customer_id = o2.customer_id
                WHERE
                    EXTRACT(YEAR FROM o2.order_date) = 2026
                GROUP BY
                    c2.city
            ) AS city_revenue_table
    );