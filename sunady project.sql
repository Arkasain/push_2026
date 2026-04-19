-- select customer_name , city from customers;
-- select customer_name , city from customers where city = "kolkata";
-- select signup_date , customer_name from customers where signup_date > "2023-01-01";
-- select * from customers order by signup_date desc;
-- select count(*) from customers;
-- select distinct city from customers;
-- select customer_name from customers where customer_name like "%_1";
-- select customer_name , city from customers where city = ("delhi") or city= ("mumbai");
-- select customer_name , customer_id from customers where customer_id >10;

---------------------------------------------------------------------------------------------------------------------------------------------------------------------------

SELECT city, COUNT(*) AS total_customers FROM customers GROUP BY city; 
SELECT city, COUNT(*) AS total_customers FROM customers GROUP BY city order by total_customers desc limit 1; 


SELECT year( signup_date) ,count(signup_date) AS total_customers FROM customers group by year(signup_date) order by total_customers; -- limit 1 offset 1 ; 

-- SELECT YEAR(signup_date) AS signup_year,
--        COUNT(*) AS total_customers
-- FROM customers
-- GROUP BY YEAR(signup_date)
-- ORDER BY signup_year;

-- Find cities having more than 2 customers---
select  city , count(customer_id) as total_customer from customers group by city  ;

-- Get the earliest signup date.
select signup_date from customers order by  signup_date asc limit 1;

-- Get the latest signup date.
select max(signup_date) as latest_date from customers;

-- Count customers who signed up in 2023.

select  count(customer_id) as new_customer from customers where year(signup_date) = "2023-00-00";

-- Find average number of signups per city (conceptual aggregation).

SELECT AVG(city_count) AS avg_signups_per_city
FROM (
    SELECT city, COUNT(*) AS city_count
    FROM customers
    GROUP BY city
) AS city_data;-- [[[[[complicaetd]]]]]



-- Group customers by city and sort by highest count.

select count(customer_id), city as new_customer from customers group by city order by new_customer  asc limit 1 ;



-- Find duplicate cities (if any).
select distinct(city) as new_city from customers;


-- Extract year from signup_date.
select distinct(year(signup_date)) from customers; 
select year(signup_date) from customers; 

-- Extract month from signup_date.
select month(signup_date) from customers;


-- Find customers who signed up in the last 1 year.
-- select customer_id , customer_name , signup_date from customers where signup_date="2023-00-00" between signup_date = "2024-00-00";
-- SELECT *FROM customers WHERE signup_date >= CURDATE() - INTERVAL 1 YEAR;



-- Categorize customers: Before 2023 → "Old" , After 2023 → "New"

-- SELECT *,CASE WHEN year(signup_date) < 2023 THEN 'Old'ELSE 'New' END AS Customer_Type
-- FROM customers;


-- Find customers who signed up in January (any year).

select customer_id , customer_name , month(signup_date) from customers where month(signup_date)=1;

-- Get the second earliest signup date.

select customer_id , customer_name , signup_date from customers order by  signup_date asc limit 1 offset 1  ;

-- Find customers from the city with the highest count.
        
     --    SELECT * FROM customers 
-- WHERE city = (
--     SELECT city
--     FROM customers
--     GROUP BY city
--     ORDER BY COUNT(*) DESC
--     LIMIT 1
-- );



-- Get customers who signed up on the same date as someone else.


SELECT *
FROM customers
WHERE signup_date IN (
    SELECT signup_date
    FROM customers
    group by  signup_date
    HAVING COUNT(*) > 1
);


select city, count(*) as total from customers as new_anme group by city order by city asc;