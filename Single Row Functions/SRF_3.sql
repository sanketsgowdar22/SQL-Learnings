use batch10;

-- WAQTD total salary of an each employee
select *,sal+ifnull(comm,0) as Total_sal
from emp;

-- WAQ to do the classification based on salary conditions if salary is more than or equal to 80000 show high_salary
select first_name,sal,
case
when sal >= 80000 then "High_salary"
when sal >= 50000 then "Medium_salary"
when sal >= 25000 then "Low_salary"
else "Very_low_salary"
end as "salary_category"
from emp;

-- WAQTD employee details only even number of employee id's 
select first_name,empno,
case
when empno % 2 = 0 then "even"
else "odd"
end as "id_category"
from emp;

-- 1. Display employee name and classify salary as High (above 60000), Medium (30000–60000), and Low (below 30000).
select first_name,sal,
case
when sal > 60000 then "High"
when sal between 30000 and 60000 then "Medium" 
else "Low"
end as "sal_category"
from emp;

-- 2. Display employee name and classify employees as Manager, Developer, Tester, or Other based on their job.
select first_name,job,
case
when job in ('Manager') then "Manager"
when job in ('Developer') then "Developer"
when job in ('Tester') then "Tester"
else "Others"
end as "job_category"
from emp;

-- 3. Display employee number and identify whether it is even or odd.
select empno
from emp
where empno % 2 = 0;

-- 4. Display employee name and classify commission as Available or Not Available.
select first_name,
case
when comm is null then "Not Available"
else "Available"
end as "classify_comm"
from emp;

-- 5. Display employee name and classify employees based on department number:
--    - 10 → Python Department
--    - 20 → Java Department
--    - 30 → Data Engineer Department
--    - 40 → Data Analyst Department
select empno,
case
when deptno = 10 then "Python Department"
when deptno = 20 then "Java Department"
when deptno = 30 then "Data Engineer Department"
when deptno = 40 then "Data Analyst Department"
else "None"
end as "deptno_classification"
from emp;

-- 6. Display employee name and classify salary as Eligible or Not Eligible for a bonus (salary greater than or equal to 50000).
select first_name,last_name,
case
when sal > 50000 then "Eligible"
else "Not Eligible"
end as "check_bonus"
from emp;

-- 7. Display employee name and classify employees as Experienced (5+ years) or Fresher (less than 5 years).


-- 1. WAQTD employee name, salary and rank of employees whose salary is the second-highest distinct salary in the company.
select first_name,last_name,sal
from (
select  *,dense_rank() over(order by sal desc) as rnk
from emp) as t
where rnk = 2;

-- 2. WAQTD employee name, department number, salary and rank for the top 3 salary positions in every department.


-- 3. WAQTD employee name, salary and the number of employees sharing the same salary.



-- 4. WAQTD assign row numbers to employees based on salary in descending order and 
-- display employees with row number 1 and the last row number.
select *
from (
select *,row_number() over(order by sal desc) as rnk
from emp) as t
where rnk = 1 
or rnk = (select count(*) from emp);

-- 5. WAQTD employee name, salary and salary category based on DENSE_RANK.
-- - Rank 1–3: Top Performer
-- - Rank 4–6: Average Performer
-- - Rank above 6: Low Performer
select first_name,last_name,sal,
case
when rnk between 1 and 3 then "Top Performer"
when rnk between 4 and 6 then "Average Performer"
else "Low Performer"
end as "salary_category"
from(
select *,dense_rank() over(order by sal desc) as rnk
from emp) as t;

-- 6. WAQTD all employees who receive the highest salary in their respective departments. 
-- If two or more employees have the same highest salary, display all of them.
select *
from ( select *,dense_rank() over(order by sal desc) as rnk
from emp) as t


-- 7. WAQTD employee name, department number and salary of employees whose dense rank is exactly 2 in their respective departments.
-- 8. WAQTD employee name, department number, salary, department average salary and classify employees as Above Average, Below Average or Equal Average based on their department's average salary.
-- 9. WAQTD employees whose DENSE_RANK is either 2 or 3 in their respective departments.
-- 10. WAQTD employee name, salary, experience in years and employee category using CASE statements.
-- Conditions:
-- - Salary above 60000 and experience above 5 years → Senior Employee.
-- - Salary above 40000 and experience above 3 years → Mid-Level Employee.
-- - Remaining employees → Junior Employee.