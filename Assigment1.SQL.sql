create database SQL_Ass;
use SQL_Ass;
use SQL_6pm;

create table Customers4(
customer_id int primary key,
customer_name varchar(50),
mobile_no varchar (20),
customer_city varchar(50),
Account_type varchar(50),
Account_no int);

insert into Customers4 values(1, 'Rahul Sharma', '9876543210', 'Pune', 'Savings', 1001),
(2, 'Sneha Patil', '9988776655', 'Mumbai', 'Current', 1002),
(3, 'Aman Verma', '9123456780', 'Nagpur', 'Savings', 1003),
(4, 'Priya Singh', '9012345678', 'Delhi', 'Current', 1004),
(5, 'Karan Mehta', '9871203456', 'Hyderabad', 'Savings', 1005),
(6, 'Neha Joshi', '9988001122', 'Pune', 'Current', 1006),
(7, 'Rohit Kumar', '9765432109', 'Bangalore', 'Savings', 1007),
(8, 'Pooja Sharma', '9876540001', 'Chennai', 'Savings', 1008),
(9, 'Vivek Shah', '9001122334', 'Ahmedabad', 'Current', 1009),
(10, 'Anjali Verma', '9988771100', 'Jaipur', 'Savings', 1010);

create table Accounts1(
Account_id int primary key,
customer_id int,
blance decimal (10,2),
open_date date,
foreign key (customer_id)
references Customers4(customer_id)
);

insert into Accounts1 values 
(1001, 1, 55000, '2025-01-10'),
(1002, 2, 120000, '2024-11-20'),
(1003, 3, 35000, '2025-03-15'),
(1004, 4, 98000, '2025-02-01'),
(1005, 5, 75000, '2025-01-25'),
(1006, 6, 150000, '2024-12-18'),
(1007, 7, 42000, '2025-04-10'),
(1008, 8, 88000, '2025-05-05'),
(1009, 9, 200000, '2024-09-30'),
(1010, 10, 67000, '2025-03-22');

select * from  Customers4;
select * from Accounts1;

-- 1.Display customer names, account numbers, and account balances using INNER JOIN.

select c.customer_name,c.Account_no,a.blance
from Customers4 c inner join Accountss a on c.customer_id=a.customer_id;

-- 2.Find the top 3 customers with the highest account balances.

select top(3) * from Accountss
order by blance desc;

-- 3.Show all customers who have taken loans along with loan amount and loan type.

create table loans (
loan_id int  primary key,
customer_id int,
loan_amount decimal(10,2),
loan_type varchar(50)
);

insert into loans values 
(1, 1, 500000, 'Home Loan'),
(2, 2, 200000, 'Car Loan'),
(3, 4, 100000, 'Education Loan'),
(4, 5, 300000, 'Business Loan'),
(5, 6, 150000, 'Personal Loan'),
(6, 8, 250000, 'Home Loan'),
(7, 9, 400000, 'Business Loan'),
(8, 10, 180000, 'Car Loan');

select * from loans;
select customer_id,loan_amount,loan_type from loans;

-- 4.Find the total deposited amount and total withdrawn amount separately.
create table Transactionss (
transaction_id int primary key,
account_id int,
transaction_type varchar(50),
amount decimal(10,2),
transaction_date date
);

insert into Transactionss values
(1, 1001, 'Deposit', 10000, '2026-06-01'),
(2, 1001, 'Withdraw', 5000, '2026-06-02'),
(3, 1002, 'Deposit', 25000, '2026-06-02'),
(4, 1003, 'Withdraw', 3000, '2026-06-03'),
(5, 1004, 'Deposit', 15000, '2026-06-04'),
(6, 1005, 'Deposit', 12000, '2026-06-05'),
(7, 1006, 'Withdraw', 7000, '2026-06-05'),
(8, 1007, 'Deposit', 9000, '2026-06-06'),
(9, 1008, 'Withdraw', 4500, '2026-06-06'),
(10, 1009, 'Deposit', 30000, '2026-06-07'),
(11, 1010, 'Withdraw', 2000, '2026-06-07'),
(12, 1002, 'Withdraw', 10000, '2026-06-08'),
(13, 1003, 'Deposit', 5000, '2026-06-08'),
(14, 1005, 'Withdraw', 3500, '2026-06-09'),
(15, 1007, 'Deposit', 15000, '2026-06-09');

select * from Transactionss;
select transaction_type,sum(amount)as total_amount 
from Transactionss group by transaction_type;

--5.Display customer-wise total transaction amount using GROUP BY.
select account_id,sum(amount)as total_transaction_amount
from Transactionss group by account_id;

--7.Show the highest transaction amount performed by each customer.
select account_id, max(amount) as total_transaction_amount
from Transactionss group by account_id;

--8.Display all customers who have not taken any loans using LEFT JOIN.
select c.customer_name,loan_type from Customers4 c left join loans l 
on c.customer_id= l.customer_id;

--9.Find the total number of transactions performed by each customer.
select account_id ,count(*) as total_transaction 
from Transactionss group by account_id;

--10.Rank customers based on their account balances using RANK() window function.
select Account_id,customer_id,blance,
Rank() over(order by blance desc) as Rank_no from Accounts1;

--11.Display dense ranking of customers according to balance using DENSE_RANK().
select Account_id,customer_id,blance,
dense_rank() over(order by blance desc) as Rank_no from Accounts1;

--12.Show previous transaction amount using LAG() function.
select transaction_id,account_id,transaction_type,amount,transaction_date,
lag(amount) over (order by transaction_date,transaction_id) 
as previous_amount from Transactionss;

--13. Show next transaction amount using LEAD() function.
select transaction_id,account_id,transaction_type,amount,transaction_date,
lead(amount) over (order by transaction_date,transaction_id) 
as previous_amount from Transactionss;

--14.Calculate running total of transaction amounts using SUM() OVER().
select transaction_id,account_id,sum(amount)over(order by transaction_id,account_id) 
as total_amount from Transactionss;

--15.Find the second highest account balance using subquery or window function.
select max(blance) as SecondHighestBalance from Accounts1
where blance < (select max(blance)from Accounts1);

--16.Find customers who performed more than 2 transactions.
select account_id,count(*) as transaction_count from Transactionss
group by account_id having count(*)>2;

--17.Display customer-wise minimum and maximum transaction amounts.
select account_id,min(amount) as minimum_amount,
max(amount) as maxsimum_amount from Transactionss group by account_id;