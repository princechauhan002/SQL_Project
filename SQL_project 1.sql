create database shopease_private_limited;
use shopease_private_limited;
create table customers(customer_id int primary key, customer_name varchar(50), city varchar(50), sign_up date);
create table products(product_id int primary key, product_name varchar(50), category varchar(50), price int);
create table orders(order_id int primary key,order_date date,customer_id int,product_id int,quantity int, foreign key (customer_id) references customers(customer_id), foreign key (product_id) references products(product_id));
desc products;
desc customers;
desc orders;
select * from customers;
select * from orders;
select * from products;
-- basic
SELECT COUNT(*) from customers;
select count(order_id) from orders;
SELECT SUM(quantity * (SELECT price FROM products WHERE products.product_id = orders.product_id)) AS total_revenue FROM orders;
SELECT category,(SELECT SUM(o.quantity) FROM orders o WHERE o.product_id = products.product_id) AS total_sale FROM products ORDER BY total_sale DESC LIMIT 1;
SELECT category, SUM(quantity * price) AS revenue FROM products p, orders o WHERE o.product_id = p.product_id GROUP BY category ORDER BY revenue DESC LIMIT 1;
-- intermidate 
SELECT city, SUM(quantity * price) AS revenue FROM orders o, products p, customers c WHERE o.product_id = p.product_id AND o.customer_id = c.customer_id GROUP BY city;
SELECT customer_id,SUM(quantity * price) AS total_spent FROM orders o, products p WHERE o.product_id = p.product_id GROUP BY customer_id ORDER BY total_spent DESC LIMIT 5;
SELECT customer_name FROM orders o, customers c WHERE o.customer_id = c.customer_id GROUP BY customer_name HAVING COUNT(*) > 1;
SELECT AVG(quantity * (SELECT price FROM products WHERE product_id = orders.product_id)) AS avg_order_value FROM orders;
-- advance
SELECT product_name, SUM(quantity) AS sold FROM orders o, products p WHERE o.product_id = p.product_id GROUP BY product_name ORDER BY sold DESC LIMIT 1;
SELECT category, SUM(quantity * price) AS revenue FROM orders o, products p WHERE o.product_id = p.product_id AND category IN ('Electronics', 'Fashion') GROUP BY category;
SELECT customer_id, SUM(quantity * price) AS spend_total FROM orders o, products p WHERE o.product_id = p.product_id GROUP BY customer_id ORDER BY spend_total	 DESC;
SELECT product_name, SUM(quantity) AS total_sold FROM orders o, products p WHERE o.product_id = p.product_id GROUP BY product_name ORDER BY total_sold DESC;
SELECT city, SUM(quantity * price) AS sales FROM orders o, products p, customers c WHERE o.product_id = p.product_id AND o.customer_id = c.customer_id GROUP BY city ORDER BY sales DESC;
SELECT customer_id, COUNT(*) AS orders_count FROM orders GROUP BY customer_id HAVING COUNT(*) > 1;
SELECT category, SUM(quantity * price) AS revenue FROM orders o, products p WHERE o.product_id = p.product_id GROUP BY category ORDER BY revenue DESC;
-- final task 
