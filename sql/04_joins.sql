-- (UNION): Gộp danh sách Email khách hàng và Email nhà cung cấp để gửi NewsLetter
SELECT
    customer_name AS "Tên",
    email AS "Email",
    'Khách hàng' AS "Loại"
FROM
    customers
UNION
SELECT
    supplier_name AS "Tên",
    email AS "Email",
    'Nhà cung cấp' AS "Loại"
FROM
    suppliers
ORDER BY
    "Loại",
    "Tên";

-- (INTERSECT): Tìm customer_id vừa mua sản phẩm danh mục 'Electronics' vừa mua danh mục 'Books'
SELECT
    c.customer_id AS "Mã khách hàng",
    c.customer_name AS "Tên khách hàng",
    c.email AS "Email"
FROM
    customers c
WHERE
    c.customer_id IN (
        SELECT
            o.customer_id
        FROM
            orders o
            INNER JOIN order_items oi ON o.order_id = oi.order_id
            INNER JOIN products p ON oi.product_id = p.product_id
            INNER JOIN categories cat ON p.category_id = cat.category_id
        WHERE
            cat.category_name = 'Electronics'
        INTERSECT
        SELECT
            o.customer_id
        FROM
            orders o
            INNER JOIN order_items oi ON o.order_id = oi.order_id
            INNER JOIN products p ON oi.product_id = p.product_id
            INNER JOIN categories cat ON p.category_id = cat.category_id
        WHERE
            cat.category_name = 'Books'
    )
ORDER BY
    c.customer_id;