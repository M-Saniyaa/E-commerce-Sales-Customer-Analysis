# E-commerce Sales & Customer Analysis Using SQL

## 1. Project Overview

This project explores an e-commerce business dataset using PostgreSQL to analyse sales performance, customer behaviour, product performance, profitability, and purchasing patterns.

The objective is to use SQL to answer practical business questions, identify meaningful patterns, and translate query results into actionable business insights.

**Note:** The dataset is synthetic and is used for SQL practice and portfolio demonstration. The findings should not be interpreted as verified real-world business outcomes.

---

## 2. Business Objectives

- Evaluate overall sales and revenue performance.
- Analyse revenue across countries and product categories.
- Understand payment methods and discount patterns.
- Estimate product-level profitability and gross profit margins.
- Identify monthly sales trends.
- Evaluate sales performance across devices and traffic sources.
- Analyse customer retention and spending behaviour.
- Understand customer feedback through product reviews.

---

## 3. Dataset Description

**Dataset:** [E-commerce Transactions + Clickstream](https://www.kaggle.com/datasets/wafaaelhusseini/e-commerce-transactions-clickstream)

The dataset contains seven relational tables:

| Table | Records |
|---|---:|
| customers | 20,000 |
| events | 760,958 |
| order_items | 59,163 |
| orders | 33,580 |
| products | 1,197 |
| reviews | 10,780 |
| sessions | 120,000 |
| **Total** | **1,005,678** |

---

## 4. Tools & Technologies

- PostgreSQL 18
- SQL
- Visual Studio Code
- SQLTools Extension

---

## 5. Database Structure

The project uses seven relational tables:

- `customers`
- `orders`
- `order_items`
- `products`
- `reviews`
- `sessions`
- `events`

Primary and foreign key relationships were used to connect relevant tables and perform relational analysis.

---

## 6. SQL Business Questions

The project addresses 12 business questions using SQL.

### Q1. Overall Business Performance

- How many orders were placed?
- How many unique customers made purchases?
- What were the total revenue and average order value?
- What was the date range of the available orders?

### Q2. Country Revenue Analysis

- Which countries generated the highest revenue?
- How many orders and unique customers did each country have?
- How did average order value vary across countries?

### Q3. Product Category Performance

- Which product categories generated the highest revenue?
- Which categories sold the most units?
- How many unique products were sold in each category?

### Q4. Payment Method Analysis

- Which payment methods were used most frequently?
- How much revenue did each payment method generate?
- What percentage of total orders came from each payment method?

### Q5. Discount Analysis

- How were orders distributed across discount percentages?
- How did average order value vary with discounts?
- Which discount levels generated the highest revenue?

### Q6. Profitability & Gross Profit Margin

- What was the estimated gross profit for each discount level?
- How did gross profit margins vary across discount groups?
- How did discounts relate to estimated profitability?

### Q7. Monthly Revenue Trends

- How did revenue and order volume change over time?
- Which month generated the highest revenue?
- Which month generated the lowest revenue?

### Q8. Sales by Device & Traffic Source

- Which device and traffic source combinations generated the most orders?
- Which combinations generated the highest revenue?
- How did average order value vary across these combinations?

### Q9. Customer Retention Analysis

- How many customers made only one purchase?
- How many customers made repeat purchases?
- What percentage of customers were repeat customers?

### Q10. Customer Revenue Analysis

- Which customers generated the highest total revenue?
- How many orders did each customer place?
- What was the average order value for each customer?

### Q11. Customer Spending Segmentation

- How can customers be classified based on their total spending?
- How many customers belong to each spending segment?
- What percentage of customers fall into each segment?

### Q12. Product Review Analysis

- Which product categories received the highest average ratings?
- Which categories received the most reviews?
- Which categories had the lowest average ratings?

---

## 7. SQL Queries & Analysis

The following screenshots demonstrate the SQL queries used to answer the 12 business questions.

### Q1 – Overall Business Performance

![Q1 SQL Query](images/q1_overall_business_performance.png)

### Q2 – Country Revenue Analysis

![Q2 SQL Query](images/q2_country_revenue_analysis.png)

### Q3 – Product Category Performance

![Q3 SQL Query](images/q3_product_category_performance.png)

### Q4 – Payment Method Analysis

![Q4 SQL Query](images/q4_payment_method_analysis.png)

### Q5 – Discount Analysis

![Q5 SQL Query](images/q5_discount_analysis.png)

### Q6 – Profitability & Gross Profit Margin

![Q6 SQL Query](images/q6_profitability_analysis.png)

### Q7 – Monthly Revenue Trends

![Q7 SQL Query](images/q7_monthly_revenue_trends.png)

### Q8 – Sales by Device & Traffic Source

![Q8 SQL Query](images/q8_device_traffic_analysis.png)

### Q9 – Customer Retention Analysis

![Q9 SQL Query](images/q9_customer_retention.png)

### Q10 – Customer Revenue Analysis

![Q10 SQL Query](images/q10_customer_revenue.png)

### Q11 – Customer Spending Segmentation

![Q11 SQL Query](images/q11_customer_segmentation.png)

### Q12 – Product Review Analysis

![Q12 SQL Query](images/q12_product_review_analysis.png)

All 12 complete SQL queries are available in **`ecommerce_analysis.sql`**.

---

## 8. Key Business Insights & Recommendations

### 1. Overall Business Performance

- Analysed 33,580 orders from 16,268 unique customers.
- Generated total revenue of approximately **$4.49 million**.
- Average order value was **$133.81**.

**Recommendation:** Monitor revenue, order volume, and average order value together to evaluate business performance.

### 2. Product Category Performance

- Home & Kitchen generated the highest revenue at approximately **$840,736.82**.
- Books generated the lowest revenue at approximately **$383,450.80**.
- Books recorded the highest unit sales, while Electronics recorded the lowest.

**Recommendation:** Evaluate category-level pricing, demand, and profitability before making inventory or promotional decisions.

### 3. Discount & Profitability Analysis

- Estimated gross profit margin declined across the observed discount groups.
- The 0% discount group recorded a margin of **35.53%**.
- The 20% discount group recorded a margin of **19.43%**.

**Recommendation:** Use targeted promotions and monitor gross profit margins instead of relying on broad discounts.

### 4. Monthly Revenue Trends

- July 2021 recorded the highest monthly revenue at **$76,474.39**.
- February 2023 recorded the lowest monthly revenue at **$52,539.32**.
- The highest-revenue month had 514 orders, compared with 422 in the lowest-revenue month.

**Recommendation:** Investigate changes in order volume and other business factors to understand monthly revenue fluctuations.

### 5. Device & Traffic Source Analysis

- Mobile + Organic generated approximately **$817,941.40** in revenue.
- Organic traffic generated approximately $1.50 million in overall revenue.

**Recommendation:** Continue monitoring organic traffic performance and improve the mobile shopping experience.

### 6. Customer Retention

- **61.75%** of unique customers made repeat purchases.
- 10,045 customers placed more than one order.
- 6,223 customers placed only one order.

**Recommendation:** Develop customer retention strategies, personalised campaigns, and loyalty initiatives to encourage repeat purchases.

### 7. Customer Spending Segmentation

- Low-spending customers represented **63.17%** of the customer base.
- Medium-spending customers represented **24.21%**.
- High-spending customers represented **12.61%**.

**Recommendation:** Use different engagement strategies for each segment, such as personalised recommendations, cross-selling, and exclusive loyalty rewards.

*Note: The spending thresholds used for segmentation are exercise-defined categories.*

### 8. Product Review Analysis

- Beauty recorded the highest average rating at **3.97**.
- Electronics recorded the lowest average rating at **3.87**.
- Books received the highest number of reviews.

**Recommendation:** Monitor customer feedback across categories and investigate recurring product-quality concerns.

---

## 9. Project Limitations

- The dataset is synthetic, so the findings do not represent verified real-world business performance.
- Customer spending segments use exercise-defined thresholds.
- Estimated gross profit accounts for product costs but excludes other operating expenses such as shipping, marketing, payroll, and taxes.
- Discount-group comparisons show associations and do not establish that discounts caused changes in profitability.
- Revenue alone does not establish the profitability of a marketing channel.

---

## 10. SQL Concepts Practised

- SELECT, WHERE, ORDER BY
- Aggregate functions: COUNT, SUM, AVG, MIN, MAX
- GROUP BY and HAVING
- INNER JOIN and relational table analysis
- Subqueries
- CASE statements
- DISTINCT and NULL handling
- Date and time functions
- FILTER clause
- Percentage calculations
- Revenue and gross profit calculations

---

## 11. Repository Structure

```text
E-commerce-Sales-Customer-Analysis/
│
├── README.md
├── schema.sql
├── ecommerce_analysis.sql
│
└── images/
    ├── q1_overall_business_performance.png
    ├── q2_country_revenue_analysis.png
    ├── q3_product_category_performance.png
    ├── q4_payment_method_analysis.png
    ├── q5_discount_analysis.png
    ├── q6_profitability_analysis.png
    ├── q7_monthly_revenue_trends.png
    ├── q8_device_traffic_analysis.png
    ├── q9_customer_retention.png
    ├── q10_customer_revenue.png
    ├── q11_customer_segmentation.png
    └── q12_product_review_analysis.png
```
---
   
## Conclusion

This project provided an opportunity to apply PostgreSQL and SQL concepts to analyze an e-commerce business across sales performance, product categories, customer behavior, payment methods, discounts, profitability, and customer reviews.

Through 12 business-focused SQL questions, I explored key performance metrics, identified customer spending patterns, evaluated product performance, and derived actionable business insights.

The project strengthened my practical understanding of SQL, particularly data aggregation, joins, subqueries, conditional logic, date functions, and data analysis.

Overall, this project demonstrates how SQL can be used to transform raw transactional data into meaningful business insights and support data-driven decision-making.

**Note:** This analysis uses a synthetic dataset and is intended for learning and portfolio demonstration purposes.