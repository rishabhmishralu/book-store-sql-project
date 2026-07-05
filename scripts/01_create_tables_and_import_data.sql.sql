-- Active: 1781270059758@@127.0.0.1@5432@book_store
drop table if EXISTS books;
create Table if not exists books(
    book_id SERIAL PRIMARY KEY,
    title VARCHAR(50) NOT NULL,
    author VARCHAR(50) NOT NULL,
    genre VARCHAR(50),
    published_year INT,
    price NUMERIC(10,2) CHECK(price > 0),
    stock INT CHECK(stock >= 0)
)


ALTER TABLE books
ALTER COLUMN title TYPE TEXT;


COPY books(
    book_id,
    title,
    author,
    genre,
    published_year,
    price,
    stock
)
FROM'C:\Users\Rishabh Mishra\Desktop\data_analyst\data analyst 2\sql project\book_store_project\dataset\Books.csv'
DELIMITER ','
CSV HEADER;






create table if not exists customers(
    Customer_ID SERIAL PRIMARY KEY,
    	Name	 varchar(100),
        Email varchar(100),
        	Phone	 int,
            City VARCHAR,
            	Country VARCHAR

);

COPY customers(Customer_ID,	Name,	Email,	Phone,	City,	Country)
FROM'C:\Users\Rishabh Mishra\Desktop\data_analyst\data analyst 2\sql project\book_store_project\dataset\customers.csv'
DELIMITER ','
CSV HEADER;

SELECT * from customers







CREATE TABLE IF NOT EXISTS orders (
    order_id SERIAL PRIMARY KEY,
    customer_id INT,
    book_id INT,
    order_date DATE,
    quantity INT,
    total_amount NUMERIC(10,2),

    FOREIGN KEY (customer_id)
        REFERENCES customers(customer_id),

    FOREIGN KEY (book_id)
        REFERENCES books(book_id)
);


copy orders(Order_ID,Customer_ID,Book_ID,Order_Date,Quantity,Total_Amount)
from 'C:\Users\Rishabh Mishra\Desktop\data_analyst\data analyst 2\sql project\book_store_project\dataset\Orders.csv'
delimiter ','
csv header;

SELECT * from orders