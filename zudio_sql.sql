--Q1)CALCULATE THE TOTAL SALES BY ZUDIO--
select sum(total) as total_sales
from zudio_clean_sales_data

--Q2) CALCULATE TOTAL PROFIT EARNED BY ZUDIO--
select sum(sales_profit) as total_profit
from zudio_clean_sales_data

--Q3)FIND THE TOTAL NUMBER OF ZUDIO STORES--
select count(distinct store_number)as total_stores
from zudio_clean_sales_data

-- Q4)CALCULATE OVERALL PROFIT PERCENTAGE OF ZUDIO--
select round(sum(sales_profit)*100.0/sum(total),2)as profit_percentage
from zudio_clean_sales_data

--Q5)FIND THE AVERAGE SELLING PRICE ZUDIO CLOTHING TYPES--
select clothing_type,
round(avg(price),2)as average_selling_price
from zudio_clean_sales_data
group by clothing_type
order by average_selling_price desc

--Q6)WHICH MONTH GENERATES LOWEST  SALES IN 2024--
select month,
max(total)as  highest_sales
from zudio_clean_sales_data
group by month
order by highest_sales asc
limit 1

--Q7) WHICH CATEGORY GENERATES HIGH SALES WHETHER KIDS,MEN OR WOMEN--
 select category,
 sum(total)as highest_sales
 from zudio_clean_sales_data
 group by category
 order by highest_sales desc
 
 --Q8) WHICH STATE GENERATES AND HIGH SALES--
 select state ,
 max(total)as highest_sales
 from zudio_clean_sales_data
 group by state
 order by highest_sales desc
 
 --Q9) WHICH TOP 10 CITIES GENERATES HIGHEST SALES --
 select city,
 max(total)as highest_sales
 from zudio_clean_sales_data
 group by city
 order by highest_sales desc
 limit 10
 
 --Q10)WHICH STORE TYPE PERFORM BETTER IN TERM OF SALES (OWNED OR RENTED)--
 select store_type,
 sum(total) as sales_performance
 from zudio_clean_sales_data
 group by store_type
 order by sales_performance
 