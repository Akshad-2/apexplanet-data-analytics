# ApexPlanet Data Analytics Internship

## Project Overview

This repository contains my work for the ApexPlanet 30-Day Data Analytics Internship. The project focuses on data cleaning, exploratory data analysis (EDA), statistical summaries and data visualization using Python.

## Task 1: Foundation and Exploratory Data Analysis

**Status: GitHub analysis deliverables completed**

### 1. Environment Setup

- Python
- Jupyter Notebook
- GitHub

### 2. Python Libraries Used

- Pandas
- Matplotlib
- Seaborn

### 3. Dataset

**Dataset Name:** Superstore Sales Dataset

**Original Dataset:** `data/superstore.csv`

- Original records: 9,994
- Number of columns: 13

### 4. Data Cleaning

The following operations were performed:

- Loaded the dataset into a Pandas DataFrame.
- Checked missing values.
- Identified and removed 17 duplicate rows.
- Corrected data types of categorical columns.
- Converted Postal Code into a text data type.
- Detected outliers using the IQR method.
- Inspected extreme values and retained plausible business transactions.
- Saved the cleaned dataset separately.

**Final cleaned dataset:**
- Records: 9,977
- Columns: 13
- Missing values: 0
- Remaining duplicate rows: 0

**Cleaned file:** `data/superstore_cleaned.csv`

### 5. Exploratory Data Analysis (EDA)

The following analysis was performed:

- Dataset information and statistical summary.
- Histograms and boxplots.
- Categorical bar charts.
- Correlation heatmap.
- Five key business insights.

A date-based line chart was not applicable because the selected dataset version does not contain a date column.

### 6. Key Findings

- Average sales: $230.15.
- Average profit: $28.69.
- Consumer segment had the highest record count.
- Office Supplies was the most frequently occurring product category.
- Sales and Profit correlation: 0.479.
- Discount and Profit correlation: -0.220.

### 7. Project Structure

```text
apexplanet-data-analytics/
│
├── data/
│   ├── superstore.csv
│   └── superstore_cleaned.csv
│
├── notebooks/
│   └── Task_1_Data_Cleaning.ipynb
│
├── scripts/
├── reports/
├── dashboards/
└── README.md
```

### 8. Project Deliverables

- Cleaned Superstore dataset.
- Jupyter Notebook containing data cleaning and EDA.
- Statistical summaries and visualizations.
- Five documented business insights.

## Task 2: SQL for Data Extraction

**Status: GitHub task deliverables uploaded**

### 1. Database Setup
- Database: SQLite
- Database file: `data/superstore.db`
- Table name: `superstore`
- Records imported: 9,977
- Database connection: SQLAlchemy

### 2. SQL Fundamentals
Practised:
- SELECT
- WHERE
- ORDER BY
- LIMIT
- GROUP BY
- HAVING
- INNER JOIN

### 3. Advanced SQL
Implemented:
- Subqueries
- Common Table Expressions (CTEs)
- ROW_NUMBER()
- RANK()
- LAG()
- LEAD()
- SQL Views

### 4. Python and SQL Integration
- Connected Python to SQLite using SQLAlchemy.
- Executed SQL queries using pandas.read_sql().
- Created a reusable database utility script.
- Retrieved and analysed database records using Python.

### 5. Business Questions
Created SQL queries to analyse:
- Overall sales and profit.
- Top-selling sub-categories.
- Category performance.
- Regional performance.
- Customer segment performance.
- Top-performing states.
- Shipping mode performance.
- Loss-making sub-categories.
- Discount and profitability relationships.
- Top-performing cities.

**Dataset limitation:** The selected dataset does not contain Order Date, Customer ID or individual Product Name columns. Business questions were therefore adapted to the available fields.

### 6. Task 2 Deliverables
- `data/superstore.db`
- `task2_queries.sql`
- `scripts/db_utils.py`
- `notebooks/Task_2_SQL_Analysis.ipynb`

## Task 3: Data Visualization & Dashboard Development

### 1. Project Overview

Task 3 focuses on transforming the cleaned Superstore Sales dataset into meaningful visual insights using Python visualization libraries and Microsoft Power BI.

The objective was to explore sales and profitability patterns, create interactive visualizations, and develop an executive dashboard to support data-driven business analysis.

### 2. Tools and Technologies

- Python
- Pandas
- NumPy
- Matplotlib
- Seaborn
- Plotly
- Microsoft Power BI
- Jupyter Notebook

### 3. Dataset

- Dataset: Superstore Sales
- Source file: `data/superstore_cleaned.csv`
- Total records: 9,977
- Total columns: 13
- Missing values: 0

The dataset includes sales, profit, quantity, discount, category, sub-category, region, segment, state and shipping information.

**Dataset limitation:** The selected dataset does not contain an Order Date, Order ID, Customer ID or individual Product Name column. Therefore, time-series trends, unique order counts and customer-level analysis were not included.

### 4. Python Data Visualizations

Created 10 visualizations using three Python visualization libraries.

**Matplotlib:**
- Sales by Category
- Profit by Region
- Sales vs Profit
- Sales Distribution

**Seaborn:**
- Correlation Heatmap
- Sales Distribution by Category (Boxplot)
- Pairplot

**Plotly:**
- Interactive Sales by Category
- Interactive Profit by Region
- Interactive Sales vs Profit

### 5. Power BI Executive Dashboard

Developed an interactive Superstore Sales Executive Dashboard using Microsoft Power BI.

**Key Performance Indicators (KPIs):**
- Total Sales
- Total Profit
- Total Quantity
- Profit Margin
- Total Records

**Dashboard visualizations:**
- Sales by Category
- Profit by Region
- Sales by Sub-Category
- Profit by Segment
- Sales vs Profit
- Sales by State

**Interactive filters:**
- Region
- Category
- Segment
- Ship Mode

### 6. Project Deliverables

- `notebooks/Task_3_Data_Visualization.ipynb`
- `dashboards/PowerBI_Dashboard.pbix`
- `dashboards/Dashboard_Screenshot.png`
- Python visualization PNG files
- Interactive Plotly HTML files

### 7. Learning Outcomes

- Practised data visualization using Matplotlib and Seaborn.
- Developed interactive charts using Plotly.
- Learned to create KPI measures in Power BI using DAX.
- Designed an interactive executive dashboard.
- Improved the ability to communicate business information through visual analytics.

### Dashboard Preview

![Superstore Sales Power BI Dashboard](dashboards/Dashboard_Screenshot.png)

[Download Power BI Dashboard](dashboards/PowerBI_dashboard.pbix)
  
## Author

Akshad Ganvir

GitHub: https://github.com/Akshad-2
