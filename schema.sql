-- Create Database
Create Database ecommerce_analytics

--Users Table
Create Table Users(
	user_id Serial Primary Key,
	first_name Varchar(50),
	last_name Varchar(50),
	email Varchar(100) Unique,
	phone Varchar(15) ,
	gender Varchar(10),
	age Int ,
	city Varchar(50),
	state_name Varchar(50),
	country Varchar(50),
	created_at Timestamp Default current_timestamp
);

--Category Table
Create Table Category(
	category_id Serial Primary Key,
	category_name Varchar(100) Unique Not Null,
	description Text
);

--Products Table
Create Table Products
(
	product_id Serial Primary Key,
	product_name Varchar(150),
	brand Varchar(100),
	price Numeric(10,2),
	stock_quantity Int ,
	category_id Int ,
	rating Numeric(2,1),
	created_at Timestamp Default current_timestamp,
	Foreign Key (category_id) References Category(category_id)
);

--Orders Table
Create Table Orders(
	order_id Serial Primary key,
	user_id Int ,
	order_date Timestamp Default current_timestamp,
	total_amount Numeric(10,2) Not Null,
	order_status Varchar(20) Default 'Pending',
	payment_method Varchar(30),
	shipping_address Text,
	Foreign Key(user_id) References users(user_id)
);

--Order_item table
Create Table order_item(
	order_item_id Serial Primary Key ,
	order_id Int Not Null ,
	product_id Int Not Null ,
	quantity Int Not Null ,
	price_per_unit Numeric(10,2) Not Null,
	total_price Numeric(10,2) Not Null,
	Foreign Key (order_id) References orders(order_id),
	Foreign Key (product_id) References Products(product_id)
);