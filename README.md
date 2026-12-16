# How well is Norvale Sales doing in 2024/2025? 
Where does Norvale's money come from, and where should it focus next? Answered 6 business questions about two years of car sales using SQL.

## Goal
Understand where sales revenue comes from and identify opportunities for stock and staffing decisions.

## Data and tools
SQLite and DB Browser for SQLite; aggregate functions, GROUP BY, CASE, date functions and data cleaning. The Sales table contains 1,530 transactions from 1 January 2024 to 28 December 2025, covering four regions and eight models. No missing purchase prices or leading/trailing region spaces were found. The analysis uses a separate working table, leaving Sales unchanged. The source database is not included; use your authorised local copy to reproduce the queries. Charts and tables were generated with Python from executed SQLite queries.

## Findings

### 1. Overall performance
Norvale sold 1,530 cars for £45,160,390, with an average sale price of £29,516.59 and average discount of 5.2%. These provide benchmarks for future performance.

![Overall performance](images/q1.png)

### 2. Revenue by region
North led with £12,391,420, about £2.86 million ahead of South West & Wales. Investigate differences in stock, demand and sales practices.

![Revenue by region](images/q2.png)

### 3. Monthly revenue
March and September together generated £13,872,160 across both years (30.7% of total revenue). Plan capacity around these recurring peaks; number plate changes are a possible explanation, not a proven cause.

![Monthly revenue](images/q3.png)

![Monthly revenue chart](images/monthly_revenue.png)

### 4. Top five models
Terra led revenue at £8,431,400 from 264 sales. Consider prioritising its availability while checking margins.

![Top five models](images/q4.png)

### 5. Price groups
Mid-range cars (£25,000 to under £35,000) led with 712 sales and £21,875,270 in revenue. Maintain strong availability in this segment.

![Price groups](images/q5.png)

### 6. Day of week
Tuesday led revenue at £6,794,020, while Wednesday led volume with 233 cars. Use both measures when reviewing staffing.

![Day of week](images/q6.png)

## Recommendations
- Plan stock and marketing ahead of March and September peaks.
- Maintain mid-range and Terra availability, checking profitability before expanding stock.
- Investigate regional performance gaps and review staffing using revenue and sales volume.

## SQL queries
[View the SQL analysis](norvale_analysis.sql). Run the script on a local copy of the database containing the Sales table.
