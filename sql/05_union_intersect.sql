-- 1. UNION: Gộp email khách hàng và nhà cung cấp
SELECT
    c.email AS email
FROM ecommerce.customers AS c

UNION

SELECT
    s.email AS email
FROM ecommerce.suppliers AS s;

-- 2. INTERSECT: Khách vừa mua Electronics vừa mua Books
SELECT
    o.customer_id AS customer_id
FROM ecommerce.orders AS o
         INNER JOIN ecommerce.order_items AS oi
                    ON o.order_id = oi.order_id
         INNER JOIN ecommerce.products AS p
                    ON oi.product_id = p.product_id
         INNER JOIN ecommerce.categories AS c
                    ON p.category_id = c.category_id
WHERE
    c.category_name = 'Electronics'

INTERSECT

SELECT
    o.customer_id AS customer_id
FROM ecommerce.orders AS o
         INNER JOIN ecommerce.order_items AS oi
                    ON o.order_id = oi.order_id
         INNER JOIN ecommerce.products AS p
                    ON oi.product_id = p.product_id
         INNER JOIN ecommerce.categories AS c
                    ON p.category_id = c.category_id
WHERE
    c.category_name = 'Books';

-- 3. EXCEPT: Khách hàng chưa từng mua hàng
SELECT
    c.customer_id AS customer_id
FROM ecommerce.customers AS c

EXCEPT

SELECT
    o.customer_id AS customer_id
FROM ecommerce.orders AS o;