create database BankingDB;
use BankingDB;
create table Customers(
CustomerID int primary key,
Firstname varchar(50),
Lastname varchar(50),
email varchar(100),
phone varchar(15),
AccountCreationDate date);
select database();
use BankingDB;
show tables;
create table Accounts(
AccountID INT,
Accounttype Varchar(20),
Balance Decimal(10,2)
);


-- transaction table 
CREATE TABLE Transactions (
    TransactionID INT,
    TransactionDate DATE,
    Amount DECIMAL(10,2),
    TransactionType VARCHAR(20)
);

-- Branches table 
CREATE TABLE Branches (
    BranchID INT,
    BranchName VARCHAR(100),
    BranchAddress VARCHAR(200),
    BranchPhone VARCHAR(15)
);
-- Account Branches table 
CREATE TABLE AccountBranches ( 
		AssignmentDate DATE
);

-- Loan tables 
CREATE TABLE Loans (
    LoanID INT,
    LoanAmount DECIMAL(10,2),
    InterestRate DECIMAL(5,2),
    StartDate DATE,
    EndDate DATE
);
desc loans;
desc customers;
alter table customers Add DateOfBirth Date;
select database ();
use BankingDB;
create table dummy(sno int primary key, name varchar(20));
desc dummy;
alter table dummy add column age int;
select * from dummy;
alter table dummy drop column age;
desc dummy;
alter table dummy add age int first;
select * from dummy;
alter table dummy add column age1 int after sno;
select * from dummy;
select * from customers;
desc customers;
alter table customers modify phone varchar(20);
desc customers;
alter table customers modify email varchar(50);
desc customers;
select * from dummy;
drop table dummy;
insert into dummy values(1,'Pavi'), (2,'Ash');
delete from dummy;

-- 1st Task - accounts -> connect with customers (changing the accounts table so giving first then connecting customers [so in ref])
-- add a foreign key on customerid that references customers(customerid)

ALTER TABLE Accounts ADD CustomerID INT;

ALTER TABLE Accounts
ADD CONSTRAINT FK_Accounts_Customers
FOREIGN KEY (CustomerID)
REFERENCES Customers(CustomerID);

desc customers;
desc accounts;

-- task 2 Accounts --> connect with branches 
-- Add a foreign key on BranchID that references Branches(BranchID)

alter table accounts add BranchID INT;

Alter table Branches 
add constraint PK_Branches
primary key (BranchID);

alter table Accounts 
add constraint FK_Accounts_Branches
foreign key (BranchID)
references Branches(BranchID);

desc accounts;

-- task 3 transactions connect with accounts 
-- Add a foreign key on AccountID that references Accounts(AccountID)

ALTER TABLE Accounts ADD PRIMARY KEY (AccountID);
  ALTER TABLE Transactions ADD COLUMN AccountID INT;

ALTER TABLE Transactions
ADD CONSTRAINT FK_Transactions_Accounts
FOREIGN KEY (AccountID) 
REFERENCES Accounts(AccountID);

select * from transactions;
desc transactions;

select * from customers;
desc customers;
select * from loans;
desc loans;

-- task 4 , loans --> customers 
-- Add a foreign key on CustomerID that references Customers(CustomerID)

alter table loans add column CustomerID Int;

alter table loans 
add constraint FK_loans_customerid
foreign key (customerid)
references customers(customerid);

drop table dummy;

INSERT INTO Customers
(CustomerID, FirstName, LastName, Email, Phone, DateOfBirth)
VALUES
(101,'Rahul','Sharma','rahul@gmail.com','9876543210','1998-04-15');

INSERT INTO Accounts
(AccountID, CustomerID, AccountType, Balance)
VALUES
(201,101,'Savings',25000);

SET SQL_SAFE_UPDATES = 0;

UPDATE Customers
SET Phone = '9999999999'
WHERE CustomerID = 101;


SELECT * FROM Customers
WHERE CustomerID = 101;

UPDATE Customers
SET Email='rahul.sharma@gmail.com'
WHERE CustomerID=101;

SELECT * FROM Customers
WHERE CustomerID = 101;

DELETE FROM Transactions
WHERE TransactionID = 302;


SELECT * FROM Transactions;

DELETE FROM Accounts
WHERE AccountID = 202;

SELECT * FROM Accounts;

use BankingDB;





SELECT * FROM ACCOUNTS;

UPDATE Customers
SET Phone='9999999999'
WHERE CustomerID=101;

select * from customers;

UPDATE Customers
SET Email='rahul.sharma@gmail.com'
WHERE CustomerID=101;

-- Insert 4 Records into Customers Table
INSERT INTO Customers
(CustomerID, FirstName, LastName, Email, Phone, DateOfBirth)
VALUES
(102, 'Priya', 'Patil', 'priya@gmail.com', '9988776655', '2000-09-20'),
(103, 'Amit', 'Patel', 'amit.patel@gmail.com', '9876500001', '1995-06-18'),
(104, 'Sneha', 'Joshi', 'sneha.joshi@gmail.com', '9876500002', '1997-09-12'),
(105, 'Rohan', 'Kulkarni', 'rohan.k@gmail.com', '9876500003', '1993-11-25');

-- Insert 4 Records into Accounts Table
INSERT INTO Accounts
(AccountID, CustomerID, AccountType, Balance)
VALUES
(202, 102, 'Current', 40000),
(203, 103, 'Savings', 35000),
(204, 104, 'Current', 60000),
(205, 105, 'Savings', 45000);

-- Insert 5 Records into Transactions Table
INSERT INTO Transactions
(TransactionID, AccountID, TransactionDate, Amount, TransactionType)
VALUES
(301, 201, '2025-05-10', 5000, 'Deposit'),
(302, 202, '2025-05-11', 2500, 'Withdraw'),
(303, 203, '2025-05-12', 10000, 'Deposit'),
(304, 204, '2025-05-13', 3000, 'Withdraw'),
(305, 205, '2025-05-14', 7000, 'Deposit');

-- Insert 5 Records into Branches Table
INSERT INTO Branches
(BranchID, BranchName, BranchAddress, BranchPhone)
VALUES
(1, 'Mumbai Branch', 'Andheri, Mumbai', '0221111111'),
(2, 'Pune Branch', 'Shivaji Nagar, Pune', '0202222222'),
(3, 'Nashik Branch', 'College Road, Nashik', '0253222222'),
(4, 'Nagpur Branch', 'Sitabuldi, Nagpur', '0712333333'),
(5, 'Navi Mumbai Branch', 'Vashi, Navi Mumbai', '0224444444');



-- Insert 5 Records into Loans Table
INSERT INTO Loans
(LoanID, LoanAmount, InterestRate, StartDate, EndDate, CustomerID)
VALUES
(301, 500000, 8.50, '2025-01-15', '2030-01-15', 101),
(302, 300000, 9.25, '2025-02-10', '2028-02-10', 102),
(303, 750000, 8.75, '2025-03-20', '2032-03-20', 103),
(304, 250000, 10.00, '2025-04-05', '2029-04-05', 104),
(305, 1000000, 7.95, '2025-05-12', '2035-05-12', 105);

-- View Complete Customer Information

SELECT * FROM Customers; 


-- drop 
-- alter table customers drop column AccountCreationDate
alter table customers drop column AccountCreationDate;


-- adding next to phone in table (remember to add data type after the column name created)

alter table customers add column AccountCreationDate date after phone;


-- View Only Required Customer Details

SELECT FirstName, LastName, Email, Phone
FROM Customers;

-- Retrieve Customers with Savings Accounts

select * from accounts;

SELECT * FROM Accounts WHERE AccountType = 'Savings';

-- Retrieve Accounts with Balance Greater Than 25000

SELECT * FROM Accounts WHERE Balance > 25000;

use BankingDB;
select database();

-- Retrieve Transactions Between Specific Amounts

SELECT * FROM Transactions WHERE Amount BETWEEN 5000 AND 20000;

-- Retrieve Records for Selected Customers (using IN operations)

-- In & OR are same 
SELECT * FROM Customers WHERE CustomerID IN (101,102,103);
SELECT * FROM Customers WHERE CustomerID not IN (101,102,103);
select * from customers where customerID =101 or customerID=102 or customerID=103;

-- Between & AND are same 
select * from customers where customerID between 101 and 104;
select * from customers where customerID>101 and customerID<104;

-- pattern matching

SELECT * FROM Customers WHERE FirstName LIKE 'R%';

-- order by ascending and decending 

SELECT * FROM Customers ORDER BY FirstName ASC;

SELECT * FROM Accounts ORDER BY Balance DESC;


select accounttype from accounts;

-- distinct shows how many types present inside the columns by removing the duplicates 
select distinct accounttype from accounts;
-- SELECT DISTINCT COLUMN_NAME FROM TABLE_NAME;

SELECT COUNT(ACCOUNTTYPE) FROM ACCOUNTS; -- TO COUNT THE NUMBER OF ACCOUNT TYPE IN THE ACCOUNTS 

SELECT  COUNT(DISTINCT ACCOUNTTYPE) FROM ACCOUNTS; -- TO AVOID THE DUPLICATES IN THE COUNT 

SELECT ACCOUNTTYPE FROM ACCOUNTS;

-- LIMIT CLAUSE IS USED TO RESTRICT THE NUMBER OF RECORDS alter
-- SELECT * FROM TABLE_NAME LIMIT CONDITION;

-- OFFSET IS USED TO SKIP SPECIFIC NUMBER OF ROWS BEFORE STARTING TO RETURN ROWS 
-- SELECT COLUMN_NAME FROM TABLE_NAME LIMIT NUMBER OFFSET SKIP_NUMBER; 


-- OFFSET IS USED TO SKIP ROWS ; LIMIT IS USED TO SHOW ROWS 

SELECT * FROM Accounts ORDER BY Balance DESC LIMIT 3;

SELECT *
FROM Customers
WHERE Phone IS NULL;

SELECT *
FROM Customers
WHERE Email IS NOT NULL;

USE BANKINGDB;

-- CASE STATEMENTS 

SELECT 
    ACCOUNTID,
    BALANCE,
    CASE
        WHEN BALANCE >= 50000 THEN 'PREMIUM ACCOUNT'
        WHEN BALANCE >= 25000 THEN 'STANDARD ACCOUNT'
        ELSE 'BASIC ACCOUNT'
    END AS ACCOUNTCATEGORY
FROM
    ACCOUNTS; 
    
    --  FUNCTIONS (USED FOR DATA ANALAYSIS) 
    
SELECT * FROM ACCOUNTS;

-- AGGREGATE FUNCTIONS: SUM(), AVG(), MAX(), MIN(), COUNT() 

SELECT SUM(BALANCE) FROM ACCOUNTS;
SELECT AVG(BALANCE) FROM ACCOUNTS;
SELECT MIN(BALANCE) FROM ACCOUNTS;
SELECT MAX(BALANCE) FROM ACCOUNTS;
SELECT SUM(BALANCE) AS "TOTAL BALANCE" FROM ACCOUNTS; -- ALICE QUERY "AS" SINCE SPACE IS USED HAVE TO GIVE INSIDE THE STRINGS 
SELECT COUNT(*) FROM ACCOUNTS; -- STAR * AUTOMATICALLY COUNTS THE COLUMNS WHICH CONTAINS NUMBER 

-- WINDOW FUNCTIONS 
-- ROW_NUMBER(), RANK(), SUM(), 
-- CLAUSE USED FOR WINDOW FUNCTIION IS OVER() 
-- SELECT COLUMN1, FUNCTION(COLUMN2) OVER 

SELECT BALANCE, SUM(BALANCE) OVER() AS TOTALBALANCE FROM ACCOUNTS;

SELECT ACCOUNTID, BALANCE, SUM(BALANCE) OVER() AS TOTALBALANCE FROM ACCOUNTS;

SELECT AccountID,
       Balance,
       RANK() OVER (ORDER BY Balance DESC) AS BalanceRank
FROM Accounts;

    

















