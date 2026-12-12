# 🛒 E-Commerce Database Management & SQL Analysis

## 📌 Project Overview

This project focuses on designing and managing an E-Commerce relational database using MySQL. It includes database creation, table relationships, constraints, and SQL queries to explore customer, product, order, payment, and review data.

## 🛠️ Tools & Technologies

- MySQL
- MySQL Workbench
- SQL
- EER Diagram

## 🗄️ Database Structure

## 🏗️ Entity Relationship Diagram (ERD)

The following diagram represents the database structure and relationships between the six tables.

![E-Commerce Database ER Diagram](ecommerce_erd.png)

The database consists of six relational tables:

1. **Customers** – Stores customer information.
2. **Products** – Stores product details, prices, and stock quantities.
3. **Orders** – Contains customer order information.
4. **Order_Items** – Stores individual products associated with orders.
5. **Payments** – Contains payment details.
6. **Product_Reviews** – Stores customer product reviews and ratings.

## 🔑 Database Concepts

- Primary Keys and Foreign Keys
- NOT NULL and UNIQUE Constraints
- CHECK Constraints
- Table Relationships
- Relational Database Design

## 📊 SQL Concepts Practiced

- SELECT, DISTINCT, WHERE
- Filtering and Sorting
- Aliases and Calculations
- Aggregate Functions (COUNT, SUM, AVG, MIN, MAX)
- GROUP BY and HAVING
- INNER JOIN, LEFT JOIN, RIGHT JOIN
- SELF JOIN
- Subqueries
- EXISTS and NOT EXISTS
- UNION and UNION ALL
- INTERSECT and EXCEPT

## 📂 Project Files

- 📄 [Database SQL File](./ecommerce_database.sql)
- 📄 [SQL Queries File](./sql_queries.sql)
- 🗂️ [EER Diagram Model](./ecommerce_erd.mwb)
- 🖼️ [EER Diagram Image](./ecommerce_erd.png)
- 📊 [Business Analysis SQL](./business_analysis.sql) – Business-focused queries for sales, customers, products, payments, and reviews.

## ⚙️ How to Run

1. Open MySQL Workbench.
2. Open `ecommerce_database.sql`.
3. Execute the script to create the database and populate the tables.
4. Open `sql_queries.sql`.
5. Execute the queries to explore the database.

## 🎯 Learning Outcomes

- Understanding relational database design.
- Creating tables with appropriate constraints.
- Working with multiple related tables.
- Writing SQL queries using joins, aggregations, and subqueries.
- Practicing advanced SQL set operations.
