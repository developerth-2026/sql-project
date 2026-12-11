CREATE DATABASE library
GO
use library;
GO
CREATE table customer
(
    customerid INT IDENTITY(100,1) PRIMARY KEY,
    fname NVARCHAR(30),
    lname NVARCHAR(30),
    tel VARCHAR(20),
    addrese NVARCHAR(50)
)
CREATE TABLE book
(
    bookid INT IDENTITY(1000,2) PRIMARY KEY,
    name NVARCHAR(50),
    publisher NVARCHAR(50),
    price decimal(6,2)
)
CREATE TABLE ORDERS
(
    ORDERid INT IDENTITY(180,1) PRIMARY KEY,
    customerid INT,
    bookid INT,
    CONSTRAINT FK_orders_book FOREIGN KEY(bookid)
    REFERENCES book(bookid),
    CONSTRAINT FK_orders_customer FOREIGN KEY (customerid)
    REFERENCES customer(customerid)
)
ALTER TABLE orders
ADD CONSTRAINT FK_orders_book FOREIGN KEY (bookid)
REFERENCES book(bookid)
ALTER TABLE ORDERS
ADD CONSTRAINT FK_orders_customer FOREIGN KEY (customerid)
REFERENCES customer(customerid)
SELECT*FROM ORDERS
INSERT into customer
VALUES('ali','tohidloo','9905293879','valiaser')
SELECT*FROM customer
INSERT into book
VALUES('kk','rr',9999)
SELECT*from book
insert into ORDERS
VALUES(100,1002)
ALTER TABLE customer
add identifycode NVARCHAR(11)
CONSTRAINT CK_IDENTIFYCODE_FORMAT CHECK (len(identifycode)=11 and identifycode not LIKE '%[^0-9]%')
ALTER TABLE customer
add author NVARCHAR(30)
alter table customer
ALTER COLUMN fname NVARCHAR(60)
EXEC sp_rename 'customer.fname','firstname','column'
EXEC sp_rename 'customer','customers'
ALTER TABLE customers
ADD constraint UQ_tel
UNIQUE(tel)
ALTER TABLE ORDERS
add CONSTRAINT df_orderdate
DEFAULT GETDATE FOR orderdate
select c.firstname , c.lname, b.publisher
from customers as c, book as b
WHERE c.firstname is not null AND c.tel is NOT NULL
select*
from customers 
where firstname not LIKE '%d%'
