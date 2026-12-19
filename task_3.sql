CREATE TABLE Orders (
    OrderID      INT PRIMARY KEY,
    CustomerName VARCHAR(100) NOT NULL,
    Restaurant   VARCHAR(100) NOT NULL,
    Amount       DECIMAL(10,2) NOT NULL,
    DeliveryFee  DECIMAL(10,2) NOT NULL,
    Status       VARCHAR(20) NOT NULL,
    Rating       DECIMAL(2,1)   -- NULL allowed
);

INSERT INTO Orders (OrderID, CustomerName, Restaurant, Amount, DeliveryFee, Status, Rating) VALUES
(301, 'Arun',   'Pizza Hub',     850,  40, 'Delivered', 4.5),
(302, 'Priya',  'Burger King',   450,  30, 'Delivered', 4.2),
(303, 'Kavin',  'Spice Kitchen', 1200, 50, 'Cancelled', NULL),
(304, 'Divya',  'Pizza Hub',     950,  40, 'Delivered', 4.8),
(305, 'Ravi',   'Royal Biryani', 650,  35, 'Pending',   NULL),
(306, 'Meena',  'Burger King',   300,  25, 'Delivered', 3.8),
(307, 'Suresh', 'Spice Kitchen', 1500, 60, 'Delivered', 4.9),
(308, 'Kavya',  'Royal Biryani', 750,  35, 'Cancelled', NULL),
(309, 'Rajesh', 'Pizza Hub',     1800, 70, 'Delivered', 4.7),
(310, 'Anitha', 'Spice Kitchen', 550,  30, 'Pending',   NULL);
-- a) Display orders whose amount is between ₹500 and ₹1,500, delivery status is Delivered and rating is greater than or equal to 4.5. Exclude orders from Burger King.
-- b) Display the CustomerName, Restaurant and combined amount of food and delivery charges. Name the calculated column Total_Payable. Display only the top three delivered orders based on Total_Payable.
-- c) Calculate the total revenue, average order amount, maximum order amount and number of delivered orders from Pizza Hub or Spice Kitchen. Include delivery charges when calculating total revenue.
-- d) Display orders whose restaurant name starts with 'P' or ends with 'Kitchen', whose rating is not NULL and whose delivery fee is greater than ₹30. Sort the results by rating in descending order and amount in ascending order.
-- e) Set the delivery fee to zero for delivered orders whose amount is greater than ₹1,000 and rating is greater than 4.5.
-- f) Delete orders whose status is Cancelled, rating is NULL and order amount is less than ₹1,000.

select * from Orders where Amount between 500 and 1500 and Status='Delivered' and Rating>=4.5 and Restaurant<>'Burger King';

select CustomerName, Restaurant, Amount+DeliveryFee as Total_Payable from Orders where Status='Delivered' order by Total_Payable desc limit 3;

select sum(Amount+DeliveryFee) as total_revenue, avg(Amount) as average_order_amount, max(Amount) as maximum_order_amount, count(*) as delivered_orders from Orders where Status='Delivered' and Restaurant in ('Pizza Hub','Spice Kitchen');

select * from Orders where (Restaurant like 'P%' or Restaurant like '%Kitchen') and Rating is not null and DeliveryFee>30 order by Rating desc, Amount asc;

update Orders set DeliveryFee=0 where Status='Delivered' and Amount>1000 and Rating>4.5;

delete from Orders where Status='Cancelled' and Rating is null and Amount<1000;