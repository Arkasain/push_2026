use  `sales-e_commerce`;

--  Customers Table ---

CREATE TABLE customers (
    customer_id INT PRIMARY KEY,
    customer_name VARCHAR(50),
    city VARCHAR(50),
    signup_date DATE
);

INSERT INTO customers VALUES
(1, 'Amit Sharma', 'Delhi', '2023-01-15'),
(2, 'Priya Singh', 'Mumbai', '2023-02-20'),
(3, 'Rahul Verma', 'Bangalore', '2023-03-10'),
(4, 'Sneha Gupta', 'Delhi', '2023-04-05'),
(5, 'Arjun Mehta', 'Chennai', '2023-05-12');


-- - Products Table ---

CREATE TABLE products (
    product_id INT PRIMARY KEY,
    product_name VARCHAR(50),
    category VARCHAR(50),
    price DECIMAL(10,2)
);

INSERT INTO products VALUES
(101, 'Laptop', 'Electronics', 60000),
(102, 'Smartphone', 'Electronics', 30000),
(103, 'Shoes', 'Fashion', 2000),
(104, 'Watch', 'Fashion', 5000),
(105, 'Headphones', 'Electronics', 2500);


-- Orders Table--


CREATE TABLE orders (
    order_id INT PRIMARY KEY,
    customer_id INT,
    order_date DATE,
    status VARCHAR(20),
    FOREIGN KEY (customer_id) REFERENCES customers(customer_id)
);


INSERT INTO orders VALUES
(1001, 1, '2023-06-01', 'Delivered'),
(1002, 2, '2023-06-05', 'Delivered'),
(1003, 1, '2023-07-10', 'Cancelled'),
(1004, 3, '2023-07-15', 'Delivered'),
(1005, 4, '2023-08-01', 'Delivered'),
(1006, 5, '2023-08-10', 'Delivered');



-- - Order Items Table ---


CREATE TABLE order_items (
    order_item_id INT PRIMARY KEY,
    order_id INT,
    product_id INT,
    quantity INT,
    FOREIGN KEY (order_id) REFERENCES orders(order_id),
    FOREIGN KEY (product_id) REFERENCES products(product_id)
);


INSERT INTO order_items VALUES
(1, 1001, 101, 1),
(2, 1001, 105, 2),
(3, 1002, 102, 1),
(4, 1002, 103, 2),
(5, 1003, 104, 1),
(6, 1004, 101, 1),
(7, 1004, 103, 1),
(8, 1005, 105, 3),
(9, 1006, 102, 1);



-- TOTAL REVENUE ---

 SELECT 
      P.PRODUCT_NAME,
      P.PRODUCT_ID,
      P.PRICE,
      SUM(P.PRICE*O.QUANTITY)AS REVENUE
 FROM PRODUCTS P
 JOIN ORDER_ITEMS O
      ON O.PRODUCT_ID = P.PRODUCT_ID
 group by
        P.PRODUCT_ID,
        P.PRODUCT_NAME,
        P.PRICE
 LIMIT 5;



-- Write a query to display all customers from Delhi.--

SELECT CITY , CUSTOMER_NAME FROM CUSTOMERS
WHERE  CITY = "DELHI" ;

-- Find all products under the ‘Electronics’ category.--

SELECT PRODUCT_NAME , CATEGORY FROM products
WHERE category="ELECTRONICS";

-- Show all orders that were cancelled.

SELECT ORDER_ID , STATUS FROM ORDERS
WHERE STATUS = " CANCELED";

-- Count total number of customers.--
SELECT COUNT(customer_ID) FROM customers;

-- Find the total number of products available.--
SELECT COUNT(*) AS TOTAL FROM PRODUCTS;

-- Display customers who signed up after March 2023.-- 
SELECT customer_name , signup_date from customers where signup_date > "2023-03-01" ;

-- Show all orders placed in July 2023 --
select * from orders where order_date between "2023-07-01" and "2023-07-30";