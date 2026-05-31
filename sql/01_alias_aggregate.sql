-- Hiển thị danh sách sản phẩm với giá gốc và giá sau VAT (tăng 10%)
SELECT
    product_name AS "Tên SP",
    price AS "Đơn giá",
    price * 1.1 AS "Giá VAT"
FROM
    products;

-- Thống kê số lượng khách hàng theo từng thành phố, sắp xếp giảm dần
SELECT
    city,
    COUNT (customer_id) AS "Số khách hàng"
FROM
    customers
GROUP BY
    city
ORDER BY
    "Số khách hàng" DESC;

-- Tìm giá cao nhất, thấp nhất và giá trung bình của tất cả sản phẩm
SELECT
    MAX (price) AS "Giá cao nhất",
    MIN (price) AS "Giá thấp nhất",
    AVG (price) AS "Giá trung bình"
FROM
    products;

-- Thống kê số lượng đơn hàng theo trạng thái
SELECT
    status AS "Trạng thái",
    COUNT (order_id) AS "Số lượng đơn hàng"
FROM
    orders
GROUP BY
    status;