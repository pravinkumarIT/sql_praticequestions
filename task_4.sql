-- CREATE TABLE Bookings (
--     BookingID   INT PRIMARY KEY,
--     MovieName   VARCHAR(100) NOT NULL,
--     Genre       VARCHAR(50)  NOT NULL,
--     Tickets     INT NOT NULL,
--     TicketPrice DECIMAL(10,2) NOT NULL,
--     PaymentMode VARCHAR(20) NOT NULL,
--     Status      VARCHAR(20) NOT NULL,
--     Rating      DECIMAL(2,1)   -- NULL allowed
-- );

-- INSERT INTO Bookings (BookingID, MovieName, Genre, Tickets, TicketPrice, PaymentMode, Status, Rating) VALUES
-- (401, 'Leo',        'Action',   4, 250, 'UPI',  'Confirmed', 4.5),
-- (402, 'Jailer',     'Action',   2, 300, 'Card', 'Confirmed', 4.7),
-- (403, 'Good Night', 'Comedy',   3, 180, 'Cash', 'Cancelled', NULL),
-- (404, 'Vikram',     'Action',   5, 280, 'UPI',  'Confirmed', 4.9),
-- (405, 'Love Today', 'Romance',  2, 200, 'UPI',  'Pending',   NULL),
-- (406, 'Doctor',     'Comedy',   6, 220, 'Card', 'Confirmed', 4.3),
-- (407, 'Master',     'Action',   1, 250, 'Cash', 'Confirmed', 4.1),
-- (408, 'Dada',       'Romance',  4, 190, 'Card', 'Pending',   NULL),
-- (409, 'Don',        'Comedy',   3, 210, 'UPI',  'Confirmed', 4.2),
-- (410, 'Kaithi',     'Thriller', 5, 260, 'UPI',  'Confirmed', 4.8);
-- a) Display confirmed bookings belonging to Action or Thriller genres where the number of tickets is between 2 and 5, ticket price is greater than ₹200 and payment mode is not Cash.
-- b) Display MovieName, Tickets, TicketPrice and total booking amount using the alias Total_Amount. Retrieve the top three confirmed bookings with the highest total booking amount.
-- c) Calculate the total number of tickets sold, total booking revenue, average ticket price, minimum ticket price and maximum ticket price for confirmed bookings made through UPI or Card.
-- d) Display movies whose names contain the letter 'a' or have exactly three characters, whose ratings are not NULL and whose genre is not Romance. Sort the results by rating in descending order.
-- e) Reduce the ticket price by 20% for confirmed bookings with at least four tickets, provided the payment mode is UPI and the rating is above 4.5.
-- f) Insert a new booking with the following details. Then display all pending bookings whose total booking amount exceeds ₹500.
select Moviename from Bookings where Genre in ('action','thriller') and Tickets between 2 and 5 and ticketprice>200 and paymentmode not in ('cash');
select moviename,tickets,ticketprice,tickets*ticketprice as Total_amount from Bookings order by total_amount asc limit 3;
select sum(tickets) as ticketsold,sum(tickets*ticketprice) as Total_amount,avg(ticketprice),max(ticketprice),max(ticketprice) from bookings where paymentmode in ('card','upi') and status="confirmed";
select moviename from bookings where moviename like '%a__' and rating is not null and genre not in ("Romance") order by rating desc;
update Bookings set TicketPrice=TicketPrice*0.80 where Status='Confirmed' and Tickets>=4 and PaymentMode='UPI' and Rating>4.5;
insert into Bookings (BookingID, MovieName, Genre, Tickets, TicketPrice, PaymentMode, Status, Rating) values (411, 'MovieName', 'Genre', 0, 0, 'UPI', 'Pending', NULL);
select * from Bookings where Status='Pending' and Tickets*TicketPrice>500;

