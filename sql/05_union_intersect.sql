-- Cập nhật lại total_amount trong bảng orders từ tổng tiền trong order_items
UPDATE
    orders
SET
    total_amount = (
        SELECT
            SUM(oi.quantity * oi.unit_price)
        FROM
            order_items oi
        WHERE
            oi.order_id = orders.order_id
    )
WHERE
    EXISTS (
        SELECT
            1
        FROM
            order_items oi
        WHERE
            oi.order_id = orders.order_id
    );

-- Tìm thành phố có doanh thu cao nhất trong năm 2026
SELECT
    c.city AS "Thành phố",
    COUNT(DISTINCT o.order_id) AS "Số đơn hàng",
    SUM(o.total_amount) AS "Tổng doanh thu 2026"
FROM
    customers c
    INNER JOIN orders o ON c.customer_id = o.customer_id
WHERE
    EXTRACT(
        YEAR
        FROM
            o.order_date
    ) = 2026
GROUP BY
    c.city
ORDER BY
    SUM(o.total_amount) DESC
LIMIT
    1;