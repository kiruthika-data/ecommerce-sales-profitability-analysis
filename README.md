# E-Commerce Sales & Profitability Analysis

## Project Overview
This project analyses e-commerce sales data to understand sales performance, profitability, customer segments, regional performance, product performance, and shipping efficiency.

The objective is to identify business trends and provide data-driven insights that can support better business decisions.

## Tools & Technologies
- Python – Data cleaning, analysis and visualisation
- Pandas – Data manipulation
- Matplotlib – Data visualisation
- PostgreSQL – Database management
- SQL – Business data analysis
- Power BI – Interactive dashboard development
- Excel – Dataset inspection

## Dataset
- Dataset: Sample Superstore
- Records: 9,994
- Columns: 21
- Format: CSV

The dataset contains order, customer, product, sales, profit, discount, region and shipping information.

## Project Structure

```text
Ecommerce_Sales_Analysis/
│
├── data/
│   └── Sample - Superstore.csv
│
├── notebooks/
│   ├── Ecommerce_Sales_Analysis.ipynb
│   ├── ecommerce_sales_processed.csv
│   └── average_profit_by_discount.png
│
├── ecommerce_sales_analysis_queries.sql
├── Ecommerce_Sales_Dashboard.pbix
└── README.md
```

## Project Workflow

### 1. Data Cleaning & Preparation
- Loaded the dataset using Pandas.
- Checked missing values and duplicate records.
- Converted order and shipping dates into datetime format.
- Created additional columns for order year, month, month name and shipping days.

### 2. Exploratory Data Analysis
- Analysed sales and profit by category.
- Examined monthly sales trends.
- Compared category and sub-category profitability.
- Analysed discount levels and their relationship with profit.
- Evaluated shipping duration by shipping mode.

### 3. SQL Analysis
Used PostgreSQL to perform business-focused analysis, including:
- Sales and profit by category.
- Monthly sales trends.
- Regional sales and profitability.
- Top-selling products.
- Customer segment performance.
- Sales and profit by state.
- Profit margin analysis.
- Top profitable products.
- Monthly sales growth.
- Shipping mode performance.

### 4. Power BI Dashboard
Developed a two-page interactive dashboard.

**Page 1 – Sales Insights**
- Total Sales
- Total Orders
- Total Profit
- Profit Margin
- Monthly Sales Trend
- Sales by Category
- Profit by Sub-Category
- Regional Sales Performance
- Sales by Customer Segment

**Page 2 – Performance Overview**
- Sales by Region
- Average Shipping Days by Ship Mode
- Profit Margin by Region
- Sales vs Profit by Customer Segment
- Top 10 Products by Sales
- Top 10 Products by Profit

Interactive year, category and shipping mode filters are included where applicable.

## Key Business Insights

- Technology generated the highest sales and profit among the three categories.
- Furniture had the lowest profit margin at approximately 2.49%.
- Tables, Bookcases and Supplies recorded negative total profit.
- The West region recorded the highest overall sales.
- Consumer customers contributed the highest sales among the three customer segments.
- Higher discount levels showed negative aggregate profitability in some discount groups.

## Conclusion

This project demonstrates an end-to-end data analytics workflow, from data preparation and exploratory analysis to SQL querying and interactive dashboard development.

It helped develop practical skills in Python, SQL, PostgreSQL, data visualisation and Power BI while translating raw business data into actionable insights.

## Dashboard Screenshots

### Page 1 – Sales Insights
![Sales Insights](page1_sales_insights.png)

### Page 2 – Performance Overview
![Performance Overview](page2_performance_overview.png)
