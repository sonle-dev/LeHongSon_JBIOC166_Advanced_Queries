-- 1. Hiển thị 10 đơn hàng gần nhất
SELECT
    o.order_id AS order_id,
    c.customer_name AS customer_name,
    c.email AS email,
    o.total_amount AS total_amount
FROM ecommerce.orders AS o
         INNER JOIN ecommerce.customers AS c
                    ON o.customer_id = c.customer_id
ORDER BY
    o.order_date DESC
    LIMIT 10;

-- 2. LEFT JOIN: Liệt kê tất cả danh mục và số lượng sản phẩm
SELECT
    c.category_name AS category_name,
    COUNT(p.product_id) AS product_count
FROM ecommerce.categories AS c
         LEFT JOIN ecommerce.products AS p
                   ON c.category_id = p.category_id
GROUP BY
    c.category_id,
    c.category_name
ORDER BY
    product_count DESC;

-- 3. Doanh thu theo từng danh mục sản phẩm
SELECT
    c.category_name AS category_name,
    SUM(oi.quantity * oi.unit_price) AS total_revenue
FROM ecommerce.categories AS c
         INNER JOIN ecommerce.products AS p
                    ON c.category_id = p.category_id
         INNER JOIN ecommerce.order_items AS oi
                    ON p.product_id = oi.product_id
         INNER JOIN ecommerce.orders AS o
                    ON oi.order_id = o.order_id
GROUP BY
    c.category_id,
    c.category_name
ORDER BY
    total_revenue DESC;