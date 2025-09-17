-- use skillytixs;
-- create table online_sales(
-- order_id int,
-- order_date DATE,
-- amount DECIMAL(10,2),
-- product_id int
-- );
-- insert into online_sales(order_id,order_date,amount,product_id)VALUES
-- (1,'2023-01-05',250.00,101),
-- (2,'2023-01-10',150.00,102),
-- (3,'2023-02-14',500.00,103),
-- (4,'2023-02-28',300.00,104),
-- (5,'2023-03-05',700.00,105),
-- (6,'2023-03-15',450.00,101),
-- (7,'2023-04-01',600.00,106),
-- (8,'2023-04-20',200.00,107),
-- (9,'2023-05-11',800.00,108),
-- (10,'2023-05-30',900.00,109);

#selecting the online_sales table
select * from online_sales;
#i want to select 5 where order_id is 5
select * from online_sales where order_id = 1;
#i want to select order id all where id is greater than 5
select * from online_sales where order_id>=5;
#i want to select order id all where id is greater than 5 and amount is greater than 500
select * from online_sales where order_id >=5 and amount >=500;
#by using between function lets perform
select * from online_sales where amount between 800 and 900 ;
#let's extracting the order_date 
select extract(year from order_date) as year,extract(month from order_date ) as  month from online_sales;
#finding the average revenue per order
select sum(amount)/count(distinct order_id) as avg_revenue_per_order from online_sales;
#Monthly revenue and order volume
select extract(year from order_date) as year,extract(month from order_date ) as  month,sum(amount)as total_revenue,count(distinct order_id)as order_volume from online_sales group by year,month order by year,month;
#average revenue per order
select sum(amount)/count(distinct order_id)as avg_revenue_per_order from online_sales;






