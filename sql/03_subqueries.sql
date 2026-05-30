-- 1. Sản phẩm có giá cao hơn giá trung bình toàn hệ thống
SELECT
    p.product_id AS product_id,
    p.product_name AS product_name,
    p.price AS price
FROM ecommerce.products AS p
WHERE
    p.price >
    (
        SELECT
            AVG(price)
        FROM ecommerce.products
    );

-- 2. Khách hàng chưa từng phát sinh đơn hàng
SELECT
    c.customer_id AS customer_id,
    c.customer_name AS customer_name,
    c.email AS email
FROM ecommerce.customers AS c
WHERE NOT EXISTS
          (
              SELECT
                  1
              FROM ecommerce.orders AS o
              WHERE
                  o.customer_id = c.customer_id
          );

-- 3. Sản phẩm có giá cao hơn giá trung bình của chính danh mục đó
SELECT
    p.product_id AS product_id,
    p.product_name AS product_name,
    p.category_id AS category_id,
    p.price AS price
FROM ecommerce.products AS p
WHERE
    p.price >
    (
        SELECT
            AVG(p2.price)
        FROM ecommerce.products AS p2
        WHERE
            p2.category_id = p.category_id
    );

-- 4. Khách hàng có đơn hàng giá trị lớn nhất hệ thống
SELECT
    c.customer_id AS customer_id,
    c.customer_name AS customer_name,
    o.order_id AS order_id,
    o.total_amount AS total_amount
FROM ecommerce.customers AS c
         INNER JOIN ecommerce.orders AS o
                    ON c.customer_id = o.customer_id
WHERE
    o.total_amount =
    (
        SELECT
            MAX(total_amount)
        FROM ecommerce.orders
    );