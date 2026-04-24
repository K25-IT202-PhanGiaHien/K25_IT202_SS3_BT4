CREATE TABLE orders (
    order_id INT PRIMARY KEY AUTO_INCREMENT,
    customer_name VARCHAR(100),
    order_date DATE,
    total_amount DECIMAL(10,2),
    status VARCHAR(20),
    isdeleted BIT DEFAULT 0
);

INSERT INTO orders (customer_name, order_date, total_amount, Status) VALUES
('Nguyễn Văn A', '2023-01-10', 1200000, 'Completed'),
('Trần Thị B', '2023-02-15', 500000, 'Cancelled'),
('Lê Văn C', '2023-03-20', 800000, 'Cancelled'),
('Phạm Văn D', '2023-04-05', 1500000, 'Completed');

UPDATE orders
SET isdeleted = 1
WHERE status = 'Cancelled';

SELECT *
FROM orders
WHERE isdeleted = 0;