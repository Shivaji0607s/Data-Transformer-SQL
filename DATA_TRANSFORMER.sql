-- CREATE Data_Transformer DATABASE
CREATE DATABASE Data_Transformer;

-- USE DATABSE Data_Transformer
USE Data_Transformer;

-- CREATE CUSTOMER TABLE 
CREATE TABLE Customers(
Customer_ID INT AUTO_INCREMENT PRIMARY KEY,
First_Name VARCHAR(10),
Last_Name VARCHAR(10),
Email VARCHAR(20),
Registration_Date DATE);

-- INSERT SAMPLE DATAS IN CUSTOMER TABLE
INSERT INTO Customers(First_Name, Last_Name, Email, Registration_Date)
VALUES
('John', 'Doe', 'john.doe@email.com', '2022-03-15'),
('Jane', 'Smith', 'jane.smith@email.com', '2021-11-02');


-- CREATE ORDERS TABLE
CREATE TABLE Orders(
Order_ID INT PRIMARY KEY,
Customer_ID INT,
Order_Date DATE,
Total_Amount DECIMAL(10,2),
FOREIGN KEY (Customer_ID) REFERENCES Customers(Customer_ID)
);

-- INSERT SAMPLE DATAS IN ORDERS TABLE
INSERT INTO Orders(Order_ID, Customer_ID, Order_Date, Total_Amount)
VALUES 
(101, 1, '2023-07-01', 150.50),
(102, 2, '2023-07-03', 200.75);


-- CREATE EMPLOYEES TABLE
CREATE TABLE Employees(
Employee_ID INT PRIMARY KEY,
First_Name VARCHAR(10),
Last_Name VARCHAR(10),
Department VARCHAR(10),
Hire_Date DATE,
Salary DECIMAL(10,2)
);

-- INSERT SAMPLE DATAS IN EMPLOYEES TABLE
INSERT INTO Employees(Employee_ID, First_Name, Last_Name, Department, Hire_Date, Salary)
VALUES
(1, 'Mark', 'Johnson', 'Sales', '2020-01-15', 50000.00),
(2, 'Susan', 'Lee', 'HR', '2021-03-20', 55000.00);

-- INNER JOIN: Retrieve all orders and customer details where orders exist
SELECT *
FROM Customers
INNER JOIN Orders
ON Customers.Customer_ID = Orders.Customer_ID;

-- LEFT JOIN: Retrieve all customers and their corresponding orders (if any)
SELECT *
FROM Customers
LEFT JOIN Orders
ON Customers.Customer_ID = Orders.Customer_ID;

-- RIGHT JOIN: Retrieve all orders and their corresponding customers (if any)
SELECT *
FROM Customers
RIGHT JOIN Orders
ON Customers.Customer_ID = Orders.Customer_ID;

-- FULL OUTER JOIN: Retrieve all customers and all orders, regardless of matching
SELECT *
FROM Customers
LEFT JOIN Orders
ON Customers.Customer_ID = Orders.Customer_ID
UNION
SELECT *
FROM Customers
RIGHT JOIN Orders
ON Customers.Customer_ID = Orders.Customer_ID;

-- Subquery: Find customers who have placed orders worth more than the average amount
SELECT  
C.Customer_ID,
C.First_Name,
C.Last_Name,
O.Total_Amount
FROM Customers AS C
INNER JOIN Orders AS O
ON C.Customer_ID = O.Customer_ID
WHERE O.Total_Amount > (SELECT AVG(O2.Total_Amount) FROM ORDERS AS O2);

-- Subquery: Find employees with salaries above the average salary
SELECT 
E.Employee_ID,
E.First_Name,
E.Last_Name,
E.Department,
E.Salary
FROM Employees AS E
WHERE Salary > (SELECT AVG(E2.Salary) FROM Employees AS E2);

-- Extract Date: Extract the year and month from the OrderDate
SELECT
YEAR(Order_Date) AS Order_Year,
MONTH(Order_Date) AS Order_Month
FROM Orders;

-- Date Difference: Calculate the difference in days between two dates (order date and current date)
SELECT 
DATEDIFF(CURDATE(), Order_date) AS Difference_In_Current_Date_From_Order_Date FROM Orders;

-- Date Formatting: Format the OrderDate to a more readable format (e.g., 'DD-MMM-YYYY')
SELECT DATE_FORMAT(Order_date, '%d-%b-%Y') AS Formatted_Date FROM Orders;

-- Concatenate: Concatenate FirstName and LastName to form a full name
SELECT Customer_ID,
CONCAT(First_Name, ' ', Last_Name) AS Full_Name
FROM Customers;

-- Replace: Replace part of a string (e.g., replace 'John' with 'Jonathan')
SELECT Customer_ID,
REPLACE(First_Name, 'John', 'Jonathan') AS Updated_Name
FROM Customers;

-- Change Case: Convert FirstName to uppercase and LastName to lowercase
SELECT Customer_ID,
UPPER(First_Name) AS Upper_First_Name, LOWER(Last_Name) AS Lower_Last_Name FROM Customers;

-- Trim: Trim extra spaces from the Email field
SELECT Customer_ID,
TRIM(Email) AS Cleaned_Email FROM Customers;

-- Running Total: Calculate the running total of TotalAmount for each order
SELECT 
Order_ID, 
Customer_ID, 
Order_date, 
Total_Amount,
SUM(Total_Amount) OVER (ORDER BY Order_Date, Order_ID) AS Running_Total
FROM Orders;

-- Ranking: Rank orders based on TotalAmount using the RANK() function
SELECT
Order_ID, 
Customer_ID, 
Order_date,
Total_Amount, 
RANK() OVER (ORDER BY Total_Amount DESC) AS Rank_Position
FROM Orders;

-- Discount: Assign a discount based on TotalAmount in orders (e.g., greater than 1000: 10% off, greater than 500: 5% off)
SELECT
Order_ID,
Customer_ID,
Total_Amount,
CASE
WHEN Total_Amount > 1000 THEN '10% Discount'
WHEN Total_Amount > 500 THEN '5% Discount'
ELSE 'No Discount'
END AS Discount
FROM Orders;

-- Salary Categorization: Categorize employees' salaries as high, medium, or low
SELECT
Employee_ID,
First_Name,
Last_Name,
Department,
Hire_Date,
salary,
CASE
WHEN salary > 50000 THEN 'High'
WHEN Salary > 40000 THEN 'Medium'
ELSE 'Low'
END AS Salary_category
FROM Employees;












