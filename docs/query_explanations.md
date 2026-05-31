# Giải Thích Logic Các Truy Vấn SQL

---

## Phần 1 — `01_alias_aggregate.sql`

### Truy vấn 1: Danh sách sản phẩm với giá VAT

```sql
price * 1.1 AS "Giá VAT"
```

**Logic:** Nhân giá gốc với hệ số 1.1 để tính giá sau thuế 10%. Đây là biểu thức số học thuần túy, không cần JOIN vì tất cả dữ liệu nằm trong bảng `products`.

---

### Truy vấn 2: Đếm khách hàng theo thành phố

```sql
GROUP BY city
ORDER BY "Số khách hàng" DESC
```

**Logic:** `GROUP BY city` gom các hàng có cùng thành phố lại, `COUNT(customer_id)` đếm số khách trong mỗi nhóm. `ORDER BY ... DESC` đẩy thành phố đông khách nhất lên đầu.

---

### Truy vấn 3: Thống kê giá sản phẩm

```sql
MAX(price), MIN(price), AVG(price)
```

**Logic:** Ba hàm aggregate chạy trên toàn bộ bảng `products` trong một lần quét, không cần `GROUP BY` vì muốn kết quả tổng hợp toàn hệ thống (1 hàng duy nhất).

---

### Truy vấn 4: Đơn hàng theo trạng thái

```sql
GROUP BY status
```

**Logic:** Mỗi giá trị `status` (Đã giao, Đang xử lý, Chờ xác nhận...) tạo thành một nhóm. `COUNT(order_id)` đếm số đơn trong từng trạng thái.

---

## Phần 2 — `02_group_by_having.sql`

### Truy vấn 1: 10 đơn hàng gần nhất (INNER JOIN)

```sql
INNER JOIN customers c ON o.customer_id = c.customer_id
ORDER BY o.order_date DESC
LIMIT 10
```

**Logic:** `INNER JOIN` chỉ lấy các đơn hàng đã có khách hàng tương ứng (loại bỏ đơn mồ côi nếu có). `ORDER BY order_date DESC` sắp xếp mới nhất trước, `LIMIT 10` cắt lấy 10 hàng đầu.

---

### Truy vấn 2: Danh mục và số sản phẩm (LEFT JOIN)

```sql
FROM categories cat
LEFT JOIN products p ON cat.category_id = p.category_id
```

**Logic:** `LEFT JOIN` giữ lại **tất cả** danh mục từ bảng trái (`categories`), kể cả danh mục chưa có sản phẩm nào. Với danh mục trống, `COUNT(p.product_id)` trả về `0` (không phải NULL) vì `COUNT` bỏ qua giá trị NULL.

> Nếu dùng `INNER JOIN`, các danh mục như Sports, Beauty, Toys sẽ bị mất khỏi kết quả.

---

### Truy vấn 3: Khách hàng VIP (GROUP BY + HAVING)

```sql
HAVING
    COUNT(o.order_id) >= 3
    AND SUM(o.total_amount) > 5000000
```

**Logic:** `WHERE` lọc từng hàng trước khi nhóm; `HAVING` lọc sau khi đã nhóm và tính aggregate. Hai điều kiện phải cùng thoả: đặt ít nhất 3 đơn **VÀ** tổng tiền vượt 5 triệu.

---

### Truy vấn 4: Doanh thu theo danh mục (JOIN 4 bảng)

```sql
categories → products → order_items → orders
```

**Logic:** Chuỗi JOIN đi từ danh mục xuống đến từng dòng chi tiết đơn hàng. Doanh thu tính bằng `SUM(quantity * unit_price)` từ `order_items` (không dùng `total_amount` của `orders` để tính được chi tiết theo từng sản phẩm/danh mục).

---

## Phần 3 — `03_subqueries.sql`

### Truy vấn 1: Sản phẩm giá trên trung bình (Scalar Subquery)

```sql
WHERE p.price > (SELECT AVG(price) FROM products)
```

**Logic:** Subquery trong `WHERE` chạy một lần và trả về một giá trị duy nhất (giá trung bình toàn hệ thống). PostgreSQL tính subquery này trước, sau đó so sánh từng sản phẩm với giá trị đó.

Subquery trong `SELECT` dùng để hiển thị giá trung bình bên cạnh giá từng sản phẩm để dễ đối chiếu.

---

### Truy vấn 2: Khách hàng chưa có đơn hàng (NOT EXISTS)

```sql
WHERE NOT EXISTS (
    SELECT 1 FROM orders o WHERE o.customer_id = c.customer_id
)
```

**Logic:** Với mỗi khách hàng `c`, PostgreSQL kiểm tra xem có tồn tại bất kỳ đơn hàng nào có `customer_id` khớp không. `NOT EXISTS` trả về `TRUE` khi subquery không tìm thấy hàng nào → khách hàng đó không có đơn.

`SELECT 1` thay vì `SELECT *` vì chỉ cần kiểm tra sự tồn tại, không cần lấy dữ liệu thực.

> So với `NOT IN`: `NOT EXISTS` an toàn hơn khi có giá trị NULL trong subquery.

---

### Truy vấn 3: Sản phẩm giá trên trung bình danh mục (Correlated Subquery)

```sql
WHERE p.price > (
    SELECT AVG(p2.price)
    FROM products p2
    WHERE p2.category_id = p.category_id  -- tham chiếu đến query ngoài
)
```

**Logic:** Đây là **correlated subquery** — subquery phụ thuộc vào giá trị `p.category_id` từ query ngoài. Mỗi sản phẩm `p` sẽ kích hoạt subquery tính giá trung bình **của chính danh mục đó**. Do đó cùng một mức giá có thể "trên trung bình" ở danh mục này nhưng lại "dưới trung bình" ở danh mục khác.

---

### Truy vấn 4: Khách hàng có đơn hàng lớn nhất

```sql
WHERE o.total_amount = (SELECT MAX(total_amount) FROM orders)
```

**Logic:** Subquery tính `MAX(total_amount)` một lần, query ngoài tìm tất cả đơn bằng giá trị đó. Dùng `=` thay vì `IN` vì `MAX` luôn trả về đúng 1 giá trị. Nếu có nhiều đơn cùng bằng MAX, tất cả đều được trả về.

---

## Phần 4 — `04_joins.sql`

### Truy vấn 1: Danh sách email Newsletter (UNION)

```sql
SELECT customer_name, email, 'Khách hàng' AS "Loại" FROM customers
UNION
SELECT supplier_name, email, 'Nhà cung cấp' AS "Loại" FROM suppliers
```

**Logic:** `UNION` ghép hai tập kết quả theo chiều dọc, yêu cầu cùng số cột và kiểu dữ liệu tương thích. Cột literal `'Khách hàng'` / `'Nhà cung cấp'` thêm vào để phân biệt nguồn gốc.

`UNION` (khác `UNION ALL`) tự động loại bỏ hàng trùng lặp — nếu email khách hàng trùng email nhà cung cấp, chỉ giữ lại một bản.

---

### Truy vấn 2: Khách hàng mua cả Electronics lẫn Books (INTERSECT)

```sql
[tập customer_id mua Electronics]
INTERSECT
[tập customer_id mua Books]
```

**Logic:** Mỗi nhánh SELECT trả về tập `customer_id` của khách đã mua từ danh mục tương ứng. `INTERSECT` lấy phần giao — chỉ giữ lại `customer_id` xuất hiện ở **cả hai** tập.

Kết quả được đặt trong `WHERE c.customer_id IN (...)` để join ngược lại bảng `customers` lấy thêm thông tin tên và email.

---

## Phần 5 — `05_union_intersect.sql`

### Truy vấn 1: Cập nhật total_amount (Correlated UPDATE)

```sql
UPDATE orders
SET total_amount = (
    SELECT SUM(oi.quantity * oi.unit_price)
    FROM order_items oi
    WHERE oi.order_id = orders.order_id
)
WHERE EXISTS (...)
```

**Logic:** Với mỗi đơn hàng, subquery tính lại tổng tiền từ `order_items`. `WHERE EXISTS` đảm bảo chỉ cập nhật những đơn thực sự có chi tiết, tránh ghi `NULL` vào những đơn rỗng.

---

### Truy vấn 3: Thành phố doanh thu cao nhất năm 2026

```sql
WHERE EXTRACT(YEAR FROM o.order_date) = 2026
GROUP BY c.city
ORDER BY SUM(o.total_amount) DESC
LIMIT 1
```

**Logic:** `EXTRACT(YEAR FROM ...)` lọc chỉ lấy đơn hàng trong năm 2026. Sau khi nhóm theo thành phố và tính tổng doanh thu, `ORDER BY DESC LIMIT 1` lấy duy nhất thành phố đứng đầu.

> Nếu muốn lấy tất cả thành phố có cùng doanh thu cao nhất (trường hợp hoà), thay `LIMIT 1` bằng `WHERE SUM(...) = (SELECT MAX(...) FROM ...)`.
