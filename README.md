# 🗄️ Data Digger – E-Commerce SQL Database Project

### A Relational Database Management Project Using MySQL

## 📌 Project Overview

**Data Digger** is a hands-on SQL database project designed to demonstrate the fundamentals of relational database management using MySQL.

The project simulates a small e-commerce database system that manages customer information, orders, product details, and order transactions.

It consists of four interconnected tables designed using Primary Keys and Foreign Keys to maintain relationships and data integrity.

## 🎯 Project Objectives

- Design and implement a relational database.
- Understand relationships between multiple tables.
- Perform CRUD operations using SQL.
- Apply database constraints for data integrity.
- Analyze business data using aggregate functions.
- Retrieve meaningful information using filtering, sorting, and grouping.

## 🗂️ Database Modules

| # | Module | Description |
|---|---|---|
| 1 | Customers | Manage customer information, update addresses, search records, and delete customers. |
| 2 | Orders | Store customer orders, manage order records, filter by dates, and calculate order statistics. |
| 3 | Products | Maintain product information, manage prices and stock, and filter products by price. |
| 4 | OrderDetails | Manage order line items, connect products with orders, and analyze sales performance. |

## 🛠️ Technologies & Concepts Used

| Technology / Concept | Purpose |
|---|---|
| MySQL 8.0+ | Relational Database Management System |
| SQL | Database querying and management |
| MySQL Workbench | Graphical database management tool |
| DDL | CREATE DATABASE, CREATE TABLE |
| DML | INSERT, UPDATE, DELETE |
| DQL | SELECT, WHERE, ORDER BY |
| Aggregate Functions | SUM(), COUNT(), AVG(), MAX(), MIN() |
| Constraints | PRIMARY KEY, FOREIGN KEY, NOT NULL |
| Data Analysis | GROUP BY, HAVING, BETWEEN, LIMIT |
| Joins | Retrieving related data from multiple tables |

## ⚙️ Installation & Requirements

### Requirements

- MySQL Server 8.0 or above
- MySQL Workbench (Recommended)
- Windows, macOS, or Linux

### Installation

**1. Install MySQL Server**

Download: https://dev.mysql.com/downloads/mysql/

**2. Install MySQL Workbench**

Download: https://dev.mysql.com/downloads/workbench/

**3. Verify MySQL Installation**

Open your terminal or command prompt and execute:

```bash
mysql --version
```

## ▶️ How to Run the Project

### Method 1: MySQL Workbench

1. Open MySQL Workbench.
2. Connect to your local MySQL server.
3. Select File → Open SQL Script.
4. Open `main.sql`.
5. Execute the SQL script using the lightning button.

### Method 2: Command Line

Navigate to the project directory and execute:

```bash
mysql -u root -p < main.sql
```

### Method 3: MySQL Shell

```sql
SOURCE C:/path/to/main.sql;
```

### Recommended Table Creation Order

1. Customers
2. Products
3. Orders
4. OrderDetails

This order ensures that referenced parent tables exist before their dependent tables are created.

## ✨ Key Features

- **Relational Database Design:** Four interconnected tables with primary and foreign key relationships.
- **Data Integrity:** Uses NOT NULL and FOREIGN KEY constraints.
- **Auto Increment:** Automatically generates primary key values.
- **CRUD Operations:** Supports Create, Read, Update, and Delete operations.
- **Data Filtering:** Retrieves records using WHERE and BETWEEN.
- **Data Sorting:** Organizes records using ORDER BY ASC and DESC.
- **Aggregate Analysis:** Calculates totals, averages, maximums, and minimums.
- **Data Grouping:** Summarizes order-wise and product-wise information.
- **Sales Analysis:** Identifies the top three products based on quantities sold.
- **Date Filtering:** Retrieves orders within a specified date range.

## 💻 Sample SQL Queries

### 1. Top 3 Best-Selling Products

```sql
SELECT
    ProductID,
    SUM(Quantity) AS TotalSold
FROM OrderDetails
GROUP BY ProductID
ORDER BY TotalSold DESC
LIMIT 3;
```

### 2. Revenue Per Order

```sql
SELECT
    OrderID,
    SUM(SubTotal) AS TotalRevenue
FROM OrderDetails
GROUP BY OrderID;
```

### 3. Highest Product Price

```sql
SELECT MAX(Price) AS MaximumPrice
FROM Products;
```

### 4. Filter Orders by Date

```sql
SELECT *
FROM Orders
WHERE OrderDate BETWEEN '2026-11-01' AND '2026-11-30';
```

## 🔗 Database Relationships

The database uses the following relationships:

| Child Table | Foreign Key | Parent Table |
|---|---|---|
| Orders | CustomerID | Customers(CustomerID) |
| OrderDetails | OrderID | Orders(OrderID) |
| OrderDetails | ProductID | Products(ProductID) |

These relationships help maintain referential integrity across the database.

## 📁 Project Structure

```text
Data_Digger/
│
├── README.md
├── main.sql
└── output.txt
```

## 📚 Learning Outcomes

Through this project, I gained practical experience in:

- Creating and managing relational databases.
- Understanding Primary Keys and Foreign Keys.
- Implementing database relationships.
- Performing CRUD operations.
- Writing SQL queries using different clauses.
- Working with aggregate functions.
- Applying GROUP BY and HAVING.
- Understanding INNER JOIN operations.
- Managing data integrity and foreign key constraints.
- Performing basic sales and revenue analysis.

## 🚀 Future Enhancements

The project can be extended with the following features:

- Add a Categories table for product classification.
- Implement Payment and Shipping modules.
- Create SQL Views for business reports.
- Implement Stored Procedures.
- Add Indexes to improve query performance.
- Introduce ON DELETE CASCADE where appropriate.
- Integrate the database with a Python or PHP application.
- Build a simple dashboard for sales analysis.

## 👨‍💻 Author

**Virendra Nakum**
 