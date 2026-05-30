-- 1. Liệt kê sản phẩm: Tên sản phẩm, Đơn giá, Giá VAT
SELECT
    p.product_name AS "Tên SP",
    p.price AS "Đơn giá",
    p.price * 1.1 AS "Giá VAT"
FROM ecommerce.products AS p;

-- 2. Đếm tổng số khách hàng theo từng thành phố
SELECT
    c.city AS city,
    COUNT(c.customer_id) AS customer_count
FROM ecommerce.customers AS c
GROUP BY
    c.city
ORDER BY
    customer_count DESC;

-- 3. Giá cao nhất, thấp nhất, trung bình của sản phẩm còn trong kho
SELECT
    MAX(p.price) AS highest_price,
    MIN(p.price) AS lowest_price,
    AVG(p.price) AS average_price
FROM ecommerce.products AS p
WHERE
    p.stock_quantity > 0;

-- 4. Thống kê số lượng đơn hàng theo trạng thái
SELECT
    o.status AS status,
    COUNT(o.order_id) AS order_count
FROM ecommerce.orders AS o
GROUP BY
    o.status
ORDER BY
    order_count DESC;