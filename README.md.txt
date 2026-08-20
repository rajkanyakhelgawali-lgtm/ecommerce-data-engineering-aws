# E-Commerce Sales & Operations Data Engineering Project

An end-to-end data engineering and business intelligence project that processes e-commerce data using AWS, MySQL, SQL, and Power BI.

The project takes raw CSV data through cloud storage, database loading, SQL-based cleaning and transformation, and finally presents the results through an interactive Power BI dashboard.

---

## Project Overview

The goal of this project was to build a complete cloud-based data pipeline for an e-commerce dataset and turn raw transactional data into useful business insights.

The project covers:

- Cloud-based data storage using Amazon S3
- Compute environment using Amazon EC2
- Relational database using Amazon RDS MySQL
- SQL-based data cleaning and transformation
- Business-focused SQL views
- Power BI dashboard development
- Analysis of revenue, orders, payments, and delivery performance

---

## Project Architecture

The overall data flow is:

**CSV Dataset → Amazon S3 → Amazon EC2 → Amazon RDS MySQL → SQL Cleaning & ETL → Business Views → Power BI**

![AWS Data Pipeline](Screenshots/03_AWS_Data_Pipeline.png)

---

## Technologies Used

| Technology | Purpose |
|---|---|
| Amazon S3 | Cloud storage for raw CSV files |
| Amazon EC2 | Cloud compute environment and MySQL client |
| Amazon RDS | Managed MySQL database |
| MySQL | Data storage, cleaning, transformation and analysis |
| SQL | ETL and creation of business views |
| Power BI | Dashboard and business visualization |
| GitHub | Project documentation and version control |

---

## Dataset

The project uses an e-commerce dataset containing information related to:

- Customers
- Orders
- Order items
- Payments
- Products

The main tables used in the database are:

- `customers`
- `orders`
- `order_items`
- `payments`
- `products`

---

## Data Engineering Pipeline

### 1. Data Storage

The raw CSV files were uploaded to **Amazon S3** to provide centralized cloud storage.

### 2. Cloud Compute

An **Amazon EC2** instance was used as the cloud environment for working with the database and executing SQL operations.

### 3. Database

The data was loaded into **Amazon RDS MySQL**.

The main database used for the project was:

`ecommerce_db`

### 4. Data Cleaning

SQL was used to validate and clean the data before analysis.

Examples include:

- Checking payment installment values
- Removing invalid payment records from the analytical view
- Checking product dimensions
- Creating cleaned product and payment views

### 5. Business Views

After cleaning, SQL business views were created to prepare the data for Power BI.

These views include:

- `vm_monthly_revenue`
- `vm_revenue_by_category`
- `vm_revenue_by_state`
- `vm_payment_analysis`
- `vm_delivery_analysis`
- `vm_products_cleaned`
- `vm_payments_cleaned`

### 6. Power BI

Power BI was connected to the RDS MySQL database and used to build the final sales and operations dashboard.

---

## Power BI Dashboard

The dashboard provides a high-level view of e-commerce sales and delivery performance.

### Key Metrics

- Total Revenue
- Total Orders
- Average Order Value
- Shipping Revenue

### Business Analysis

The dashboard includes:

- Monthly Revenue
- Revenue by Product Category
- Revenue by Customer State
- Payment Method Distribution
- Delivery Performance
- Distribution by Delivery Days

![Final Dashboard](Screenshots/01_Final_Dashboard.png)

---

## AWS Infrastructure

The project used AWS networking and infrastructure components to support the database environment.

![AWS Infrastructure](Screenshots/02_AWS_Infrastructure.png)

---

## SQL Documentation

The SQL work is organized into separate files according to the stages of the project:

```text
SQL/
├── 01_create_tables.sql
├── 02_load_data.sql
├── 03_data_cleaning.sql
└── 04_business_views.sql


Project Structure
Ecommerce_Data_Engineering_Project/
│
├── PowerBI/
│   └── e-commerce-Dashboard.pbix
│
├── Screenshots/
│   ├── 01_Final_Dashboard.png
│   ├── 02_AWS_Infrastructure.png
│   ├── 03_AWS_Data_Pipeline.png
│   └── 04_SQL_Business_Views.png
│
├── SQL/
│   ├── 01_create_tables.sql
│   ├── 02_load_data.sql
│   ├── 03_data_cleaning.sql
│   └── 04_business_views.sql
│
└── README.md


Key Insights

The dashboard was designed to answer practical business questions such as:

How is revenue changing over time?
Which product categories generate the most revenue?
Which customer states generate the most revenue?
Which payment methods are most commonly used?
How many orders are delivered on time or late?
How long do orders typically take to reach customers?

The dashboard showed 82,578 on-time deliveries and 6,738 late deliveries in the delivery analysis.

What I Learned

This project helped me understand how different parts of a modern data pipeline work together.

Key areas covered:

Working with AWS cloud services
Using S3 for cloud storage
Working with EC2
Connecting EC2 to Amazon RDS
Managing a MySQL database in RDS
Writing SQL for data cleaning and transformation
Creating analytical/business views
Connecting Power BI to a cloud database
Building a business-focused dashboard

Future Improvements

Some possible improvements for a future version include:

Automating the data ingestion process
Adding scheduled ETL jobs
Introducing a dedicated data warehouse
Adding more advanced data quality checks
Creating additional Power BI pages for deeper analysis
Adding automated dashboard refresh
Implementing a proper date dimension for advanced time-based analysis

## Author

**Rajkanya Khelgawali**

E-Commerce Data Engineering & Business Intelligence Project