CREATE TABLE categories (
    category_id SERIAL PRIMARY KEY,
    category_name VARCHAR(255) NOT NULL,
    description TEXT
);

CREATE TABLE products (
    product_id SERIAL PRIMARY KEY,
    product_name VARCHAR(255) NOT NULL,
    category_id INTEGER NOT NULL,
    price DECIMAL(15, 2),
    stock_quantity INTEGER,
    FOREIGN KEY (category_id) REFERENCES categories (category_id)
);

CREATE TABLE customers (
    customer_id SERIAL PRIMARY KEY,
    customer_name VARCHAR(255) NOT NULL,
    email VARCHAR(255),
    city VARCHAR(255),
    join_date DATE
);

CREATE TABLE orders (
    order_id SERIAL PRIMARY KEY,
    customer_id INTEGER NOT NULL,
    order_date DATE,
    total_amount DECIMAL(15, 2) DEFAULT 0,
    status VARCHAR(50),
    FOREIGN KEY (customer_id) REFERENCES customers (customer_id)
);

CREATE TABLE order_items (
    item_id SERIAL PRIMARY KEY,
    order_id INTEGER NOT NULL,
    product_id INTEGER NOT NULL,
    quantity INTEGER,
    unit_price DECIMAL(15, 2),
    FOREIGN KEY (order_id) REFERENCES orders (order_id),
    FOREIGN KEY (product_id) REFERENCES products (product_id)
);

CREATE TABLE suppliers (
    supplier_id SERIAL PRIMARY KEY,
    supplier_name VARCHAR(150) NOT NULL,
    email VARCHAR(150) NOT NULL UNIQUE,
    phone VARCHAR(20)
);

INSERT INTO
    categories (category_name, description)
VALUES
    (
        'Electronics',
        'Thiết bị điện tử, điện thoại, laptop'
    ),
    (
        'Books',
        'Sách giáo khoa, tiểu thuyết, kỹ năng'
    ),
    ('Clothing', 'Quần áo thời trang nam nữ'),
    (
        'Home & Kitchen',
        'Đồ dùng nhà bếp và nội thất gia đình'
    ),
    (
        'Sports',
        'Dụng cụ thể thao và tập luyện'
    ),
    ('Beauty', 'Mỹ phẩm và chăm sóc sắc đẹp'),
    ('Toys', 'Đồ chơi trẻ em');

INSERT INTO
    products (product_name, category_id, price, stock_quantity)
VALUES
    (
        'iPhone 15 Pro',
        1,
        25990000.00,
        45
    ),
    (
        'MacBook Air M3',
        1,
        28990000.00,
        20
    ),
    (
        'Samsung Galaxy S24 Ultra',
        1,
        22990000.00,
        38
    ),
    (
        'AirPods Pro 2',
        1,
        6490000.00,
        60
    ),
    (
        'Đắc Nhân Tâm',
        2,
        89000.00,
        200
    ),
    (
        'Nhà Giả Kim',
        2,
        79000.00,
        150
    ),
    (
        'Atomic Habits',
        2,
        99000.00,
        180
    ),
    (
        'Áo Khoác Blazer Nam',
        3,
        1290000.00,
        80
    ),
    (
        'Quần Jean Slim Fit',
        3,
        690000.00,
        120
    ),
    (
        'Nồi Chiên Không Dầu Philips',
        4,
        3490000.00,
        25
    ),
    (
        'Bình Giữ Nhiệt Lock&Lock',
        4,
        390000.00,
        0
    ),
    (
        'Máy Xay Sinh Tố',
        4,
        1290000.00,
        40
    );

INSERT INTO
    customers (customer_name, email, city, join_date)
VALUES
    (
        'Nguyễn Văn An',
        'nguyenvanan@email.com',
        'Hà Nội',
        '2025-01-10'
    ),
    (
        'Trần Thị Bình',
        'tranthib@email.com',
        'Hà Nội',
        '2025-03-05'
    ),
    (
        'Lê Hoàng Cường',
        'lehoangcuong@email.com',
        'TP.HCM',
        '2025-05-20'
    ),
    (
        'Phạm Minh Đức',
        'phamminhd@email.com',
        'Đà Nẵng',
        '2025-07-14'
    ),
    (
        'Vũ Thị Lan',
        'vuthilan@email.com',
        'Hải Phòng',
        '2025-09-01'
    ),
    (
        'Hoàng Văn Nam',
        'hoangvannam@email.com',
        'Hà Nội',
        '2025-11-18'
    ),
    (
        'Bùi Thị Oanh',
        'buithioanh@email.com',
        'Cần Thơ',
        '2026-01-07'
    ),
    (
        'Đặng Văn Phúc',
        'dangvanphuc@email.com',
        'TP.HCM',
        '2026-02-14'
    );

INSERT INTO
    orders (customer_id, order_date, total_amount, status)
VALUES
    (1, '2026-01-10', 0, 'Đã giao'),
    (1, '2026-02-15', 0, 'Đã giao'),
    (1, '2026-03-20', 0, 'Đã giao'),
    (2, '2026-01-20', 0, 'Đã giao'),
    (2, '2026-02-28', 0, 'Đã giao'),
    (2, '2026-04-10', 0, 'Đang xử lý'),
    (3, '2026-02-05', 0, 'Đã giao'),
    (3, '2026-03-15', 0, 'Đã giao'),
    (3, '2026-05-01', 0, 'Chờ xác nhận'),
    (4, '2025-11-10', 0, 'Đã giao'),
    (4, '2025-12-20', 0, 'Đã giao'),
    (5, '2025-10-05', 0, 'Đã giao'),
    (6, '2026-04-15', 0, 'Đã giao'),
    (6, '2026-05-20', 0, 'Chờ xác nhận');

INSERT INTO
    order_items (order_id, product_id, quantity, unit_price)
VALUES
    (1, 1, 1, 25990000.00),
    (1, 5, 1, 89000.00),
    (2, 2, 1, 28990000.00),
    (2, 4, 1, 6490000.00),
    (3, 8, 1, 1290000.00),
    (4, 3, 1, 22990000.00),
    (4, 6, 1, 79000.00),
    (5, 4, 1, 6490000.00),
    (6, 10, 1, 3490000.00),
    (7, 1, 1, 25990000.00),
    (8, 8, 1, 1290000.00),
    (8, 7, 1, 99000.00),
    (9, 11, 1, 390000.00),
    (9, 5, 1, 89000.00),
    (10, 9, 1, 690000.00),
    (11, 6, 2, 79000.00),
    (12, 10, 1, 3490000.00),
    (13, 2, 1, 28990000.00),
    (14, 4, 1, 6490000.00);

INSERT INTO
    suppliers (supplier_name, email, phone)
VALUES
    (
        'Công ty TNHH Apple Việt Nam',
        'contact@apple.vn',
        '02412345678'
    ),
    (
        'Samsung Electronics Việt Nam',
        'info@samsung.vn',
        '02498765432'
    ),
    (
        'NXB Trẻ',
        'contact@nxbtre.com.vn',
        '02838386800'
    ),
    (
        'Công ty Philips Việt Nam',
        'service@philips.vn',
        '02439101314'
    ),
    (
        'Thế Giới Di Động',
        'cskh@thegioididong.com',
        '18001060'
    );