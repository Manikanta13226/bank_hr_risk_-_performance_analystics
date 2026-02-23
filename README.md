# bank_hr_risk_and_performance_analystics
# 🏦 Banking HR Risk & Performance Analytics Dashboard

## 📌 Project Overview

This project focuses on analyzing workforce performance, regulatory compliance, attrition risk, and operational risk in the banking sector using **MySQL and Power BI**.

The goal of this project is to simulate real-world HR analytics scenarios and provide business-driven insights using SQL queries and interactive dashboard visualization.

---

## 🎯 Business Objectives

- Identify branches not meeting AML training compliance (85% threshold)
- Analyze employee attrition and financial impact
- Detect high sales but high complaint branches (Sales-Compliance Paradox)
- Calculate misconduct clawback amounts
- Monitor salary distribution across job roles
- Rank branches based on performance

---

## 🛠 Tools & Technologies Used

- **MySQL** – Data cleaning and business query solving  
- **SQL** – Aggregation, conditional logic, risk analysis  
- **Power BI** – Interactive dashboard creation  
- **DAX** – KPI and calculated measures  

---

## 📂 Dataset Description

The dataset contains synthetic banking HR data including:

- Employee ID  
- Branch ID  
- Role (Teller, Relationship Manager, Branch Manager)  
- Salary  
- Loan Portfolio Value  
- Training Completion %  
- Sales Achievement %  
- Complaints Count  
- Attrition Flag  
- Misconduct Flag  

---

## 🧹 Data Cleaning Process

```sql
SELECT * FROM bnk_data
WHERE employee_id IS NULL
   OR branch_id IS NULL
   OR role IS NULL
   OR salary IS NULL
   OR loan_portfolio_value IS NULL
   OR training_completion_percent IS NULL
   OR sales_achievement_percent IS NULL
   OR complaints_count IS NULL
   OR attrition_flag IS NULL
   OR misconduct_flag IS NULL;
```

---

## 📊 Key SQL Business Problems Solved

### 1️⃣ Regulatory Compliance Risk

```sql
SELECT branch_id,
       COUNT(*) AS total_employees,
       CASE
           WHEN AVG(training_completion_percent) >= 85 THEN 'Compliant'
           ELSE 'Non-Compliant'
       END AS compliance_status
FROM bnk_data
GROUP BY branch_id
HAVING AVG(training_completion_percent) < 85;
```

---

### 2️⃣ Employee Attrition Analysis

```sql
SELECT COUNT(*) AS total_employees_left
FROM bnk_data
WHERE attrition_flag = 1;
```

---

### 3️⃣ Estimated Financial Loss Due to Attrition

```sql
SELECT SUM(
       CASE
           WHEN role='Relationship Manager' THEN salary*0.75 + loan_portfolio_value*0.3
           WHEN role='Teller' THEN salary*0.75
           ELSE 0
       END
) AS estimated_attrition_cost
FROM bnk_data
WHERE attrition_flag=1;
```

---

### 4️⃣ Sales-Compliance Paradox

```sql
SELECT branch_id,
       SUM(sales_achievement_percent) AS total_sales_percent,
       SUM(complaints_count) AS total_complaints
FROM bnk_data
GROUP BY branch_id
HAVING SUM(sales_achievement_percent) > 120
   AND SUM(complaints_count) > 25;
```

---

### 5️⃣ Misconduct Clawback Calculation

```sql
SELECT employee_id,
       salary,
       salary * 0.40 AS clawback_amount
FROM bnk_data
WHERE misconduct_flag = 1;
```

---

## 📈 Power BI Dashboard

A one-page executive dashboard was designed to visualize:

- Total Employees  
- Attrition Rate  
- Training Compliance Status  
- Sales vs Complaints Risk  
- Salary Distribution  
- Revenue Risk from Attrition  

### Dashboard Features:

- KPI Cards  
- Branch-level compliance analysis  
- Attrition by role visualization  
- Scatter plot (Sales vs Complaints)  
- Interactive slicers  

---

## 🔍 Key Insights

- Certain branches fall below AML training compliance threshold.
- Relationship Manager attrition causes higher financial loss.
- Some branches show high sales achievement but high complaints.
- Misconduct cases require financial clawback monitoring.

---

## 💼 Business Impact

This project demonstrates how HR analytics in banking can:

- Reduce regulatory penalties  
- Minimize revenue loss  
- Detect operational risks early  
- Support strategic workforce planning  

---

## 🎓 Skills Demonstrated

- SQL Aggregations & Conditional Logic  
- GROUP BY & HAVING  
- Business KPI Development  
- Risk Analytics  
- Power BI Dashboard Design  
- Data Storytelling  

---

## 🚀 Conclusion

This project simulates a real-world HR Analyst role in the banking sector by combining SQL-based business analysis with Power BI visualization to create a comprehensive Workforce Risk Intelligence Dashboard.
