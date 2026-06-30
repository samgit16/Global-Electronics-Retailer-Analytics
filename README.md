# 📊 Global Electronics Retailer Analytics

### End-to-End SQL Analytics Project | Exploratory Data Analysis | Advanced SQL | Business Intelligence

An end-to-end SQL analytics project that transforms raw retail transaction data into meaningful business insights using structured exploratory data analysis, advanced SQL techniques, and executive-ready reporting.

## 📖 Project Overview

Modern retailers generate thousands of transactions every day, but transactional data alone cannot support effective business decisions. Valuable insights emerge only when that data is explored, validated, analyzed, and transformed into meaningful business information.

This project presents an end-to-end SQL analytics case study based on a global electronics retailer dataset. It follows a structured analytical workflow from understanding the data and assessing its quality to exploring business performance, identifying trends, segmenting customers, and building executive ready reports.

The objective is to demonstrate how SQL can be used not only to retrieve data, but also to solve business problems by converting raw transactional records into actionable insights that support decision-making.

## 🎯 Business Objectives

The project was developed to answer key business questions that support data-driven decision-making for a global electronics retailer.

The analysis focuses on:

* Identifying the countries and product categories generating the highest revenue.
* Evaluating revenue, profit, and order performance over time.
* Measuring business growth using cumulative and year-over-year (YoY) analysis.
* Understanding how revenue is distributed across product categories.
* Segmenting customers based on purchasing behavior and spending patterns.
* Building an executive-ready customer report that consolidates financial and behavioral metrics into a single business view.

## ✨ Project Features

* End-to-end SQL analytics workflow
* Structured exploratory data analysis (EDA)
* Advanced SQL using CTEs and Window Functions
* Business-oriented KPI development
* Customer segmentation and behavioral analysis
* Executive-ready customer reporting
* Professional project documentation and business recommendations

## 🏗️ Analytical Workflow

The project follows a structured analytical workflow that transforms raw retail data into actionable business insights..

<p align="center">
  <img src="Images/10_Analytical_Workflow.png" width="900">
</p>  

## 📁 Project Structure

```text
Global-Electronics-Retail-Analytics/
│
├── 📂 Dataset
│   ├── Customers.csv
│   ├── Products.csv
│   ├── Sales.csv
│   ├── Stores.csv
│   ├── Exchange_Rates.csv
│   └── Data_Dictionary.csv
│
├── 📂 Scripts
│   ├── 00_Project_Setup.sql
│   ├── 01_Database_Exploration.sql
│   ├── ...
│   └── 13_Customer_Report.sql
│
├── 📂 Images
│   ├── Workflow Diagram
│   ├── SQL Output Snapshots
│   └── Customer Report Preview
│
├── 📂 Documentation
│   ├── Executive_Summary.md
│   └── Business_Recommendations.md
│
└── LICENSE
├── README.md      
```
## 📊 Key Analysis & Results

The following analyses summarize the most significant business insights derived throughout the project. Each result represents a key stage of the analytical workflow and demonstrates how SQL was used to transform raw transactional data into actionable business intelligence.

### 📈 Business Overview

### Key Business Metrics

<p align="left">
  <img src="Images/01_Key_Business_Metrics.png" width="430">
</p>

**Key Insight:** The business generated **$29.87M** in revenue from **26,326 orders**, serving **15,266 customers** across **8 countries**, establishing a strong foundation for business performance analysis.

---

### Revenue by Category
<p align="left">
  <img src="Images/02_Revenue_By_Category.png" width="500">
</p>


**Key Insight:** **Computers** generated the highest revenue, followed by **Home Appliances**, making these categories the primary contributors to overall business revenue.

---

### Revenue by Country
<p align="left">
  <img src="Images/03_Revenue_By_Country.png" width="430">
</p>


**Key Insight:** The **United States** emerged as the highest revenue-generating market, followed by the **United Kingdom** and **Germany**, highlighting the retailer's strongest geographic regions.



### 📈 Performance Analysis

### Annual Revenue Trend

<p align="left">
  <img src="Images/04_Annual_Revenue_Trend.png" width="430">
</p>

**Key Insight:** Revenue increased steadily from **2016 to 2019**, reaching its highest level in **2019**, before declining significantly in **2020–2021**, indicating a major shift in business performance.

---

### Cumulative Revenue

<p align="left">
  <img src="Images/05_Cumulative_Revenue.png" width="500">
</p>

**Key Insight:** The cumulative revenue trend demonstrates consistent business growth through **2019**, after which the growth rate slowed considerably due to weaker monthly revenue contributions.

---

### Revenue Performance (Year-over-Year)

<p align="left">
  <img src="Images/06_Revenue_Performance_YoY.png" width="950">
</p>

**Key Insight:** Year-over-year analysis confirms sustained revenue growth until **2019**, followed by consecutive years of decline, clearly identifying the transition from an expansion phase to a contraction phase.


### 👥 Customer Analytics

### Revenue Contribution by Category

<p align="left">
<img src="Images/07_Category_Revenue_Contribution.png" width="500">
</p>

**Key Insight:** Revenue contribution analysis shows that **Computers** account for the largest share of total revenue, demonstrating a strong dependence on a small number of high-performing product categories.

---

### Customer Segmentation

<p align="left">
<img src="Images/08_Customer_Segmentation.png" width="350">
</p>

**Key Insight:** Customers were segmented into **High Value**, **Medium Value**, and **Low Value** groups based on total spending, providing a foundation for customer-focused marketing and retention strategies.

---

### Executive Customer Report

<p align="left">
<img src="Images/09_Customer_Report.png" width="1400">
</p>

**Key Insight:** A comprehensive customer report was developed by combining customer profile, purchasing behavior, and financial metrics into a single executive-ready report, enabling stakeholders to evaluate customer value and purchasing patterns at an individual level.

## 💼 Skills Demonstrated

Throughout this project, the following analytical and technical skills were applied:

### Technical Skills

* Complex `JOIN` operations across multiple relational tables
* Common Table Expressions (CTEs) for modular and maintainable SQL
* Window Functions (`RANK()`, `LAG()`, `AVG() OVER`, `SUM() OVER`)
* Aggregate functions and business KPI calculations
* Conditional logic using `CASE` expressions
* Date and time analysis using SQL date functions

### Analytical Techniques

* Exploratory Data Analysis (EDA)
* Data Profiling & Quality Assessment
* Magnitude Analysis
* Ranking Analysis
* Change Over Time Analysis
* Cumulative Analysis
* Performance (YoY) Analysis
* Part-to-Whole Analysis
* Customer Segmentation
* Executive Customer Reporting

### Business Competencies

* Translating business questions into SQL solutions
* Designing business-oriented KPIs
* Identifying revenue and profitability drivers
* Building executive-ready analytical reports
* Converting data into actionable business insights

## 🚀 How to Run

1. Clone this repository.

```bash
git clone https://github.com/yourusername/Global-Electronics-Retailer-Analytics.git
```

2. Open the SQL scripts in **Microsoft SQL Server Management Studio (SSMS)**.

3. Run `00_Project_Setup.sql` to create the database and import the dataset.

4. Execute the remaining SQL scripts sequentially (`01` → `13`) to reproduce the complete analytical workflow.

5. Explore the screenshots, customer report, and documentation for the business insights generated throughout the project.

## 📚 Additional Documentation

This repository includes supporting documentation that complements the SQL analysis:

| Document                    | Description                                                                                            |
| --------------------------- | ------------------------------------------------------------------------------------------------------ |
| 📄 Executive Summary        | High-level summary of the business findings and analytical conclusions.                                |
| 📄 Strategic Recommendations | Strategic recommendations derived from the analytical results.                                         |
| 📄 Customer Report          | Executive-ready customer report showcasing customer value, purchasing behavior, and financial metrics. |

These documents provide additional business context beyond the SQL scripts and analytical outputs.

## 🙏 Acknowledgements

- **Dataset:** Maven Analytics – Global Electronics Retailer Dataset.
- This project was independently developed to demonstrate end-to-end SQL analytics, business analysis, and executive reporting using a real-world retail dataset.

## 🏁 Conclusion

This project demonstrates how raw transactional data can be transformed into meaningful business insights through a structured SQL analytics workflow. Starting from data exploration and profiling, the analysis progressed through exploratory data analysis, advanced SQL techniques, customer segmentation, and executive reporting to answer real business questions.

Beyond developing SQL queries, the project emphasizes analytical thinking, business problem-solving, and the ability to communicate findings in a structured and actionable manner. It reflects an end-to-end analytics approach that mirrors how data analysts convert operational data into decision-support information for stakeholders.

> **Note:** Revenue calculations in this project are based on transactions recorded in **USD**. Transactions in other currencies were excluded to ensure consistency in revenue analysis. A future enhancement would incorporate the exchange rate table to normalize all transactions into a common reporting currency.
