# 📦 Inventory Demand & Supply Analysis — SQL + Power BI

An end-to-end data analysis project that combines **SQL Server** and **Power BI** to analyse inventory demand and supply gaps across 20 products. Raw data from two CSV files was loaded into SQL Server, cleaned and joined using SQL queries, and then connected directly to Power BI for reporting.

---

## 📌 Project Overview

The goal of this project is to analyse inventory performance — specifically understanding the gap between product **availability (supply)** and **demand** across different products and time periods.

Key questions answered:
- Which products have the highest demand vs availability gap?
- How does demand and availability trend over time?
- What is the stock shortfall per product?
- Which products are at risk of stockout (availability = 0)?
- How does unit price relate to demand patterns?

---

## 🗂️ Repository Structure

```
📁 dataset/
│   (excluded — see note below)
📁 powerbi_file/
│   └── sql_powerbi_project.pbix     ← Power BI report file
📁 sqlserver_file/
│   └── SQLQuery.sql                 ← All SQL queries used in the project
📄 README.md
📄 LICENSE
```

> ⚠️ **Note:** The raw dataset (`dataset/`) is excluded from this repository to protect data privacy.

---

## 🗃️ Data Sources

| File | Description |
|---|---|
| `Products.csv` | 20 products with Product ID, Product Name, and Unit Price ($) |
| `Test_Environment_Inventory_Dataset.csv` | 99 records with Order Date, Product ID, Availability, and Demand |

---

## 🛠️ Tools & Technologies

| Tool | Purpose |
|---|---|
| **SQL Server Management Studio (SSMS)** | Database creation, data loading, querying, and joining tables |
| **SQL (T-SQL)** | Data exploration, JOIN operations, and creating the final analysis table |
| **Power BI Desktop** | Connected directly to SQL Server, data transformation and report building |
| **Power Query (M)** | Data type fixes and transformations after SQL connection |

---

## ⚙️ Implementation Steps

1. **Data Loading** — Imported `Products.csv` and `Inventory Dataset.csv` into SQL Server as two separate tables under the `test_env` database.
2. **Data Exploration** — Ran exploratory queries to check distinct values for Product ID, Order Date, Availability, and Demand.
3. **JOIN Operation** — Performed a `LEFT JOIN` between the Inventory table and the Products table on `Product_ID` to combine demand/availability data with product names and prices.
4. **Final Table Creation** — Used `SELECT INTO` to create a clean `new_table` containing: Order Date, Product ID, Availability, Demand, Product Name, and Unit Price.
5. **Power BI Connection** — Connected Power BI Desktop directly to SQL Server and loaded `new_table`.
6. **Data Transformation** — Fixed data types and cleaned columns in Power Query.
7. **Report Building** — Built visuals to analyse supply-demand gaps, product-level performance, and time-based trends.

---

## 🔑 Key SQL Queries

**Creating the database and exploring raw tables:**
```sql
create database test_env
use test_env
select * from [dbo].[Products]
select * from [dbo].[Test+Environment+Inventory+Dataset (1)]
```

**Joining both tables:**
```sql
select a.[Order_Date_DD_MM_YYYY], a.[Product_ID], a.[Availability], a.[Demand],
       b.[Product_Name], b.[Unit_Price]
from [dbo].[Test+Environment+Inventory+Dataset (1)] as a
left join [dbo].[Products] as b on a.Product_ID = b.Product_ID
```

**Creating the final clean table:**
```sql
select * into new_table from (
    select a.[Order_Date_DD_MM_YYYY], a.[Product_ID], a.[Availability], a.[Demand],
           b.[Product_Name], b.[Unit_Price]
    from [dbo].[Test+Environment+Inventory+Dataset (1)] as a
    left join [dbo].[Products] as b on a.Product_ID = b.Product_ID
) x
```

---

## 📊 Key Report Features

- **Demand vs Availability Gap** — Visual comparison of supply shortfall per product
- **Stockout Risk** — Products where availability dropped to 0
- **Product-level Analysis** — Breakdown by product name and unit price
- **Time Trends** — Demand and availability patterns over order dates
- **Top Demand Products** — Products with consistently high demand vs low supply

---

## 🚀 How to Use

1. **SQL Part:**
   - Install [SQL Server](https://www.microsoft.com/en-us/sql-server) and [SSMS](https://learn.microsoft.com/en-us/sql/ssms/download-sql-server-management-studio-ssms).
   - Import the two CSV files as tables into a database named `test_env`.
   - Run the queries in `sqlserver_file/SQLQuery.sql` in order.

2. **Power BI Part:**
   - Open `powerbi_file/sql_powerbi_project.pbix` in [Power BI Desktop](https://powerbi.microsoft.com/desktop/).
   - Update the SQL Server connection under **Transform Data → Data Source Settings** to point to your local server.

---

## 👤 Author

**R Likhith**
- GitHub: [likhithlal](https://github.com/likhithlal)

---

## 📄 License

This project is licensed under the MIT License. See [LICENSE](LICENSE) for details.
