create database online_bookstore;
use online_bookstore;

select * from books;
select * from customers;
select * from orders;

# retrieve all books in "Fiction" Genre
select * from books where Genre='Fiction';

#Find books published after the year 1950
select * from books where Published_year>1950;

#Find all customers from canada
select * from customers where Country='Canada';

#Show orders placed in November 2023
select * from Orders where order_date between '2023-11-1' and '2023-11-30';

#retreive total stock of books available
select sum(stock) as Total_Stock from books;

#find details of most expensive book
select * from books order by price desc limit 1;

#Find customers whose order quantity is more than 1
select * from orders where quantity>1;

#list all genres available in books table
select distinct genre from books;

#find book with lowest stock
select * from books order by stock limit 1;

#calculate total revenue generated from orders
select sum(total_amount) as Total_Revenue from orders;

#retreive total number of  books sold for each genre
select b.Genre, sum(o.Quantity) as Total_books_sold
from books as b
inner join orders as o
on b.book_id=o.book_id
group by b.Genre;

#Find average price of books in the "Fantasy" genre
select avg(price) as Avg_Price from books where genre='Fantasy';

#list customers who have placed at least 2 orders
select c.name,o.customer_id, count(o.order_id) As Order_count
from customers c
inner join orders o
ON c.customer_id=o.customer_id
group by o.customer_id, c.name
having count(o.order_id)>=2;

#Find the most frequently order book
select b.title as Book_name, o.book_id, count(o.order_id) as Order_count
from books b
inner join orders o
On b.book_id=o.book_id
group by o.book_id, b.title
order by Order_count DESC limit 1;

#show the top 3 most expensive books of 'Fantasy' genre
select * from books where genre="Fantasy" order by price desc limit 3;

#Retrieve the total quantity of books sold by each author
select b.author as Author_name, sum(o.quantity) as Total_books_sold
from books as b
inner join orders as o
ON b.book_id=o.book_id
group by b.author;

#list cities of those customers who spent over 300 rupees
select c.city as City_name, o.total_amount as Total_amount
from customers as c
inner join orders as o
ON c.customer_id=o.customer_id
where o.total_amount>300;

#Find customer who spent most on orders
select c.customer_id,c.name, sum(o.total_amount) as Total_spent
from customers as c
inner join orders as o
ON c.customer_id=o.customer_id
group by c.customer_id, c.name
order by Total_spent DESC limit 1;

#calculate stock remaining after all orders
select b.book_id, b.title, b.stock, coalesce(sum(o.quantity),0) as Order_quantity, b.stock-coalesce(sum(o.quantity),0) as Remaining_qty
from books as b
left join orders as o
ON b.book_id=o.book_id
group by b.book_id, b.title, b.stock; 




