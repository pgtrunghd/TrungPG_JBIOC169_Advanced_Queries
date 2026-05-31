-- Tìm thông tin sản phẩm có giá cao hơn giá trung bình của tất cả sản phẩm trong hệ thống
SELECT
    p.product_id AS "Mã sản phẩm",
    p.product_name AS "Tên sản phẩm",
    p.price AS "Giá bán",
    p.stock_quantity AS "Tồn kho",
    (
        SELECT
            AVG(price)
        FROM
            products
    ) AS "Giá trung bình hệ thống"
FROM
    products p
WHERE
    p.price > (
        SELECT
            AVG(price)
        FROM
            products
    )
ORDER BY
    p.price DESC;

-- Tìm các khách hàng chưa từng phát sinh bất kỳ đơn hàng nào (Sử dụng NOT EXISTS)
SELECT
    c.customer_id AS "Mã khách hàng",
    c.customer_name AS "Tên khách hàng",
    c.email AS "Email",
    c.city AS "Thành phố",
    c.join_date AS "Ngày tham gia"
FROM
    customers c
WHERE
    NOT EXISTS (
        SELECT
            1
        FROM
            orders o
        WHERE
            o.customer_id = c.customer_id
    )
ORDER BY
    c.join_date DESC;

-- Liệt kê các sản phẩm có giá cao hơn giá trung bình của chính danh mục đó (Correlated Subquery)
SELECT
    p.product_id AS "Mã sản phẩm",
    p.product_name AS "Tên sản phẩm",
    cat.category_name AS "Danh mục",
    p.price AS "Giá bán",
    (
        SELECT
            AVG(p2.price)
        FROM
            products p2
        WHERE
            p2.category_id = p.category_id
    ) AS "Giá TB danh mục"
FROM
    products p
    INNER JOIN categories cat ON p.category_id = cat.category_id
WHERE
    p.price > (
        SELECT
            AVG(p2.price)
        FROM
            products p2
        WHERE
            p2.category_id = p.category_id
    )
ORDER BY
    cat.category_name,
    p.price DESC;

-- Tìm khách hàng đã thực hiện đơn hàng có giá trị lớn nhất trong toàn bộ hệ thống
SELECT
    c.customer_id AS "Mã khách hàng",
    c.customer_name AS "Tên khách hàng",
    c.email AS "Email",
    o.order_id AS "Mã đơn hàng",
    o.order_date AS "Ngày đặt hàng",
    o.total_amount AS "Giá trị đơn hàng"
FROM
    customers c
    INNER JOIN orders o ON c.customer_id = o.customer_id
WHERE
    o.total_amount = (
        SELECT
            MAX(total_amount)
        FROM
            orders
    );