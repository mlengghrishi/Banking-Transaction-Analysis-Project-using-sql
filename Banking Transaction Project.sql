-- BANKING TRANSCATION ANALYSIS PROJECT 

Create database Banking;
use Banking;
Create Table Customers (customer_id INT Primary Key,
name Varchar (100), address Varchar(200), account_open_date Date);
Insert into customers values (1, 'Alice Johnson', '123 Maple St, NY', '2020-01-15'),
(2, 'Bob Smith', '456 Oak St, CA', '2019-03-22'),
(3, 'Charlie Davis', '789 Pine St, TX', '2021-06-10'),
(4, 'Diana West', '101 Birch St, FL', '2018-09-01'),
(5, 'Ethan Brown', '2022 Elm St, WA', '2022-02-28'),
(6, 'Fiona Clark', '12 River Rd, IL', '2021-11-19'),
(7, 'George Lee', '19 Main St, GA', '2020-07-30'),
(8, 'Hannah Adams', '33 Forest Dr, OR', '2019-10-25'),
(9, 'Isaac Newton', '42 Apple St, MA', '2020-06-01'),
(10, 'Julia Roberts', '66 Lake Rd, AZ', '2021-04-12'),
(11, 'Kevin Hart', '21 Sunset Blvd, NV', '2023-03-01'),
(12, 'Laura King', '9 Ocean Ave, NJ', '2022-12-10'),
(13, 'Mike Tyson', '101 Punch Ln, NV', '2024-01-15'),
(14, 'Nancy Green', '777 Pine Dr, CO', '2020-05-05'),
(15, 'Oscar Wilde', '404 Poem St, IL', '2019-01-01'),
(16, 'Paul Allen', '10 Tech Blvd, WA', '2019-09-09'),
(17, 'Quinn Black', '99 Stone Rd, PA', '2022-06-30'),
(18, 'Rachel Blue', '3 Sea View, FL', '2023-08-20'),
(19, 'Steve Jobs', '1 Infinite Loop, CA', '2021-01-01'),
(20, 'Tina Fey', '25 Comedy St, NY', '2020-12-15');

Create Table Accounts (Account_id int primary key, Customer_ID int, Account_Type varchar(20), 
Balance decimal (10,2) , Open_Date date,  foreign key (customer_id) references customers (customer_id)); 
Insert into Accounts Values (101, 1, 'checking', 2500.00, '2020-01-15'),
(102, 1, 'savings', 12000.00, '2020-03-01'),(103, 2, 'checking', 500.00, '2019-03-22'),
(104, 2, 'savings', 15500.00, '2019-05-20'),(105, 3, 'checking', 8000.00, '2021-06-10'),
(106, 3, 'investment', -500.00, '2021-08-10'),(107, 4, 'checking', 3000.00, '2018-09-01'),
(108, 5, 'savings', 5100.00, '2022-03-05'),(109, 5, 'checking', 9500.00, '2022-03-05'),
(110, 5, 'checking', 7500.00, '2023-11-01'),(111, 6, 'checking', 2100.00, '2021-11-19'),
(112, 7, 'savings', 3500.00, '2020-07-30'),(113, 8, 'checking', 1500.00, '2019-10-25'),
(114, 9, 'savings', 8900.00, '2020-06-01'),(115, 10, 'checking', 2000.00, '2021-04-12'),
(116, 11, 'checking', 7000.00, '2023-03-01'),(117, 12, 'savings', 3000.00, '2022-12-10'),
(118, 13, 'checking', 8500.00, '2024-01-15'),(119, 14, 'savings', 9200.00, '2020-05-05'),
(120, 15, 'checking', 10000.00, '2019-01-01'),(121, 16, 'checking', 15000.00, '2019-09-09'),
(122, 17, 'checking', 6000.00, '2022-06-30'),(123, 18, 'savings', 4000.00, '2023-08-20'),
(124, 19, 'checking', 13000.00, '2021-01-01'),(125, 20, 'savings', 7500.00, '2020-12-15'),
(126, 6, 'savings', 5000.00, '2021-12-01'),(127, 7, 'checking', -200.00, '2020-08-10'),
(128, 11, 'savings', 1000.00, '2023-03-05'),(129, 13, 'investment', 50000.00, '2024-02-01'),
(130, 19, 'investment', 20000.00, '2021-05-01'),(131, 20, 'checking', 100.00, '2021-01-01');
Insert into Accounts Values (132, 5, 'checking', 3500.00, '2020-12-10'),(133, 3, 'investment', 5500.00, '2020-10-10'),
(134, 5, 'savings', 3000.00, '2020-01-10'),(135, 5, 'investment', 6500.00, '2020-12-20'),(136, 3, 'checking', 3500.00, '2020-12-01');
select * from accounts;
set sql_safe_updates=0;
update accounts set open_date='2025-08-12'  where account_id=136;
update accounts set balance=5500  where account_id=136;
update accounts set open_date='2025-07-20' where account_id=135;
set sql_safe_updates=1;


Create Table Transcations (Transcation_ID INT Primary Key , Account_ID Int, Transcation_date Datetime, Amount decimal(15,2),
Transcation_Type varchar(20),Recipient_Account int, foreign key (Account_ID)references Accounts (Account_ID));
Insert into Transcations Values (1001, 101, '2025-08-01 10:15:00', 10000.00, 'deposit', NULL),
(1002, 101, '2025-08-05 14:23:00', 9999.00, 'withdrawal', NULL),
(1003, 102, '2025-08-05 14:25:00', 9800.00, 'withdrawal', NULL),
(1004, 103, '2025-08-10 09:00:00', 300.00, 'deposit', NULL),
(1005, 103, '2025-08-10 09:01:30', 320.00, 'deposit', NULL),
(1006, 103, '2025-08-10 09:03:45', 310.00, 'deposit', NULL),
(1007, 104, '2025-08-12 16:00:00', 5000.00, 'transfer', 109),
(1008, 105, '2025-08-15 02:30:00', 1000.00, 'withdrawal', NULL),
(1009, 106, '2025-08-15 12:00:00', 20000.00, 'deposit', NULL),
(1010, 106, '2025-08-15 13:00:00', 19000.00, 'withdrawal', NULL),
(1011, 107, '2023-06-01 10:00:00', 100.00, 'withdrawal', NULL),
(1012, 108, '2025-08-20 11:00:00', 5100.00, 'deposit', NULL),
(1013, 109, '2025-08-21 10:10:00', 5000.00, 'transfer', 104),
(1014, 110, '2025-08-27 11:00:00', 9999.00, 'transfer', 104),
(1015, 110, '2025-08-27 11:01:00', 9999.00, 'transfer', 104),
(1016, 110, '2025-08-27 11:02:00', 9999.00, 'transfer', 104),
(1017, 109, '2025-08-10 01:45:00', 700.00, 'withdrawal', NULL),
(1018, 110, '2025-08-26 23:30:00', 5000.00, 'withdrawal', NULL),
(1019, 115, '2025-08-25 08:00:00', 10000.00, 'deposit', NULL),
(1020, 115, '2025-08-25 10:00:00', 9999.00, 'withdrawal', NULL),
(1021, 124, '2025-08-20 17:00:00', 13000.00, 'deposit', NULL),
(1022, 120, '2025-08-20 11:20:00', 5000.00, 'withdrawal', NULL),
(1023, 129, '2025-08-18 14:00:00', 4999.00, 'withdrawal', NULL),
(1024, 129, '2025-08-18 14:01:00', 4999.00, 'withdrawal', NULL),
(1025, 129, '2025-08-18 14:02:00', 4999.00, 'withdrawal', NULL),
(1026, 130, '2025-08-01 13:00:00', 20000.00, 'deposit', NULL),
(1027, 131, '2025-08-15 04:00:00', 100.00, 'withdrawal', NULL),
(1028, 127, '2025-08-15 03:30:00', 200.00, 'withdrawal', NULL),
(1029, 128, '2025-08-10 08:00:00', 1000.00, 'deposit', NULL),
(1030, 122, '2025-08-12 16:00:00', 3000.00, 'withdrawal', NULL),
(1031, 122, '2025-08-12 16:01:00', 3000.00, 'withdrawal', NULL),
(1032, 122, '2025-08-12 16:02:00', 3000.00, 'withdrawal', NULL),
(1033, 121, '2025-08-22 12:00:00', 15000.00, 'deposit', NULL);
Insert into Transactions Values (1034, 132, '2025-08-05 10:15:00', 10000.00, 'deposit', NULL),
(1035, 135, '2025-08-15 10:15:00', 5000.00, 'deposit', NULL),
(1036, 136, '2025-08-02 10:15:00', 6500.00, 'deposit', NULL);

rename table Transcations to Transactions ;
set sql_safe_updates=0;
alter table Transactions rename column Transcation_date to Transaction_date;
alter table Transactions rename column Transcation_type to Transaction_type;
alter table Transactions rename column Transcation_id to Transaction_id;
set sql_safe_updates=1;
select * from transactions;

-- List all transactions above $10,000 in the last month, ordered by amount descending. 
select * from transactions where amount>10000 and transaction_date >='2025-07-30' order by amount desc;

--  Find customers with more than 5 accounts at the bank
select  c.customer_id, c.name,
 count(a.account_id) as Account_count  from customers c inner join accounts a
on c.customer_id=a.customer_id group by c.customer_id,c.name having count(a.account_id)>5;

--  Calculate the average daily balance for each account in the current month
SELECT a.account_id, a.customer_id, a.balance AS current_balance,
    ROUND(a.balance / DAY(LAST_DAY(CURDATE())), 2) AS approx_avg_daily_balance
FROM Accounts a;

-- List dormant accounts (no transactions in the last 12 months)
SELECT  a.account_id, a.customer_id, a.account_type, a.balance, a.open_date
FROM Accounts a WHERE a.account_id NOT IN (SELECT DISTINCT t.account_id  FROM Transactions t
WHERE t.transaction_date >= DATE_SUB(CURDATE(), INTERVAL 12 MONTH)) order by a.account_id;

-- Find accounts with negative balances
select * from accounts where balance<0;


-- List the top 10 customers by total account balance
select c.customer_id ,c.name, sum(a.balance) as total_balance  from customers c inner join accounts a 
on c.customer_id =a.customer_id group by  c.customer_id ,c.name order by total_balance desc  limit 10;

--  Find accounts opened in the last 30 days with initial deposits over $5,000
SELECT a.account_id, a.account_type ,t.transaction_id,t.transaction_date from accounts a inner join transactions t 
on a.account_id=t.account_id where t.transaction_type = 'deposit' and t.amount>5000 and a.open_date>=curdate()-interval 30 day;

-- Find customers who have both checking and savings accounts
SELECT a.customer_id , c.name FROM accounts a left join customers c on a.customer_id=c.customer_id 
 WHERE account_type IN ('checking', 'savings')GROUP BY customer_id HAVING COUNT(DISTINCT account_type) = 2;

--  Identify transactions that are exactly $9,999 (just below reporting threshold)
select transaction_id, account_id, amount , transaction_type from transactions where amount=9999;
select * from transactions where amount=9999;

--  Find accounts with multiple rapid-fire transactions (3+ in 5 minutes)
select distinct a.account_id, a.account_type
from accounts a join transactions t1 on a.account_id = t1.account_id
JOIN transactions t2  ON t1.account_id = t2.account_id 
AND t2.transaction_date BETWEEN t1.transaction_date AND DATE_ADD(t1.transaction_date, INTERVAL 5 MINUTE)
GROUP BY t1.account_id, t1.transaction_date HAVING COUNT(t2.transaction_id) >= 3;


--  Find accounts with unusual ATM withdrawal patterns (late night withdrawals)
select transcation_id,account_id,transaction_date, time(transaction_date) as time_only from transactions 
where transaction_type='withdrawal' and time(transaction_date) between '00:00:00' and'05:00:00';


--  Find accounts making transactions to the same recipient frequently
select account_Id, recipient_account, count(*) as transaction_count,
min(transaction_date) as first_transaction, max(transaction_date) as last_transaction from transactions
where transaction_type='transfer' and recipient_account is not null group by account_Id, recipient_account
having transaction_count>=2 order by transaction_count desc;


-- Detect accounts with round-number transactions (e.g., 5,000,5,000,10,000)
select account_id, count(*) as round_transaction_count,
min(transaction_date) as first_round_transaction, max(transaction_date) as last_round_transaction from transactions
where amount % 1000=0 group by account_id order by round_transaction_count desc;