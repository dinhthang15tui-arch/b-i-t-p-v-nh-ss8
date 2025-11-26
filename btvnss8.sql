/* ========================================
   TẠO BẢNG & CHÈN DỮ LIỆU MẪU
   ======================================== */

DROP TABLE IF EXISTS Orders;

CREATE TABLE Orders (
    order_id INT,
    quantity INT,
    price DECIMAL(10,2),
    country VARCHAR(50)
);

INSERT INTO Orders (order_id, quantity, price, country) VALUES
(1, 2, 120000, 'Vietnam'),
(2, 1, 150000, 'USA'),
(3, 3, 80000,  'Vietnam'),
(4, 5, 100000, 'Japan'),
(5, 1, 150000, 'USA'),
(6, 2, 90000,  'Vietnam'),
(7, 4, 200000, 'Japan'),
(8, 1, 75000,  'Korea'),
(9, 2, 110000, 'USA'),
(10,3, 95000,  'Vietnam');


/* ========================================
   BÀI LÀM — CÁC CÂU LỆNH THỐNG KÊ
   ======================================== */

-- 1. COUNT: Có bao nhiêu đơn hàng?
SELECT COUNT(*) AS total_orders
FROM Orders;

-- 2. SUM: Tổng số lượng sản phẩm đã bán
SELECT SUM(quantity) AS total_quantity_sold
FROM Orders;

-- 3. AVG: Giá trung bình của sản phẩm
SELECT AVG(price) AS average_price
FROM Orders;

-- 4. MIN: Giá thấp nhất
SELECT MIN(price) AS lowest_price
FROM Orders;

-- 5. MAX: Giá cao nhất
SELECT MAX(price) AS highest_price
FROM Orders;

-- 6. COUNT + GROUP BY: Đếm số đơn hàng theo quốc gia
SELECT country,
       COUNT(*) AS orders_count
FROM Orders
GROUP BY country;

-- 7. AVG + GROUP BY: Giá trung bình theo từng quốc gia
SELECT country,
       AVG(price) AS average_price_per_country
FROM Orders
GROUP BY country;
