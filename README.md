# Medical Data History SQL Project

## 📌 Project Overview

This project focuses on analyzing medical and patient data using SQL. The objective is to explore patient records, hospital admissions, diagnoses, doctors, allergies, demographics, and other healthcare-related information.

The project demonstrates practical SQL querying skills by solving different business and analytical problems using a medical dataset.

---

## 🎯 Project Objectives

- Analyze patient demographic information.
- Explore hospital admission records.
- Identify patient diagnoses and doctor information.
- Perform data cleaning and transformation.
- Analyze allergies, weight, height, and other patient attributes.
- Practice SQL joins, aggregations, filtering, and grouping.
- Generate meaningful insights from healthcare data.

---

## 🗂️ Database Tables

The project uses the following tables:

- **Patients** – Contains patient demographic and personal information.
- **Admissions** – Contains hospital admission, discharge, diagnosis, and doctor information.
- **Doctors** – Contains doctor details and specialties.
- **Province Names** – Contains province information.

---

## 🛠️ Tools & Technologies

- MySQL
- MySQL Workbench
- SQL

---

## 💡 SQL Concepts Used

This project demonstrates the following SQL concepts:

- SELECT statements
- WHERE clause
- ORDER BY
- DISTINCT
- Aggregate Functions
- GROUP BY
- HAVING
- INNER JOIN
- UNION ALL
- CASE Statements
- UPDATE Statements
- String Functions
- Date Functions
- Subqueries
- Common Table Expressions (CTEs)
- Window Functions
- Conditional Aggregation

---

## 📊 Key Analysis Performed

Some of the analysis performed in this project includes:

1. Identifying patients based on gender and demographic information.
2. Finding patients with no known allergies.
3. Analyzing patients based on height and weight.
4. Calculating the total number of hospital admissions.
5. Identifying patients admitted multiple times with the same diagnosis.
6. Analyzing patient distribution across cities and provinces.
7. Finding the most common allergies.
8. Comparing the total number of male and female patients.
9. Identifying the tallest patients.
10. Analyzing admission patterns by day of the month.
11. Categorizing patients into different weight groups.
12. Calculating obesity indicators using BMI logic.
13. Combining patient and doctor information using SQL joins.
14. Identifying patients with specific diagnoses and doctor specialties.

---

## 🧹 Data Cleaning

The following data cleaning operation was performed:

- Missing or empty allergy values were replaced with **NKA (No Known Allergies)**.

```sql
UPDATE patients
SET allergies = 'NKA'
WHERE allergies IS NULL OR allergies = '';
