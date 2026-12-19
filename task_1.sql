use sql_task;
-- CREATE TABLE Products (
--     ProductID   INT PRIMARY KEY,
--     ProductName VARCHAR(100) NOT NULL,
--     Category    VARCHAR(50)  NOT NULL,
--     Price       DECIMAL(10,2) NOT NULL,
--     Stock       INT NOT NULL DEFAULT 0,
--     Rating      DECIMAL(2,1),
--     Discount    INT          -- NULL allowed (percentage)
-- );
-- INSERT INTO Products (ProductID, ProductName, Category, Price, Stock, Rating, Discount) VALUES
-- (101, 'Samsung Phone', 'Electronics', 25000, 15, 4.5, 10),
-- (102, 'Nike Shoes',    'Fashion',      3500,  25, 4.2, 15),
-- (103, 'Apple iPhone',  'Electronics', 75000,  8, 4.8, NULL),
-- (104, 'Puma T-Shirt',  'Fashion',      1200,  40, 3.9, 20),
-- (105, 'Dell Laptop',   'Electronics', 55000,  5, 4.6, 5),
-- (106, 'Wooden Chair',  'Furniture',    4500,  12, 4.1, NULL),
-- (107, 'Samsung TV',    'Electronics', 42000,  0, 4.3, 12),
-- (108, 'Office Table',  'Furniture',    8500,  10, 4.0, 8),
-- (109, 'Adidas Shoes',  'Fashion',      5000,  18, 4.7, 10),
-- (110, 'HP Laptop',     'Electronics', 48000,  7, 4.4, NULL);
-- b) Display the top three most expensive products that are available in stock and do not belong to the Furniture category.
-- c) Calculate the minimum price, maximum price, average price and total stock of Electronics products whose discount is not NULL. Display meaningful column names using aliases.
-- d) Display products whose names start with 'S' or end with 'Laptop', excluding products whose stock is zero.
-- e) Increase the price by 10% for Electronics products whose rating is greater than 4.4 and whose discount is either NULL or less than 10%.
-- f) Delete products whose stock is zero or whose rating is below 4.0 and price is less than ₹1,500

select ProductName,Price,Rating from Products where category in ('Fashion','Electronics') and price between 3000 and 60000 and rating>4.2 and stock>0 order by rating desc;
select ProductName from Products where category not in ("Furniture") order by Price asc Limit 3;
select max(price) as maximum_price,min(price) as minimum_price,avg(price) as average_price,sum(stock) as total_stock from products where discount is not null;
SELECT ProductName
FROM Products
WHERE ProductName LIKE 'S%' OR ProductName LIKE '%Laptop' AND Stock NOT IN (0);
update Products set price=price+price*0.10 where rating>4.4 and discount is not null or discount>0.10;
delete from Products where stock=0 or rating <4.0 and price<1500;