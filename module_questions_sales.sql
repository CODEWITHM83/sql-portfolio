use student;
 CREATE TABLE Sales (
    sale_id INT PRIMARY KEY,
    product_id INT,
    quantity_sold INT,
    sale_date DATE,
    total_price DECIMAL(10, 2)
);

INSERT INTO Sales (sale_id, product_id, quantity_sold, sale_date, total_price) VALUES
(1, 101, 5, '2024-01-01', 2500.00),
(2, 102, 3, '2024-01-02', 900.00),
(3, 103, 2, '2024-01-02', 60.00),
(4, 104, 4, '2024-01-03', 80.00),
(5, 105, 6, '2024-01-03', 90.00);

---------------------------------------------------------------------------------------------------------------------

CREATE TABLE Products (
    product_id INT PRIMARY KEY,
    product_name VARCHAR(100),
    category VARCHAR(50),
    unit_price DECIMAL(10, 2)
);

INSERT INTO Products (product_id, product_name, category, unit_price) VALUES
(101, 'Laptop', 'Electronics', 500.00),
(102, 'Smartphone', 'Electronics', 300.00),
(103, 'Headphones', 'Electronics', 30.00),
(104, 'Keyboard', 'Electronics', 20.00),
(105, 'Mouse', 'Electronics', 15.00);
-------------------------------------------
---Categorize sales as "High", "Medium", or "Low" based on total price 
---(e.g., > $200 is High, $100-$200 is Medium, < $100 is Low).


create function fn_getsalary(@salary decimal(10,2)) 
returns varchar (50)
begin 
declare @messg varchar(50)
select @messg =case
when @salary>200 then 'High'
when @salary between 100 and 200 then 'medium'
when @salary <100  then 'low' 
end 
return @messg
end 
select  sale_id, product_id,total_price ,dbo.fn_getsalary (total_price)'Categorize sales ' from sales 
--------------------------------------------------------------------------------------------------------------
------Identify sales where the quantity sold is greater than the average quantity sold.
create proc sp_sales 
as

select * from sales where quantity_sold>(select avg(quantity_sold) from sales) 
go
exec sp_sales;
--------------------------------------------------------------------------------------------------------
----Extract the month and year from the sale date and count the number of sales for each month.
create proc sp_date 
as
select convert(varchar(50),month(sale_date)) +' , '+ convert(varchar(50),year(sale_date)) 'Month , Year',
--select MONTH(sale_date)as Month,year(sale_date)'year',count(sale_id)'sales' from Sales group by MONTH(sale_date),year(sale_date);
count(sale_id)'Sales Count'
from sales
group by month(sale_date) , year(sale_date)  
go
exec sp_date
------------------------------------------------------------------------------------
-----Calculate the number of days between the current date and the sale date for each sale.	
alter proc sp_date
as
select sale_id ,sale_date,DATEDIFF(day,sale_date,getdate())'sales day' from sales order by sale_date;
go
exec sp_date
-------------------------------------------------------------------------------------------

use student;
--------Identify sales made during weekdays versus weekends.
--------------------------------------------------------------------------------------------------------
update Sales set sale_date=convert(date,'2024/01/07') where sale_id=1;

create proc sp_weeksales
as
declare @weekday decimal(10,2)
declare @weekends decimal(10,2)

select @weekday= sum(total_price) from sales where DATEPART(weekday,sale_date) between 2 and 6
select @weekends= sum(total_price)from sales where DATEPART(WEEKDAY,sale_date) in (1 , 7)
print 'Weekday sales:'+convert(varchar(50),@weekday) 
print 'Weekends sales:'+convert(varchar(50),@weekends)
go
select * from sales;
select * from Products;
----List the Top 3 Products by Revenue Contribution Percentage

create procedure get_top3product_revenue
as
begin

select top 3 p.product_id,p.product_name,sum(s.total_price) as total_revenue,
(sum(s.total_price)*100)/(select sum(total_price)from sales)as revenue_percentage
from sales s
join
products p on
s.product_id=p.product_id
group by p.product_id ,p.product_name order by revenue_percentage desc
end

go
exec get_top3product_revenue;

---Retrieve the product details (name, category, unit price) for products
---that have a quantity sold greater than the average quantity sold across all products
create proc sp_products
as
select product_id,  Product_name,category,unit_price from Products where product_id in
(
  select product_id from Sales where quantity_sold>(select avg(quantity_sold) from Sales)
)
go
exec sp_products
------------------------------------------------------------------------
---Create a query that lists the product names along with their corresponding sales count.
create proc sp_sales_count
as
select s.PRODUCT_id ,p.product_name,s.quantity_sold
from sales s
join
Products p on
p.product_id=s.product_id order by s.quantity_sold
go
exec sp_sales_count

---Write a query to find all sales where the total price is greater than the average total price of all sales.
create proc sp_total_price
as
select * from sales where total_price>(select avg(total_price) from Sales)
go
exec sp_total_price;

------Develop a stored procedure named Update_Unit_Price that updates the unit price of 
----- a product in the Products table based on the provided product_id.
create proc update_unit_price @product_id int, @unit_price decimal(10,2)
as
update Products set unit_price=@unit_price where product_id=@product_id
go

declare @unit_price decimal(10,2) 
exec update_unit_price 101, 3000
exec update_unit_price 102, 5000
select * from Update_Unit_Price;
----OR----------------------------
alter proc update_unit_price @product_id int, @unit_price decimal(10,2) 
as
declare @u_p decimal(10,2)
select @u_p=unit_price from Products where product_id= @product_id
update Products set unit_price=@unit_price where product_id=@product_id
print 'Original Unit_price'+convert (varchar(50),@u_p)
print 'Updated Unit_price'+ convert(varchar( 50),@unit_price)
go
exec update_unit_price 103,2000
--------------------------------
----Implement a transaction that inserts a new products into the  Products table  and then adds a corresponding sale record
----into  the Sales table, ensuring that both operations are either fully completed or fully rolled back
begin transaction
begin try
---insert pdroduct
insert into products values(107,'SSD','Electronics',2000);
---insert sales
insert into sales values(7,107,7,convert(date,'2025-5-21'),14000);
commit transaction
end try
begin catch
print Error_message()
rollback transaction
end catch
select * from sales;
select *  from Products;