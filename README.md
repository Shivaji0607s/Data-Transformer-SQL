# 🔄 Data Transformer – SQL Project

**A MySQL Database Project Demonstrating Data Transformation, Data Retrieval, Joins, Subqueries, Date Functions, String Functions, and Window Functions.**

## 📌 Project Overview

Data Transformer is a SQL-based database project developed using **MySQL** to demonstrate practical database management and data manipulation skills.

The project focuses on creating relational database tables, inserting sample records, retrieving meaningful information, transforming data, and performing analytical operations using SQL queries.

It uses three related database tables: `Customers`, `Orders`, and `Employees`.

## 🎯 Project Objectives

- Create and manage relational databases using MySQL.
- Understand table creation and data insertion.
- Retrieve records using different types of JOIN operations.
- Perform data analysis using subqueries.
- Extract and format date values.
- Transform text using SQL string functions.
- Calculate running totals using window functions.
- Rank records and categorize data using analytical functions.

## 🛠️ Technologies Used

| Technology | Purpose |
|---|---|
| MySQL | Database Management System |
| SQL | Data Querying and Transformation |
| MySQL Workbench | Database Development Environment |

## 🗄️ Database Structure

**Database Name:** `Data_Transformer`

The project contains three tables:

### 1. Customers

Stores customer information.

- Customer_ID (Primary Key)
- First_Name
- Last_Name
- Email
- Registration_Date

### 2. Orders

Stores customer order information.

- Order_ID (Primary Key)
- Customer_ID (Foreign Key)
- Order_Date
- Total_Amount

### 3. Employees

Stores employee information.

- Employee_ID (Primary Key)
- First_Name
- Last_Name
- Department
- Hire_Date
- Salary

## 📚 SQL Concepts Implemented

### 1. Database & Table Management
- CREATE DATABASE
- USE DATABASE
- CREATE TABLE
- PRIMARY KEY
- FOREIGN KEY

### 2. Data Manipulation
- INSERT INTO
- Inserting multiple records

### 3. JOIN Operations
- INNER JOIN
- LEFT JOIN
- RIGHT JOIN
- FULL OUTER JOIN using LEFT JOIN, RIGHT JOIN, and UNION

### 4. Subqueries
- Retrieve customers whose order amount is above the average order amount.
- Find employees earning above the average salary.

### 5. Date Functions
- YEAR()
- MONTH()
- DATEDIFF()
- CURDATE()
- DATE_FORMAT()

### 6. String Functions
- CONCAT()
- REPLACE()
- UPPER()
- LOWER()
- TRIM()

### 7. Window Functions
- SUM() OVER() – Running Total
- RANK() OVER() – Ranking Orders

### 8. Conditional Statements
- CASE WHEN – Discount Categorization
- CASE WHEN – Employee Salary Categorization

## 📊 Key Project Highlights

- Created a relational database with primary and foreign key relationships.
- Retrieved customer and order information using multiple JOIN operations.
- Used subqueries to identify above-average orders and salaries.
- Applied date and string functions to transform existing data.
- Calculated cumulative order amounts using a running total.
- Ranked orders based on their total amounts.
- Categorized discounts and employee salaries using conditional logic.

## 🚀 How to Run This Project

1. Download or clone this repository.
2. Open MySQL Workbench.
3. Connect to your MySQL server.
4. Open the `DATA_TRANSFORMER.sql` file.
5. Execute the SQL script.
6. Explore the created database and execute individual queries to understand their results.

## 📁 Project Structure

```text
DATA-TRANSFORMER/
│
├── DATA_TRANSFORMER.sql
└── README.md
```

## 🎓 Learning Outcomes

Through this project, I gained practical experience in:

- Relational Database Management
- SQL Query Writing
- Data Retrieval and Transformation
- Database Relationships
- SQL Joins and Subqueries
- Date and String Manipulation
- Window Functions
- Conditional Data Analysis

## 👨‍💻 Author

**Shivaji Sharma**

Aspiring Data Analyst | SQL | Python | Excel | Data Science

---

⭐ If you find this project useful, feel free to explore the repository!
