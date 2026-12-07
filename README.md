# Telco Customer Churn Analysis

## 1. Project Overview

This project analyses customer churn within a telecommunications company to identify patterns in customer attrition, understand the factors associated with churn, and evaluate its potential financial impact on the business.

The analysis uses Excel, MySQL, and Power BI to transform raw customer data into actionable business insights. The objective is to support data-driven customer retention strategies and improve revenue sustainability.

## 2. Business Problem

Customer churn presents a significant challenge for telecommunications companies, as the loss of customers directly affects recurring revenue and long-term business growth.

Understanding which customers are more likely to leave, the characteristics associated with churn, and the revenue implications of customer attrition is essential for developing effective retention strategies.

**Key Business Question:**

What factors are associated with customer churn, and how can the business use these insights to reduce customer attrition and protect recurring revenue?

## 3. Project Objectives

- Measure the overall customer churn rate.
- Identify customer segments with higher churn rates.
- Examine the relationship between customer characteristics, service usage, and churn.
- Evaluate the monthly revenue impact of customer attrition.
- Develop actionable recommendations to improve customer retention.
- Present key findings through an interactive Power BI dashboard.

## 4. Tools & Technologies

- **Microsoft Excel:** Data exploration, analysis, and revenue-retention scenario modelling.
- **MySQL:** Data querying, aggregation, segmentation, and analytical investigation.
- **Microsoft Power BI:** Data visualisation, KPI reporting, and interactive dashboard development.

## 5. Dataset

The project uses a telecommunications customer dataset containing **7,032 customer records**

## 6. Data Cleaning & Preparation

Data preparation involved examining the dataset for inconsistencies, reviewing missing values, and ensuring that variables were suitable for analysis.

Eleven records with zero tenure and blank Total Charges were identified and excluded from the relevant analysis.

The data was subsequently prepared for analysis using Excel, MySQL, and Power BI.

## 7. Analysis Process

### Excel Analysis

Excel was used for preliminary data analysis and financial scenario modelling.

The analysis included customer churn calculations, revenue-related metrics, and scenario modelling to estimate the potential annual revenue retained under different churn-reduction assumptions.

### SQL Analysis

MySQL was used to conduct structured analytical queries and investigate customer churn patterns.

The analysis covered:

- Overall customer churn rate.
- Churn distribution across contract types.
- Customer tenure and churn segmentation.
- Churn patterns across payment methods.
- Average monthly charges among churned and retained customers.
- Revenue loss across internet service categories.

### Power BI Analysis

Power BI was used to develop an interactive dashboard presenting the project's key performance indicators and analytical findings.

The dashboard focuses on customer churn, revenue impact, and customer segmentation to support business-level interpretation and decision-making.

## 8. Key Findings

1. The overall customer churn rate was approximately **26.54%**, indicating that more than one-quarter of the analysed customer base had churned.

2. Customers who churned had higher average monthly charges (**74.20**) compared with retained customers (**61.14**).

3. Retained customers had a substantially higher average tenure (**37.7 months**) than churned customers (**18 months**).

4. Electronic check and mailed check payment methods recorded particularly high customer churn.

5. Fiber optic customers accounted for the largest monthly revenue loss among the internet service categories analysed.

## 9. Business Recommendations

1. **Prioritise early-tenure customers:** Develop targeted onboarding and engagement strategies to address the higher churn observed among customers with shorter tenures.

2. **Review pricing and service value:** Investigate whether higher monthly charges are associated with customer dissatisfaction or perceived affordability challenges.

3. **Strengthen payment experience:** Examine the customer experience associated with payment methods recording higher churn and identify opportunities to reduce payment friction.

4. **Prioritise high-impact customer segments:** Investigate churn within the fiber optic customer segment and develop targeted retention initiatives based on customer needs and revenue exposure.

5. **Monitor churn performance:** Establish regular monitoring of churn rate, customer tenure, and recurring revenue loss to identify emerging retention risks.

## 10. Project Files

This repository contains the supporting files used throughout the analysis, including:

- Excel analysis and scenario modelling.
- SQL scripts used for data exploration and analysis.
- Power BI dashboard and supporting visualisations.
- Project documentation and analytical findings.

## 11. Conclusion

This project demonstrates how customer data can be used to investigate churn patterns, assess revenue exposure, and identify opportunities for improving customer retention.

By combining spreadsheet analysis, SQL-based investigation, and interactive business intelligence reporting, the project translates raw customer data into insights that can inform strategic decision-making.

The findings highlight the importance of understanding customer behaviour, monitoring early-tenure attrition, and developing targeted retention strategies to support recurring revenue and long-term business performance.

**One thing:** Before committing, make sure your Power BI dashboard is actually completed. We can update the README as the project progresses.
