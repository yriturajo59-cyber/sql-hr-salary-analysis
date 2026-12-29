# HR Employee Salary Analysis (SQL)

MySQL script using the classic `EMP` / `DEPT` schema to practice subqueries, grouping, and salary benchmarking questions.

## Tables

- `DEPT`: `DEPTNO`, `DNAME`, `LOC`
- `EMP`: `EMPNO`, `ENAME`, `JOB`, `MGR`, `HIREDATE`, `SAL`, `DEPTNO`

## Questions Covered

- Employees earning more than (or equal to) employee `7839` (`KING`)
- Employees in the same department as employee `7839`
- Employees earning above the company average salary
- Employees hired before `BLAKE`
- Employees earning between `BLAKE` and `KING`
- Departments with more employees than Department `10` (`HAVING COUNT(...) > subquery`)
- Finding the 3rd highest salary with nested subqueries

## Files

- `hr_salary_analysis.sql` — table creation, sample inserts, and all practice queries

## How to Run

1. Open MySQL Workbench (or any MySQL 8 client).
2. Run `hr_salary_analysis.sql` top to bottom to create the `record` database, populate `DEPT` and `EMP`, and execute the queries.

## Notes

Some queries are working practice drafts from when I was learning nested subqueries (for example, query #4 and #8 can be tightened further). Keeping them documented as part of my SQL practice repo.

