# Freelancer Finance Database (MySQL)

## Overview

The Freelancer Finance Database is a relational database project built using MySQL to manage freelancer clients, invoices, and invoice items. It demonstrates database design, SQL querying, reporting, and reusable views through a real-world invoice management system.

This project was inspired by my AI Freelancer Finance Assistant project and models the database required to store client information, invoices, invoice items, and business reports.

---

## Features

* Manage client information
* Store and manage invoices
* Track invoice items
* Calculate total earnings
* Track pending payments
* Generate client-wise revenue reports
* Count invoices and invoice items
* Create reusable SQL Views for reporting
* Perform business analytics using SQL queries

---

## Database Schema

The database consists of three related tables:

### Clients

Stores client information.

### Invoices

Stores invoice details and references the client who owns the invoice.

### Invoice_Items

Stores individual services/items belonging to each invoice.

### Relationships

* One Client → Many Invoices
* One Invoice → Many Invoice Items

---

## Entity Relationship Diagram

The following diagram represents the database schema and relationships between the tables.

![ER Diagram](Screenshots/EER%20diagram.png)

## SQL Concepts Covered

### Data Definition Language (DDL)

* CREATE TABLE
* ALTER TABLE
* DROP TABLE
* TRUNCATE TABLE

### Data Manipulation Language (DML)

* INSERT
* UPDATE
* DELETE

### Data Query Language (DQL)

* SELECT
* WHERE
* ORDER BY
* LIMIT

### SQL Concepts

* Aggregate Functions
* GROUP BY
* HAVING
* INNER JOIN
* LEFT JOIN
* Subqueries
* Views

---

## Project Structure

```
Freelancer-Finance-Database/
│
├── schema.sql
├── sample_data.sql
├── queries.sql
├── views.sql
└── README.md
```

### schema.sql

Contains the complete database schema, including tables, primary keys, and foreign key relationships.

### sample_data.sql

Contains sample records for testing the database.

### queries.sql

Contains application queries as well as business analytics queries.

### views.sql

Contains reusable SQL views for reporting and simplified data retrieval.

---

## Sample Queries

The project includes queries for:

* Viewing all invoices
* Viewing paid and pending invoices
* Highest and lowest invoice amount
* Total earnings
* Pending payments
* Invoice count
* Client-wise revenue
* Top paying clients
* Clients without invoices
* Invoice item count
* Invoices above average amount

---

## Technologies Used

* MySQL
* MySQL Workbench
* SQL

---

## Future Improvements

* Add stored procedures
* Implement triggers
* Add indexes for query optimization
* Include transactions for payment processing
* Extend analytics with monthly and yearly revenue reports

---

## Author

**Mahima Lalwani**

B.Tech Computer Science & Engineering
Jawaharlal Nehru University (JNU)

