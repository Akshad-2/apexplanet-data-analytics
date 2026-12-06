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

## Author

Akshad Ganvir

GitHub: https://github.com/Akshad-2
