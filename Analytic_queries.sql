-- E-COMMERCE ANALYTIC QUERIES

-- 1.TOTAL REVENUE
Select Sum(total_amount) as total_revenue from orders;

-- 2.TOTAL NUMBER OF ORDERS
Select Count(*) as Total_orders from orders;

-- 3.AVERAGE ORDER VALUE
Select Round(Avg(total_amount),2) as Average_order_Value from orders;

-- 4.THREE MOST EXPENSIVE PRODUCTS
Select product_name,price from Products
order by Price desc 
Limit 3;

-- 5.PRODUCTS WITH LOWEST STOCK
Select product_name , stock_quantity from Products
where stock_quantity <= 25;

-- 6.WHICH USER ORDERED WHICH PRODUCT
Select u.first_name,u.last_name,o.order_id,p.product_name,oi.quantity,oi.total_price
From Users u 
Join Orders o
on u.user_id = o.user_id
Join order_item oi
on o.order_id = oi.order_id
Join Products p
on oi.product_id = p.product_id;

-- 7.BEST SELLING PRODUCTS
Select p.product_name,Sum(oi.quantity) as total_units_sold
From order_item oi
Join Products p
on oi.product_id = p.product_id
group by p.product_name
order by total_units_sold desc;

-- 8.REVENUE BY CATEGORY
Select c.category_name , Sum(oi.total_price) as category_revenue
From order_item oi
Join Products p
on oi.product_id = p.product_id
Join Category c
on c.category_id = p.category_id
group by c.category_name
order by category_revenue desc;

-- 9.TOP CUSTOMERS BY SPENDING
Select u.first_name,u.last_name , Sum(o.total_amount) as total_spent
From Users u
Join Orders o
on u.user_id = o.user_id
group by u.first_name,u.last_name
order by total_spent desc ;

-- 10. MONTHLY SALES TREND
Select Date_Trunc('month',order_date) as month,
sum(total_amount) as monthly_revenue
From Orders
group by month
order by month;

-- 11.REPEAT CUSTOMERS
Select u.first_name,u.last_name,Count(o.order_id) as Total_orders
From Users u
Join Orders o
on u.user_id = o.user_id
group by u.first_name,u.last_name
having count(o.order_id) > 1
order by Total_orders desc ;

-- 12.COUNT ORDERS BY STATUS
Select order_status,
	Count(*) as total_orders
From orders
group by order_status
order by total_orders desc;

-- 13.REVENUE BY PAYMENT METHOD
Select payment_method,
	Sum(total_amount) as total_revenue,
	Count(order_id) as total_orders
From Orders
group by payment_method
order by total_revenue desc;

-- 14.AVERAGE RATING BY CATEGORY
Select c.category_name,Round(Avg(p.rating),2) as Average_rating From Products p
Join Category c
on p.category_id = c.category_id
group by c.category_name
order by Average_rating desc;

-- 15.FIRST PURCHASE MONTH PER USER
with user_first_order as(
	Select
	    u.user_id,
		u.first_name,
		u.last_name,
		min(Date_Trunc('month',o.order_date)) as first_month
		from Users u
		Join Orders o
		on u.user_id = o.user_id
		group by u.user_id,u.first_name,u.last_name
)
Select * from user_first_order;

-- 16.ORDER RANKINGS FOR EACH USER
Select 
	u.first_name,
	u.last_name,
	o.order_id,
	o.total_amount,
	Row_Number() Over(
		Partition by u.user_id
		order by o.total_amount desc
	) as order_rank
From Users u
Join orders o
on u.user_id = o.user_id;
