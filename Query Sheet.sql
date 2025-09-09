select * from retail_sales;

select * from retail_sales
limit 10;

alter table retail_sales
rename column sale_id to sale_date;

select 
   count(*)
from retail_sales;

select * from retail_sales
where transaction_id is null;

select * from retail_sales
where
    transaction_id is null
	or
	sale_date is null
	or
	gender is null
	or
	category is null
	or 
	quantity is null
	or 
	cogs is null
	or
	total_sale is null;
	
delete from retail_sales
where
    transaction_id is null
	or
	sale_date is null
	or
	gender is null
	or
	category is null
	or 
	quantity is null
	or 
	cogs is null
	or
	total_sale is null;

--Data Exploration
__ No of sales done

select count (*) as total_sale from retail_sales

-- How many customer we have?

select count(customer_id) as total_size from retail_sales

select distinct category from retail_sales

--Data Analysis & Business Key Problems & Answers

-- To retrieve all columns for sales made on '2022-11-05'
select *
from retail_sales
where sale_date = '2022-11-05';

--To retrieve all transactions where the category is clothing and the quantity sold is more this month of Nov-2022

select 
   category,
   sum(quantity) as total_quantity
from retail_sales
where category = 'clothing'
   and
   to_char(sale_date,'YYYY-MM')='2022-11'
group by 1

select *
from retail_sales
where 
   category = 'Clothing'
   and
   to_char(sale_date,'YYYY-MM')= '2022-11'
   and
   quantity >= 4

-- To calculate the total sales for each category.

select
     category,
	 sum(total_sale) as net_sale,
	 count(*) as total_orders
from retail_sales
group by 1

-- To find the average age of customers who purchases items from 'Beauty' category.

select 
    round(avg(age), 2) as avg_age
from retail_sales
where category = 'Beauty'

-- To find all transactions where the total_sales is greater than 1000.

select *
from retail_sales
where total_sale > 1000

-- To find the total number of transactions(transactions_id) made by each gender in each category.

select
    category,
	gender,
	count(*) as total_trans
from retail_sales
group by category, gender
order by 1

-- To calculate the average sale for each month. To find out best selling month in eachh year.

select 
    extract(year from sale_date) as year,
    extract(month from sale_date) as month,
    avg(total_sale) as avg_sale,
    rank() over (
        partition by extract(year from sale_date) 
        order by avg(total_sale) desc
    ) as sales_rank
from retail_sales
group by 1, 2
order by year, sales_rank;



