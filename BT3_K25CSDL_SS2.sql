-- Phan tich (I/O)
-- 1. Bảng CUSTOMERS (Bảng Cha)
-- CustomerID: INT primary key (Khóa chính).
-- FullName: VARCHAR(100) NOT NULL.
-- 2. Bảng ORDERS (Bảng Con)
-- OrderID: INT primary key (Khóa chính).
-- OrderDate: DATETIME DEFAULT CURRENT_TIMESTAMP (Ngày đặt hàng, tự động lấy giờ hiện tại).
-- TotalAmount: DECIMAL(15, 2) (Tổng tiền, dùng DECIMAL để tránh sai lệch tiền bạc).
-- CustomerID: INT FOREIGN KEY (Khóa ngoại, phải cùng kiểu dữ liệu với cột CustomerID bên bảng khách hàng).  

-- Tao database 
create database customers_management;
use customers_management;

-- Tao bang cha
create table customers(
	customerId int primary key,
    fullName varchar(100) not null
);

-- Tao bang con
create table orders(
	orderId int primary key,
    orderDate datetime default current_timestamp,-- Neu de trong lay h hien tai
    totalAmount decimal(15,2) not null default 0,
    customerId int ,
    foreign key (customerId) REFERENCES customers(customerId)
); 

select * from customers;
select *from orders;