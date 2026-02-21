DROP TABLE IF EXISTS Books;
CREATE TABLE Books (
    Book_ID SERIAL PRIMARY KEY,
    Title VARCHAR(100),
    Author VARCHAR(100),
    Genre VARCHAR(50),
    Published_Year INT,
    Price NUMERIC(10, 2),
    Stock INT
);

DROP TABLE IF EXISTS customers;
CREATE TABLE Customers (
    Customer_ID SERIAL PRIMARY KEY,
    Name VARCHAR(100),
    Email VARCHAR(100),
    Phone VARCHAR(15),
    City VARCHAR(50),
    Country VARCHAR(150)
);

DROP TABLE IF EXISTS orders;
CREATE TABLE Orders (
    Order_ID SERIAL PRIMARY KEY,
    Customer_ID INT REFERENCES Customers(Customer_ID),
    Book_ID INT REFERENCES Books(Book_ID),
    Order_Date DATE,
    Quantity INT,
    Total_Amount NUMERIC(10, 2)
);

SELECT * FROM Books;
SELECT * FROM Customers;
SELECT * FROM Orders;



-- Import Data into Books Table
COPY Books(Book_ID, Title, Author, Genre, Published_Year, Price, Stock) 
FROM 'C:\sql_project\Books.csv' 
CSV HEADER;


-- Import Data into Customers Table
COPY Customers(Customer_ID, Name, Email, Phone, City, Country) 
FROM 'C:\sql_project\Customers.csv'
CSV HEADER;


-- Import Data into Orders Table
COPY Orders(Order_ID, Customer_ID, Book_ID, Order_Date, Quantity, Total_Amount)
FROM 'C:\sql_project\Orders.csv'
CSV HEADER;

-- 1) Retrieve all books in the "Fiction" genre:
select * from books
where genre='Fiction';

SELECT * FROM Books;
SELECT * FROM Customers;
SELECT * FROM Orders;

-- 2) Find books published after the year 1950:
select * from books
where published_year>1950;

-- 3) List all customers from the Canada:
select * from customers
where country='Canada';

-- 4) Show orders placed in November 2023:
select * from orders
where order_date between '2023-11-01' and '2023-11-30';

-- 5) Retrieve the total stock of books available:
select sum(stock) as total_stock 
from books;

-- 6) Find the details of the most expensive book:
select * from books
order by price desc
limit 1;


SELECT * FROM Books;
SELECT * FROM Customers;
SELECT * FROM Orders;

-- 7) Show all customers who ordered more than 1 quantity of a book:
select c.name ,o.quantity
from customers c
inner join orders o
on c.customer_id=o.customer_id
where quantity>1;

-- 8) Retrieve all orders where the total amount exceeds $20:
select * from orders
where total_amount>20;

-- 9) List all genres available in the Books table:
select distinct(genre) from books;

-- 10) Find the book with the lowest stock:
select * from books
order by stock asc
limit 1;

-- 11) Calculate the total revenue generated from all orders:
select sum(total_amount) as total_revenue
from orders;

-- Advance Questions : 
SELECT * FROM Books;
SELECT * FROM Customers;
SELECT * FROM Orders;

-- 1) Retrieve the total number of books sold for each genre:
select b.genre, sum(o.quantity) 
from books b
inner join
orders o
on b.book_id=o.book_id
group by b.genre
order by genre;

-- 2) Find the average price of books in the "Fantasy" genre:
select genre, avg(price) as average_price from books
where genre='Fantasy'
group by genre;

-- 3) List customers who have placed at least 2 orders:
with order_range as(
select c.customer_id, c.name, count(o.order_id) as order_count
from customers c
inner join
orders o
on c.customer_id=o.customer_id
group by c.customer_id
order by customer_id)
select * from order_range
where order_count>=2;


-- 4) Find the most frequently ordered book:
SELECT * FROM Books;
SELECT * FROM Customers;
SELECT * FROM Orders;

select book_id, count(order_id) as total_count
from orders
group by book_id
order by total_count desc
limit 1;


-- 5) Show the top 3 most expensive books of 'Fantasy' Genre :
with most_expensive as(
            select genre, title, price, 
			               rank() over(partition by genre order by price desc) as rank
						   from books
)
select * from most_expensive
where genre='Fantasy' and rank<=3;


-- 6) Retrieve the total quantity of books sold by each author:
select b.author, sum(quantity)
from books b
inner join
orders o
on b.book_id=o.book_id
group by author
order by author;



-- 7) List the cities where customers who spent over $30 are located:
select distinct c.city, o.total_amount
from customers c
inner join
orders o
on c.customer_id=o.customer_id
where total_amount>30;



-- 8) Find the customer who spent the most on orders:
select c.customer_id, c.name, sum(o.total_amount) as total_spent
from orders o
join customers c
on o.customer_id=c.customer_id
group by c.customer_id, c.name
order by total_spent desc
limit 1;






























