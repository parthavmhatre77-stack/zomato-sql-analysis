
CREATE DATABASE zomato_data;
USE zomato_data;


CREATE TABLE customers (
    customer_id INT AUTO_INCREMENT PRIMARY KEY,
    customer_name VARCHAR(100),
    city VARCHAR(50),
    signup_date DATE
);

CREATE TABLE restaurants (
    restaurant_id INT AUTO_INCREMENT PRIMARY KEY,
    restaurant_name VARCHAR(100),
    cuisine_type VARCHAR(50),
    city VARCHAR(50),
    rating DECIMAL(2,1)
);

CREATE TABLE orders (
    order_id INT AUTO_INCREMENT PRIMARY KEY,
    customer_id INT,
    restaurant_id INT,
    order_date DATE,
    order_amount DECIMAL(10,2),
    delivery_time INT,
    payment_method VARCHAR(50),
    FOREIGN KEY (customer_id) REFERENCES customers(customer_id),
    FOREIGN KEY (restaurant_id) REFERENCES restaurants(restaurant_id)
);

CREATE TABLE order_items (
    order_item_id INT AUTO_INCREMENT PRIMARY KEY,
    order_id INT,
    item_name VARCHAR(100),
    quantity INT,
    price DECIMAL(10,2),
    FOREIGN KEY (order_id) REFERENCES orders(order_id)
);


INSERT INTO customers (customer_name, city, signup_date) VALUES
('Rohan Verma', 'Mumbai', '2023-04-15'),
('Ananya Singh', 'Delhi', '2023-05-20'),
('Karan Patel', 'Pune', '2023-06-10'),
('Priya Mehta', 'Bangalore', '2023-07-05'),
('Sneha Nair', 'Hyderabad', '2023-08-12');

INSERT INTO restaurants (restaurant_name, cuisine_type, city, rating) VALUES
('Urban Tadka', 'Indian', 'Mumbai', 4.5),
('China Town', 'Chinese', 'Delhi', 4.3),
('Burger Shack', 'Fast Food', 'Pune', 4.2),
('Tandoori Nights', 'Indian', 'Bangalore', 4.4),
('Sushi Point', 'Japanese', 'Hyderabad', 4.1);

INSERT INTO orders (customer_id, restaurant_id, order_date, order_amount, delivery_time, payment_method) VALUES
(1, 1, '2024-02-01', 800.00, 30, 'UPI'),
(2, 2, '2024-02-02', 650.00, 35, 'Credit Card'),
(3, 3, '2024-02-03', 450.00, 25, 'Cash'),
(1, 2, '2024-02-04', 550.00, 28, 'UPI'),
(4, 4, '2024-02-05', 900.00, 40, 'Debit Card'),
(5, 5, '2024-02-06', 700.00, 32, 'UPI'),
(2, 1, '2024-02-07', 750.00, 33, 'Wallet'),
(3, 5, '2024-02-08', 500.00, 29, 'UPI');

INSERT INTO order_items (order_id, item_name, quantity, price) VALUES
(1, 'Paneer Butter Masala', 1, 400.00),
(1, 'Butter Naan', 2, 200.00),
(2, 'Veg Noodles', 1, 300.00),
(3, 'Chicken Burger', 1, 250.00),
(4, 'Hakka Noodles', 1, 250.00),
(5, 'Chicken Tikka', 1, 500.00),
(6, 'Sushi Roll', 2, 350.00),
(7, 'Dal Makhani', 1, 300.00),
(8, 'Ramen Bowl', 1, 400.00);




SELECT 
    c.customer_name,
    r.restaurant_name,
    COUNT(o.order_id) AS total_orders
FROM orders o
JOIN customers c ON o.customer_id = c.customer_id
JOIN restaurants r ON o.restaurant_id = r.restaurant_id
GROUP BY c.customer_name, r.restaurant_name
ORDER BY total_orders DESC;


SELECT 
    c.customer_name,
    r.restaurant_name,
    COUNT(o.order_id) AS total_orders,
    SUM(o.order_amount) AS total_spent
FROM orders o
JOIN customers c ON o.customer_id = c.customer_id
JOIN restaurants r ON o.restaurant_id = r.restaurant_id
GROUP BY c.customer_name, r.restaurant_name
ORDER BY total_spent DESC;

-- 3️⃣ Top Restaurants by Revenue
SELECT 
    r.restaurant_name,
    SUM(o.order_amount) AS total_revenue
FROM orders o
JOIN restaurants r ON o.restaurant_id = r.restaurant_id
GROUP BY r.restaurant_name
ORDER BY total_revenue DESC;


SELECT 
    c.city,
    ROUND(AVG(o.delivery_time), 2) AS avg_delivery_time
FROM orders o
JOIN customers c ON o.customer_id = c.customer_id
GROUP BY c.city
ORDER BY avg_delivery_time;


SELECT 
    r.cuisine_type,
    COUNT(o.order_id) AS total_orders
FROM orders o
JOIN restaurants r ON o.restaurant_id = r.restaurant_id
GROUP BY r.cuisine_type
ORDER BY total_orders DESC;


SELECT 
    DATE_FORMAT(order_date, '%Y-%m') AS month,
    SUM(order_amount) AS total_sales
FROM orders
GROUP BY month
ORDER BY month;


SELECT 
    c.customer_name,
    SUM(o.order_amount) AS total_spent
FROM orders o
JOIN customers c ON o.customer_id = c.customer_id
GROUP BY c.customer_name
ORDER BY total_spent DESC
LIMIT 5;


SELECT 
    payment_method,
    COUNT(order_id) AS total_orders
FROM orders
GROUP BY payment_method
ORDER BY total_orders DESC;
