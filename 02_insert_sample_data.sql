
USE ecommerce_analytics;

-- 1. Insert Customers
INSERT INTO Customers
(customer_name, email, city, registration_date)
VALUES
('Arun Kumar', 'arun@gmail.com', 'Chennai', '2025-01-10'),
('Priya Sharma', 'priya@gmail.com', 'Bangalore', '2025-01-15'),
('Rahul Kumar', 'rahul@gmail.com', 'Chennai', '2025-02-05'),
('Sneha Raj', 'sneha@gmail.com', 'Coimbatore', '2025-02-20'),
('Vikram Singh', 'vikram@gmail.com', 'Mumbai', '2025-03-01'),
('Divya M', 'divya@gmail.com', 'Chennai', '2025-03-15'),
('Karthik S', 'karthik@gmail.com', 'Hyderabad', '2025-04-10'),
('Meena R', 'meena@gmail.com', 'Pune', '2025-05-05');


-- 2. Insert Products
INSERT INTO Products
(product_name, category, price, stock)
VALUES
('Laptop', 'Electronics', 55000, 20),
('Smartphone', 'Electronics', 25000, 30),
('Headphones', 'Accessories', 2000, 50),
('Keyboard', 'Accessories', 1500, 40),
('Smart Watch', 'Electronics', 5000, 25),
('Mouse', 'Accessories', 800, 60);


-- 3. Insert Orders
INSERT INTO Orders
(customer_id, order_date, order_status)
VALUES
(1, '2025-01-12', 'Completed'),
(2, '2025-01-18', 'Completed'),
(3, '2025-02-10', 'Completed'),
(1, '2025-02-15', 'Completed'),
(4, '2025-03-05', 'Completed'),
(5, '2025-03-12', 'Completed'),
(2, '2025-04-01', 'Completed'),
(6, '2025-04-10', 'Completed'),
(3, '2025-05-05', 'Completed'),
(1, '2025-05-15', 'Completed'),
(7, '2025-06-01', 'Cancelled'),
(5, '2025-06-10', 'Completed');


-- 4. Insert Order Items
INSERT INTO Order_Items
(order_id, product_id, quantity, unit_price)
VALUES
(1, 1, 1, 55000),
(1, 3, 2, 2000),
(2, 2, 1, 25000),
(2, 6, 2, 800),
(3, 3, 3, 2000),
(3, 4, 2, 1500),
(4, 2, 1, 25000),
(4, 5, 1, 5000),
(5, 1, 1, 55000),
(5, 6, 1, 800),
(6, 5, 2, 5000),
(6, 3, 1, 2000),
(7, 2, 1, 25000),
(7, 4, 2, 1500),
(8, 6, 3, 800),
(8, 3, 1, 2000),
(9, 1, 1, 55000),
(9, 5, 1, 5000),
(10, 2, 2, 25000),
(10, 3, 1, 2000),
(11, 4, 2, 1500),
(12, 1, 1, 55000),
(12, 6, 2, 800);


-- 5. Insert Payments
INSERT INTO Payments
(order_id, payment_date, amount,
 payment_method, payment_status)
VALUES
(1, '2025-01-12', 59000, 'UPI', 'Paid'),
(2, '2025-01-18', 26600, 'Card', 'Paid'),
(3, '2025-02-10', 9000, 'UPI', 'Paid'),
(4, '2025-02-15', 30000, 'Card', 'Paid'),
(5, '2025-03-05', 55800, 'UPI', 'Paid'),
(6, '2025-03-12', 12000, 'Net Banking', 'Paid'),
(7, '2025-04-01', 28000, 'UPI', 'Paid'),
(8, '2025-04-10', 4400, 'Card', 'Paid'),
(9, '2025-05-05', 60000, 'UPI', 'Paid'),
(10, '2025-05-15', 52000, 'Card', 'Paid'),
(11, '2025-06-01', 0, 'UPI', 'Failed'),
(12, '2025-06-10', 56600, 'Net Banking', 'Paid');
