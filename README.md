# 👥 HR Employee Data & Salary Benchmarking Analysis (SQL Subqueries)

## 📌 Project Overview
This project solves complex business questions surrounding employee salaries, department headcount, and management hierarchy using advanced SQL nested subqueries.

## 🗄️ Database Schema
- **DEPT**: `DEPTNO`, `DNAME`, `LOC`
- **EMP**: `EMPNO`, `ENAME`, `JOB`, `MGR`, `HIREDATE`, `SAL`, `DEPTNO`

## 💡 Key Insights & SQL Solutions
- **Salary Benchmarking**: Identified employees earning above the company average salary and above specific leadership benchmarks (e.g., KING, BLAKE).
- **Department Headcount Filtering**: Computed departments with employee counts greater than Department 10 using `HAVING COUNT() > Subquery`.
- **N-th Highest Salary**: Wrote subquery logic to determine the 3rd highest salary across the organization.

## 🛠️ Tech Stack
- Database: MySQL
- SQL Concepts: Subqueries, Nested Queries, `GROUP BY`, `HAVING`, Aggregation
