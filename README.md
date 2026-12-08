
# 🚀 DATA DIGGER

### MySQL Database Management & SQL Analytics

**Explore Data | Analyze Results | Discover Insights**

[![MySQL](https://img.shields.io/badge/MYSQL-Database-4479A1?style=for-the-badge&logo=mysql&logoColor=white)](https://www.mysql.com/)
![SQL](https://img.shields.io/badge/SQL-Queries-orange?style=for-the-badge)
![VS Code](https://img.shields.io/badge/VS%20Code-Development-007ACC?style=for-the-badge&logo=visualstudiocode)
![Analytics](https://img.shields.io/badge/Data-Analytics-purple?style=for-the-badge)

---

### 👩‍💻 DEVELOPER PROFILE

```text
+------------------+-------------------------------+-------------+------------+
| Developer        | Role                          | Project     | Database   |
+------------------+-------------------------------+-------------+------------+
| Drashti Vasani   | AI-ML & Data Science Student  | DATA DIGGER | MySQL 8.0  |
+------------------+-------------------------------+-------------+------------+
```

---

# 📊 Project Overview

| 🗄️ DATABASE | 📋 TABLES | ⚙️ OPERATIONS | 📈 DOMAIN |
|:---:|:---:|:---:|:---:|
| [**data_digger**](#-database-structure) | [**04**](#-database-modules) | [**CRUD**](#️-sql-skills) | [**SQL Analytics**](#-sql-analytics) |

### 📌 Project Information

```text
+-------------------+------------------------+
| Project Information| Details                |
+-------------------+------------------------+
| Project Name      | DATA DIGGER            |
| Database          | MySQL 8.0               |
| Language          | SQL                    |
| Editor            | VS Code                |
| Database Type     | Relational              |
| Project Category  | Database Management    |
+-------------------+------------------------+
```

---

# 🧭 QUICK NAVIGATION

| Section | Navigate |
|:---|:---:|
| 📖 Introduction | [Explore](#-project-introduction) |
| 🎯 Objectives | [Explore](#-project-objectives) |
| 🗂️ Database Modules | [Explore](#️-database-modules) |
| 📸 Sample Outputs | [Explore](#-sample-output) |
| 📈 SQL Analytics | [Explore](#-sql-analytics) |
| 🧱 Database Structure | [Explore](#-database-structure) |
| 🔗 Database Relationships | [Explore](#-database-relationships) |
| ⚙️ SQL Skills | [Explore](#️-sql-skills) |
| 📁 Project Structure | [Explore](#-project-structure) |
| 🔄 Project Workflow | [Explore](#-project-workflow) |
| 💻 Technology Stack | [Explore](#-technology-stack) |
| 🎓 Learning Outcomes | [Explore](#-learning-outcomes) |
| ✨ Project Highlights | [Explore](#-project-highlights) |


---

# 📖 PROJECT INTRODUCTION

**DATA DIGGER** is a MySQL-based Database Management and SQL Analytics project.

It demonstrates how relational databases work through practical SQL operations, table relationships, record management, filtering, sorting, and data analysis.

The project includes four interconnected tables to manage customer information, orders, products, and order details.

## 🎯 PROJECT OBJECTIVES

- Create and manage a relational database.
- Design structured database tables.
- Perform CRUD operations.
- Apply Primary Key and Foreign Key constraints.
- Retrieve and filter records.
- Sort records using ORDER BY.
- Analyse data using aggregate functions.
- Calculate sales and revenue information.

[⬆ Back to Navigation](#-quick-navigation)

---

# 🗂️ DATABASE MODULES

### 👥 MODULE 01 — CUSTOMERS

Manage customer information and personal records.

```text
+------------+--------------+
| Field      | Data Type    |
+------------+--------------+
| CustomerID | INT          |
| Name       | VARCHAR(50)  |
| Email      | VARCHAR(100) |
| Address    | VARCHAR(150) |
+------------+--------------+
```

**Operations:** INSERT • SELECT • UPDATE • DELETE

### 📦 MODULE 02 — ORDERS

Manage customer orders and order amounts.

```text
+-------------+---------------+
| Field       | Data Type     |
+-------------+---------------+
| OrderID     | INT           |
| CustomerID  | INT           |
| OrderDate   | DATE          |
| TotalAmount | DECIMAL(10,2) |
+-------------+---------------+
```

**Operations:** INSERT • SELECT • UPDATE • DELETE • MAX • MIN • AVG

### 🛍️ MODULE 03 — PRODUCTS

Manage product information, pricing, and stock.

```text
+-------------+---------------+
| Field       | Data Type     |
+-------------+---------------+
| ProductID   | INT           |
| ProductName | VARCHAR(100)  |
| Price       | DECIMAL(10,2) |
| Stock       | INT           |
+-------------+---------------+
```

**Operations:** INSERT • SELECT • UPDATE • DELETE • ORDER BY • BETWEEN

### 📊 MODULE 04 — ORDERDETAILS

Manage product-wise order transactions and sales details.

```text
+---------------+---------------+
| Field         | Data Type     |
+---------------+---------------+
| OrderDetailID | INT           |
| OrderID       | INT           |
| ProductID     | INT           |
| Quantity      | INT           |
| SubTotal      | DECIMAL(10,2) |
+---------------+---------------+
```

**Operations:** INSERT • SELECT • SUM • GROUP BY • COUNT • LIMIT

[⬆ Back to Navigation](#-quick-navigation)

---

# 📸 SAMPLE OUTPUT 

### 👥 CUSTOMERS — AFTER INSERT

```text
+------------+---------+---------------------+-----------+
| CustomerID | Name    | Email               | Address   |
+------------+---------+---------------------+-----------+
|          1 | drashti | drashti@gmail.com   | Ahmedabad |
|          2 | meshva  | meshva@gmail.com    | Rajkot    |
|          3 | Charvi  | Charvi@gmail.com    | Surat     |
|          4 | Daya    | daya@gmail.com      | Junagadh  |
|          5 | alice   | alice@gmail.com     | Vadodara  |
+------------+---------+---------------------+-----------+
```

### 👥 CUSTOMERS — AFTER UPDATE (CustomerID 1 → Baroda)

```text
+------------+---------+---------------------+-----------+
| CustomerID | Name    | Email               | Address   |
+------------+---------+---------------------+-----------+
|          1 | drashti | drashti@gmail.com   | Baroda    |
|          2 | meshva  | meshva@gmail.com    | Rajkot    |
|          3 | Charvi  | Charvi@gmail.com    | Surat     |
|          4 | Daya    | daya@gmail.com      | Junagadh  |
|          5 | alice   | alice@gmail.com     | Vadodara  |
+------------+---------+---------------------+-----------+
```

### 👥 CUSTOMERS — FINAL RECORDS (After DELETE)

```text
+------------+---------+---------------------+-----------+
| CustomerID | Name    | Email               | Address   |
+------------+---------+---------------------+-----------+
|          1 | drashti | drashti@gmail.com   | Baroda    |
|          2 | meshva  | meshva@gmail.com    | Rajkot    |
|          3 | Charvi  | Charvi@gmail.com    | Surat     |
|          5 | alice   | alice@gmail.com     | Vadodara  |
+------------+---------+---------------------+-----------+
```

### 📦 ORDERS — AFTER INSERT

```text
+---------+------------+------------+-------------+
| OrderID | CustomerID | OrderDate  | TotalAmount |
+---------+------------+------------+-------------+
|     101 |          1 | 2026-12-01 |     2500.00 |
|     102 |          2 | 2026-12-02 |     3500.00 |
|     103 |          3 | 2026-12-03 |     1500.00 |
|     104 |          1 | 2026-12-04 |     4500.00 |
|     105 |          5 | 2026-12-05 |     2000.00 |
+---------+------------+------------+-------------+
```

### 📦 ORDERS — FILTER (CustomerID = 1)

```text
+---------+------------+------------+-------------+
| OrderID | CustomerID | OrderDate  | TotalAmount |
+---------+------------+------------+-------------+
|     101 |          1 | 2026-12-01 |     2500.00 |
|     104 |          1 | 2026-12-04 |     4500.00 |
+---------+------------+------------+-------------+
```

### 📦 ORDERS — FINAL RECORDS

```text
+---------+------------+------------+-------------+
| OrderID | CustomerID | OrderDate  | TotalAmount |
+---------+------------+------------+-------------+
|     101 |          1 | 2026-12-01 |     5000.00 |
|     102 |          2 | 2026-12-02 |     3500.00 |
|     103 |          3 | 2026-12-03 |     1500.00 |
|     104 |          1 | 2026-12-04 |     4500.00 |
+---------+------------+------------+-------------+
```

### 🛍️ PRODUCTS — AFTER INSERT

```text
+-----------+-------------+----------+-------+
| ProductID | ProductName |    Price | Stock |
+-----------+-------------+----------+-------+
|       201 | Laptop      | 55000.00 |    10 |
|       202 | Mouse       |   750.00 |    25 |
|       203 | Keyboard    |  1200.00 |    15 |
|       204 | Headphones  |  1800.00 |    20 |
|       205 | Monitor     |  2500.00 |     0 |
+-----------+-------------+----------+-------+
```

### 🛍️ PRODUCTS — SORTED BY PRICE (DESCENDING)

```text
+-----------+-------------+----------+-------+
| ProductID | ProductName |    Price | Stock |
+-----------+-------------+----------+-------+
|       201 | Laptop      | 55000.00 |    10 |
|       205 | Monitor     |  2500.00 |     0 |
|       204 | Headphones  |  1800.00 |    20 |
|       203 | Keyboard    |  1200.00 |    15 |
|       202 | Mouse       |   750.00 |    25 |
+-----------+-------------+----------+-------+
```

### 🛍️ PRODUCTS — FINAL RECORDS

```text
+-----------+-------------+----------+-------+
| ProductID | ProductName |    Price | Stock |
+-----------+-------------+----------+-------+
|       201 | Laptop      | 60000.00 |    10 |
|       202 | Mouse       |   750.00 |    25 |
|       203 | Keyboard    |  1200.00 |    15 |
|       204 | Headphones  |  1800.00 |    20 |
+-----------+-------------+----------+-------+
```

### 🛍️ PRODUCTS — BETWEEN FILTER

```text
+-----------+-------------+---------+-------+
| ProductID | ProductName |   Price | Stock |
+-----------+-------------+---------+-------+
|       202 | Mouse       |  750.00 |    25 |
|       203 | Keyboard    | 1200.00 |    15 |
|       204 | Headphones  | 1800.00 |    20 |
+-----------+-------------+---------+-------+
```

### 📊 ORDERDETAILS — FINAL RECORDS

```text
+---------------+---------+-----------+----------+----------+
| OrderDetailID | OrderID | ProductID | Quantity | SubTotal |
+---------------+---------+-----------+----------+----------+
|             1 |     101 |       201 |        2 | 90000.00 |
|             2 |     101 |       202 |        3 | 45000.00 |
|             3 |     102 |       203 |        5 | 40000.00 |
|             4 |     102 |       204 |        4 |  2000.00 |
|             5 |     103 |       201 |        2 | 24000.00 |
+---------------+---------+-----------+----------+----------+
```

### 📊 ORDERDETAILS — LIMIT 2

```text
+---------------+---------+-----------+----------+----------+
| OrderDetailID | OrderID | ProductID | Quantity | SubTotal |
+---------------+---------+-----------+----------+----------+
|             1 |     101 |       201 |        2 | 90000.00 |
|             2 |     101 |       202 |        3 | 45000.00 |
+---------------+---------+-----------+----------+----------+
```

### 📊 ORDERDETAILS — GROUP BY PRODUCT (TOTAL QUANTITY)

```text
+-----------+---------------+
| ProductID | TotalQuantity |
+-----------+---------------+
|       203 |             5 |
|       201 |             4 |
|       204 |             4 |
+-----------+---------------+
```

[⬆ Back to Navigation](#-quick-navigation)

---

# 📈 SQL ANALYTICS 

## 💰 ORDER ANALYSIS

```text
+----------------------+----------+
| Analytics            |   Result |
+----------------------+----------+
| Highest Order Amount |  5000.00 |
| Lowest Order Amount  |  1500.00 |
| Average Order Amount |  3625.00 |
+----------------------+----------+
```

## 🛒 PRODUCT ANALYSIS

```text
+------------------------+------------+
| Analytics              | Result     |
+------------------------+------------+
| Highest Product Price  | 60000.00   |
| Lowest Product Price   | 750.00     |
| Highest Priced Product | Laptop     |
| Sorting                | Descending |
+------------------------+------------+
```

## 💵 SALES ANALYSIS

```text
+----------------------------+---------------+
| Analytics                  | Result        |
+----------------------------+---------------+
| Total Revenue              | 201000.00     |
| Top Ordered Product        | ProductID 203 |
| Highest Product Quantity   | 5             |
| ProductID 201 Transactions | 2             |
+----------------------------+---------------+
```

[⬆ Back to Navigation](#-quick-navigation)

---

# 🧱 DATABASE STRUCTURE

### TABLE 01 — CUSTOMERS

```text
+------------+--------------+-------------+
| Column     | Type         | Constraint  |
+------------+--------------+-------------+
| CustomerID | INT          | PRIMARY KEY |
| Name       | VARCHAR(50)  | —           |
| Email      | VARCHAR(100) | —           |
| Address    | VARCHAR(150) | —           |
+------------+--------------+-------------+
```

### TABLE 02 — ORDERS

```text
+-------------+---------------+-------------+
| Column      | Type          | Constraint  |
+-------------+---------------+-------------+
| OrderID     | INT           | PRIMARY KEY |
| CustomerID  | INT           | FOREIGN KEY |
| OrderDate   | DATE          | —           |
| TotalAmount | DECIMAL(10,2) | —           |
+-------------+---------------+-------------+
```

### TABLE 03 — PRODUCTS

```text
+-------------+---------------+-------------+
| Column      | Type          | Constraint  |
+-------------+---------------+-------------+
| ProductID   | INT           | PRIMARY KEY |
| ProductName | VARCHAR(100)  | —           |
| Price       | DECIMAL(10,2) | —           |
| Stock       | INT           | —           |
+-------------+---------------+-------------+
```

### TABLE 04 — ORDERDETAILS

```text
+---------------+---------------+-------------+
| Column        | Type          | Constraint  |
+---------------+---------------+-------------+
| OrderDetailID | INT           | PRIMARY KEY |
| OrderID       | INT           | FOREIGN KEY |
| ProductID     | INT           | FOREIGN KEY |
| Quantity      | INT           | —           |
| SubTotal      | DECIMAL(10,2) | —           |
+---------------+---------------+-------------+
```

[⬆ Back to Navigation](#-quick-navigation)

---

# 🔗 DATABASE RELATIONSHIPS

```text
+--------------+---------------+----------------+
| Parent Table | Related Table | Relationship   |
+--------------+---------------+----------------+
| Customers    | Orders        | One-to-Many    |
| Orders       | OrderDetails  | One-to-Many    |
| Products     | OrderDetails  | One-to-Many    |
+--------------+---------------+----------------+
```

### 🔑 Key Concepts

```text
+----------------+------------------------------------------+
| Key            | Purpose                                  |
+----------------+------------------------------------------+
| Primary Key    | Uniquely identifies a record.            |
| Foreign Key    | Connects related records across tables.  |
+----------------+------------------------------------------+
```

[⬆ Back to Navigation](#-quick-navigation)

---

# ⚙️ SQL SKILLS

```text
+-----------------+----------------------+
| SQL Command     | Application          |
+-----------------+----------------------+
| CREATE DATABASE | Database Creation    |
| CREATE TABLE    | Table Creation       |
| INSERT INTO     | Insert Records       |
| SELECT          | Retrieve Records     |
| UPDATE          | Modify Records       |
| DELETE          | Delete Records       |
| WHERE           | Filter Records       |
| ORDER BY        | Sort Records         |
| GROUP BY        | Group Records        |
| BETWEEN         | Range Filtering      |
| COUNT()         | Count Records        |
| SUM()           | Calculate Totals     |
| AVG()           | Calculate Average    |
| MAX()           | Maximum Value        |
| MIN()           | Minimum Value        |
| CURDATE()       | Current Date         |
| INTERVAL        | Date Calculations    |
| LIMIT           | Limit Results        |
+-----------------+----------------------+
```

## 🔄 CRUD OPERATIONS

```text
+-----------+-------------+------------------+
| Operation | SQL Command | Purpose          |
+-----------+-------------+------------------+
| CREATE    | INSERT      | Add Records      |
| READ      | SELECT      | Retrieve Records |
| UPDATE    | UPDATE      | Modify Records   |
| DELETE    | DELETE      | Remove Records   |
+-----------+-------------+------------------+
```

[⬆ Back to Navigation](#-quick-navigation)

---
# 📁 Project Structure
```text
Data_Digger/
│
├── Data_Digger.sql    # Main SQL script
├── Output.txt        # SQL execution output
└── README.md         # Project documentation
```

[⬆ Back to Navigation](#-quick-navigation)


---

# 🔄 PROJECT WORKFLOW

```text
+------+--------------------+------------------------------+
| Step | Activity           | Description                  |
+------+--------------------+------------------------------+
|  01  | Database Creation  | Create data_digger           |
|  02  | Table Creation     | Create four tables           |
|  03  | Data Insertion     | Insert sample records        |
|  04  | Data Retrieval     | Retrieve records             |
|  05  | Data Modification  | Update records               |
|  06  | Data Deletion      | Delete selected records      |
|  07  | Data Filtering     | Apply WHERE and BETWEEN     |
|  08  | Data Sorting       | Apply ORDER BY               |
|  09  | Data Analysis      | Use aggregate functions      |
|  10  | Result Review      | Verify SQL outputs           |
+------+--------------------+------------------------------+
```

[⬆ Back to Navigation](#-quick-navigation)

---

# 💻 TECHNOLOGY STACK

```text
+------------+--------------------------+
| Technology | Purpose                  |
+------------+--------------------------+
| MySQL      | Database Management      |
| SQL        | Query Language           |
| VS Code    | Development Environment  |
+------------+--------------------------+
```

[⬆ Back to Navigation](#-quick-navigation)

---

# 🎓 LEARNING OUTCOMES

- Relational Database Management
- Database Design
- Primary Key & Foreign Key
- CRUD Operations
- SQL Filtering & Sorting
- Aggregate Functions
- Grouped Data Analysis
- Date-Based Queries
- Revenue Calculations
- Product Analysis

[⬆ Back to Navigation](#-quick-navigation)

---

# ✨ PROJECT HIGHLIGHTS

- Structured relational database.
- Four interconnected database tables.
- Customer and order management.
- Product and stock management.
- Practical CRUD operations.
- SQL-based data analytics.
- Revenue and product analysis.
- MySQL query development.

[⬆ Back to Navigation](#-quick-navigation)

---

                                                🚀 DATA DIGGER

                                    Explore Data • Analyze Results • Discover Insights

[⬆ Back to Top](#)