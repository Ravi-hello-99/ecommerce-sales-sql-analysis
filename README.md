# 🛒 E-Commerce Sales Data Analysis — MS SQL Server

## 📌 Project Overview
End-to-end business data analysis performed on a realistic e-commerce sales dataset using **Microsoft SQL Server (T-SQL)**. This project extracts actionable business insights across revenue, products, regions, customers, and logistics.

---

## 🛠️ Tools & Technologies
- **Database:** Microsoft SQL Server 17.0
- **IDE:** SQL Server Management Studio (SSMS)
- **Language:** T-SQL (Transact-SQL)
- **Dataset:** Realistic E-Commerce Sales Data (1,000 records, CSV)

---

## 📂 Dataset Columns
| Column | Description |
|--------|-------------|
| Customer_ID | Unique customer identifier |
| Gender | Male / Female |
| Age | Customer age |
| Region | North / South / East / West |
| Product_Name | Product ordered |
| Category | Electronics / Wearables / Accessories |
| Unit_Price | Price per unit |
| Quantity | Units ordered |
| Total_Price | Total order value |
| Shipping_Fee | Shipping cost |
| Shipping_Status | Delivered / In Transit / Returned |
| Order_Date | Date of order |

---

## 📊 Analysis Performed (10 Queries)

| # | Analysis | Key Finding |
|---|----------|-------------|
| 1 | Business Overview | ₹13,46,600 revenue from 1,000 orders |
| 2 | Revenue by Category | Electronics = 89% of revenue |
| 3 | Top 5 Products | Laptop is #1 at ₹6,96,000 |
| 4 | Monthly Revenue Trend | Jan 2023 peak at ₹1,41,360 |
| 5 | Revenue by Region | All 4 regions evenly distributed |
| 6 | Shipping Status | 30.8% return rate — critical issue |
| 7 | Revenue by Gender | Male 53.1% vs Female 46.9% |
| 8 | Age Group Analysis | Above 50 is highest-value segment |
| 9 | Data Quality Check | 100 NULLs in Age column only |
| 10 | High Value Orders | 331 orders above average value |

---

## 🔍 Key Business Insights
- 📦 **Electronics dominates** — 89% of total revenue
- 💻 **Laptop** is single highest revenue product (52% of total)
- 🔄 **30.8% return rate** is a critical operational concern
- 👴 **Customers above 50** are the most valuable demographic
- 🌍 **All 4 regions** show balanced revenue — healthy market spread
- 🧹 **Data is mostly clean** — only Age has 100 NULL values

---

## 💡 SQL Techniques Used
- Aggregate functions: `COUNT()`, `SUM()`, `AVG()`, `ROUND()`
- `GROUP BY`, `ORDER BY`, `TOP N`
- `FORMAT()` for date-based grouping
- `CASE WHEN` for age group segmentation
- Subqueries for average-based filtering
- `NULL` handling with `IS NOT NULL` and `CASE WHEN IS NULL`

---

## 📁 Files in this Repository
- `ecommerce_analysis_queries.sql` — All 10 SQL queries
- `README.md` — Project documentation
- `Ecommerce_SQL_Project_Report_Ravichandra.docx` — Full analysis report

---

## 👤 Author
**Ravichandra Y**  
📧 raviyalagod045@gmail.com  
📍 Bangalore, India
