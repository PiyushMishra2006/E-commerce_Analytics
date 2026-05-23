--Users Data
INSERT INTO Users 
(first_name, last_name, email, phone, gender, age, city, state_name, country)
VALUES
('Rahul', 'Sharma', 'rahul.sharma@gmail.com', '9876543210', 'Male', 25, 'Delhi', 'Delhi', 'India'),
('Priya', 'Verma', 'priya.verma@gmail.com', '9123456780', 'Female', 22, 'Lucknow', 'Uttar Pradesh', 'India'),
('Amit', 'Singh', 'amit.singh@gmail.com', '9988776655', 'Male', 30, 'Jaipur', 'Rajasthan', 'India'),
('Sneha', 'Gupta', 'sneha.gupta@gmail.com', '9012345678', 'Female', 27, 'Mumbai', 'Maharashtra', 'India'),
('Rohan', 'Patel', 'rohan.patel@gmail.com', '9345678901', 'Male', 29, 'Ahmedabad', 'Gujarat', 'India'),
('Anjali', 'Mehta', 'anjali.mehta@gmail.com', '9456123789', 'Female', 24, 'Chandigarh', 'Punjab', 'India'),
('Karan', 'Yadav', 'karan.yadav@gmail.com', '9765432109', 'Male', 31, 'Patna', 'Bihar', 'India'),
('Neha', 'Joshi', 'neha.joshi@gmail.com', '9234567810', 'Female', 26, 'Bhopal', 'Madhya Pradesh', 'India'),
('Vikas', 'Mishra', 'vikas.mishra@gmail.com', '9898989898', 'Male', 28, 'Kanpur', 'Uttar Pradesh', 'India'),
('Pooja', 'Reddy', 'pooja.reddy@gmail.com', '9112233445', 'Female', 23, 'Hyderabad', 'Telangana', 'India');

--Category Data
Insert into Category(category_name,description)
Values
('Electronics','Electronics gadgets and devices'),
('Clothing','Fashion and apparel'),
('Books','Educational and Entertainment books'),
('Home appliances','Household appliances');

--Products Data
INSERT INTO Products
(product_name, brand, price, stock_quantity, category_id, rating)
VALUES
('iPhone 15', 'Apple', 79999.00, 25, 1, 4.8),
('Galaxy S24', 'Samsung', 74999.00, 30, 1, 4.7),
('Bluetooth Speaker', 'JBL', 3499.00, 40, 1, 4.5),
('Men T-Shirt', 'Puma', 799.00, 80, 2, 4.2),
('Running Shoes', 'Nike', 4999.00, 50, 2, 4.6),
('Women Jacket', 'Zara', 2999.00, 35, 2, 4.4),
('Python Programming', 'O Reilly', 899.00, 60, 3, 4.9),
('Data Science Handbook', 'Packt', 1199.00, 30, 3, 4.7),
('Microwave Oven', 'LG', 8999.00, 15, 4, 4.3),
('Air Purifier', 'Philips', 12499.00, 12, 4, 4.5);

--Orders Data
INSERT INTO Orders
(user_id, total_amount, order_status, payment_method, shipping_address)
VALUES
(1, 79999.00, 'Delivered', 'Credit Card',
 'Delhi, India'),
(2, 899.00, 'Pending', 'UPI',
 'Lucknow, Uttar Pradesh'),
(3, 4999.00, 'Shipped', 'Debit Card',
 'Jaipur, Rajasthan'),
(4, 3499.00, 'Delivered', 'Net Banking',
 'Mumbai, Maharashtra'),
(5, 12499.00, 'Pending', 'Cash on Delivery',
 'Ahmedabad, Gujarat'),
(6, 799.00, 'Delivered', 'UPI',
 'Chandigarh, Punjab'),
(7, 68999.00, 'Shipped', 'Credit Card',
 'Patna, Bihar'),
(8, 1199.00, 'Cancelled', 'Debit Card',
 'Bhopal, Madhya Pradesh'),
(9, 2999.00, 'Delivered', 'UPI',
 'Kanpur, Uttar Pradesh'),
(10, 8999.00, 'Pending', 'Cash on Delivery',
 'Hyderabad, Telangana');
 
Insert Into Orders(user_id,total_amount,order_status,payment_method,shipping_address)
Values
(1,12000,'Delivered','UPI','Delhi,India'),
(2,3000,'Delivered','Debit Card','Mumbai,India'),
(3,2200,'Shipped','UPI','Lucknow,India');

--Order_item Data
INSERT INTO order_item
(order_id, product_id, quantity, price_per_unit, total_price)
VALUES
(1, 11, 1, 79999.00, 79999.00),      -- iPhone
(2, 17, 1, 899.00, 899.00),          -- Python book
(3, 15, 1, 4999.00, 4999.00),        -- Running shoes
(4, 13, 1, 3499.00, 3499.00),        -- Bluetooth speaker
(5, 20, 1, 12499.00, 12499.00),     -- Air purifier
(6, 14, 1, 799.00, 799.00),          -- T-shirt
(7, 11, 1, 68999.00, 68999.00),      -- Laptop (adjust if needed)
(8, 18, 1, 1199.00, 1199.00),        -- Data Science book
(9, 16, 1, 2999.00, 2999.00),        -- Jacket
(10, 19, 1, 8999.00, 8999.00),       -- Microwave
(1, 13, 2, 3499.00, 6998.00),        -- Same order, extra item
(3, 14, 3, 799.00, 2397.00),
(5, 12, 1, 74999.00, 74999.00),
(7, 15, 2, 4999.00, 9998.00),
(10, 18, 2, 1199.00, 2398.00);