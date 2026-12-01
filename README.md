# 🗄️ Data Digger — SQL Database Project

### A Complete Relational Database Project Using MySQL

---

## Project Title & Subtitle

**Data Digger — SQL Database Project**

A hands-on SQL project that builds a small e-commerce database with **Customers**, **Orders**, **Products**, and **OrderDetails** tables.

---

## Project Overview

This project demonstrates how a real business stores and manages data using a **relational database**.

The database `Data_Digger` contains four linked tables:

- **Customers** — stores customer details
- **Orders** — stores order information linked to customers
- **Products** — stores product catalogue with price and stock
- **OrderDetails** — stores line items linking orders and products

Every table is connected using **primary keys** and **foreign keys**.

---

## Projects Included

| # | Module | Description |
|---|--------|-------------|
| 1 | **Customers Module** | Create table, insert 5 records, update address, search by name, delete |
| 2 | **Orders Module** | Foreign key table, 5 orders, filter, update, delete, date range, MAX/MIN/AVG |
| 3 | **Products Module** | 6 products, sort by price, update, delete out-of-stock, range filter |
| 4 | **OrderDetails Module** | Two foreign keys, 5 rows, SUM revenue, top 3, COUNT sales |

---

## Technologies Used

| Technology | Purpose |
|------------|---------|
| **MySQL 8.0+** | Relational database management system |
| **SQL** | Query language for data manipulation |
| **MySQL Workbench** | GUI tool to execute queries |
| **DDL** | `CREATE TABLE`, `CREATE DATABASE` |
| **DML** | `INSERT`, `UPDATE`, `DELETE` |
| **DQL** | `SELECT`, `JOIN`, `GROUP BY`, `ORDER BY` |
| **Aggregate Functions** | `SUM()`, `COUNT()`, `MAX()`, `MIN()`, `AVG()` |
| **Constraints** | `PRIMARY KEY`, `FOREIGN KEY`, `AUTO_INCREMENT`, `NOT NULL` |

---

## Installation & Requirements

### Requirements

- MySQL Server 8.0 or above
- MySQL Workbench (recommended)
- Windows / macOS / Linux

### Installation Steps

**1. Install MySQL**

Download from: [https://dev.mysql.com/downloads/](https://dev.mysql.com/downloads/)

**2. Install MySQL Workbench**

Download from: [https://dev.mysql.com/downloads/workbench/](https://dev.mysql.com/downloads/workbench/)

**3. Verify installation**

```bash
mysql --version
```

Expected output:

**4. Add MySQL to PATH (Windows)**

---

## How to Run the Project

### Method 1 — MySQL Workbench

1. Open **MySQL Workbench**
2. Connect to your local server
3. Click **File → Open SQL Script**
4. Select `data_digger.sql`
5. Click the ⚡ **Execute** button

### Method 2 — Command Line

```bash
mysql -u root -p < data_digger.sql
```

### Method 3 — Inside MySQL Shell

```sql
source C:/path/to/data_digger.sql;
```

### Execution Order

1. `Customers`
2. `Products`
3. `Orders`
4. `OrderDetails`

---

## Project Structure
 
├── main.sql 
├── README.md
└── output.txt 


---

## Key Features

- ✅ **Relational Design** — 4 tables with primary and foreign keys
- ✅ **Data Integrity** — `NOT NULL` and `FOREIGN KEY` constraints
- ✅ **Auto Increment IDs** — Primary keys generate automatically
- ✅ **CRUD Operations** — Full Create, Read, Update, Delete
- ✅ **Joins** — Combine data from multiple tables
- ✅ **Aggregate Analysis** — Revenue, averages, highest, lowest
- ✅ **Grouping** — Order-wise and product-wise summaries
- ✅ **Ranking** — Top 3 most sold products
- ✅ **Date Filtering** — Orders within a date range
- ✅ **Clean Formatting** — Commented and readable code

### Sample Query — Top 3 Products

```sql
SELECT ProductID, SUM(Quantity) AS TotalSold
FROM OrderDetails
GROUP BY ProductID
ORDER BY TotalSold DESC
LIMIT 3;
```

### Sample Query — Revenue Per Order

```sql
SELECT OrderID, SUM(SubTotal) AS TotalRevenue
FROM OrderDetails
GROUP BY OrderID;
```

---

## Learning Outcomes

- How to design a **normalized relational database**
- Difference between **primary key** and **foreign key**
- How foreign keys enforce **referential integrity**
- Writing **DDL** statements
- Using **DML** to insert, update, and delete
- Filtering with `WHERE`, `BETWEEN`, and date functions
- Sorting with `ORDER BY ASC / DESC`
- Grouping with `GROUP BY` and `HAVING`
- Aggregate functions: `SUM()`, `COUNT()`, `AVG()`, `MAX()`, `MIN()`
- Joining tables with `INNER JOIN`
- Why delete order matters when foreign keys exist

---

## Useful Project Information

### Database Details

| Property | Value |
|----------|-------|
| Database Name | `Data_Digger` |
| Total Tables | 4 |
| Total Records | 21 |
| Engine | InnoDB |

### Table Relationships

| Child Table | Foreign Key | References |
|-------------|-------------|------------|
| Orders | `CustomerID` | Customers(`CustomerID`) |
| OrderDetails | `OrderID` | Orders(`OrderID`) |
| OrderDetails | `ProductID` | Products(`ProductID`) |

### Common Errors & Fixes

| Error | Reason | Fix |
|-------|--------|-----|
| `ERROR 1451` | Deleting referenced parent row | Delete child rows first |
| `ERROR 1452` | Invalid parent ID in child | Insert parent first |
| `ERROR 1215` | Foreign key type mismatch | Match data types |
| `ERROR 1062` | Duplicate primary key | Use unique ID |
| `ERROR 1049` | Unknown database | Create database first |

### Safe Delete Sequence

```sql
DELETE FROM OrderDetails WHERE OrderID = 103;
DELETE FROM Orders WHERE OrderID = 103;
DELETE FROM Customers WHERE CustomerID = 3;
```

### Verification Queries

```sql
SELECT * FROM Customers;
SELECT * FROM Orders;
SELECT * FROM Products;
SELECT * FROM OrderDetails;
```

### Future Improvements

- Add `ON DELETE CASCADE`
- Add a `Categories` table
- Add `Payment` and `Shipping` tables
- Create **views** for reports
- Add **stored procedures**
- Add **indexes**
- Build a front-end with Python or PHP

---

## Author 
**Virendra Nakum** 
 
