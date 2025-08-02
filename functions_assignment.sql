
-- STRING FUNCTIONS
-- ===============================

-- 1. Concatenate first and last name
SELECT CONCAT(first_name, ' ', last_name) FROM employee;

-- 2. Convert names to lowercase
SELECT LOWER(first_name), LOWER(last_name) FROM employee;

-- 3. Extract first 3 letters of first name
SELECT SUBSTRING(first_name, 1, 3)FROM employee;

-- 4. Replace '@company.com' with '@org.com'
SELECT REPLACE(email, '@company.com', '@org.com') FROM employee;

-- 5. Trim padded string
Adding a new column
ALTER TABLE employee ADD COLUMN padded_first_name VARCHAR(100);

Fill it with padded names
UPDATE employee SET padded_first_name = CONCAT('   ', first_name, '   ');

Use TRIM() on that column
SELECT 
  employee_id,
  padded_first_name AS original,
  TRIM(padded_first_name) 
FROM employee;

-- 6. Count characters in full name
SELECT LENGTH(CONCAT(first_name, last_name)) FROM employee;

-- 7. Position of '@' in email
SELECT POSITION('@' IN email) FROM employee;

-- 8. Add 'Mr.' or 'Ms.' using simulated gender
SELECT 
  CASE 
    WHEN first_name IN ('Alice', 'Carol', 'Eve', 'Grace', 'Ivy') THEN CONCAT('Ms. ', first_name, ' ', last_name)
    ELSE CONCAT('Mr. ', first_name, ' ', last_name)
  END 
FROM employee;

-- 9. Uppercase project names
SELECT UPPER(project_name) FROM projects;

-- 10. Remove dashes from project names
SELECT REPLACE(project_name, '-', '') FROM projects;

-- 11. Create label "Emp: John Doe (HR)"
SELECT CONCAT('Emp: ', first_name, ' ', last_name, ' (', department_name, ')')
FROM employee e JOIN departments d ON e.department_id = d.department_id;

-- 12. Email length
SELECT email, LENGTH(email) AS email_length FROM employee;

-- 13. Extract last name from email
SELECT 
  email,
  SPLIT_PART(SPLIT_PART(email, '@', 1), '.', 2)
FROM employee;

-- 14. Format name: "LASTNAME, Firstname"
SELECT CONCAT(UPPER(last_name), ', ', first_name) FROM employee;

-- 15. Add (Active) for current projects
SELECT 
  CONCAT(first_name, ' ', last_name,
    CASE 
      WHEN p.end_date IS NULL THEN ' (Active)' 
      ELSE '' 
    END
  ) 
FROM employee e
LEFT JOIN employee_projects ep ON e.employee_id = ep.employee_id
LEFT JOIN projects p ON ep.project_id = p.project_id;


-- NUMERIC FUNCTIONS

-- 16. Round salary
SELECT ROUND(salary) FROM employee;

-- 17. Show even salaries
SELECT * FROM employee WHERE MOD(salary, 2) = 0;

-- 18. Difference in project dates
SELECT project_name, end_date - start_date FROM projects WHERE end_date IS NOT NULL;

-- 19. Absolute difference between two salaries
SELECT 
  ABS(e1.salary - e2.salary) AS salary_difference
FROM employee e1, employee e2
WHERE e1.employee_id = 101 AND e2.employee_id = 103;

-- 20. Raise salary by 10%
SELECT first_name, salary, ROUND(salary * POWER(1.1, 1), 2) AS increased_salary FROM employee;

-- 21. Generate random number
SELECT RANDOM() AS test_id;

-- 22. Ceil and floor of salary
SELECT salary, CEIL(salary) AS ceil_salary, FLOOR(salary) AS floor_salary FROM employee;

-- 23. Length of phone number
Create and update the column phone_number;

ALTER TABLE employees ADD COLUMN phone_number VARCHAR(15);

UPDATE employees SET phone_number = 
  CASE employee_id
    WHEN 101 THEN '0788123456'
    WHEN 102 THEN '0722123456'
    WHEN 103 THEN '0733123456'
    WHEN 104 THEN '0788567890'
    WHEN 105 THEN '0709123456'
    WHEN 106 THEN '0788234567'
    WHEN 107 THEN '0722345678'
    WHEN 108 THEN '0799345678'
    WHEN 109 THEN '0788678901'
    WHEN 110 THEN '0733120000'
  END;
Find the length of the phone numbers

SELECT phone_number, LENGTH(phone_number) FROM employee;

-- 24. Categorize salary
SELECT 
  salary,
  CASE  
    WHEN salary >= 5000 THEN 'High'
    WHEN salary >= 3000 THEN 'Medium'
    ELSE 'Low'
  END AS category
FROM employee;

-- 25. Count digits in salary
SELECT LENGTH(CAST(salary AS TEXT)) - 1 AS digit_count FROM employee;


-- DATE/TIME FUNCTIONS

-- 26. Show today’s date
SELECT CURRENT_DATE AS today;

-- 27. Days an employee has worked
SELECT first_name, EXTRACT(DAY FROM CURRENT_DATE - hire_date) FROM employee;

-- 28. Employees hired this year
SELECT * FROM employee WHERE EXTRACT(YEAR FROM hire_date) = EXTRACT(YEAR FROM CURRENT_DATE);

-- 29. Current timestamp
SELECT NOW() AS current_datetime;

-- 30. Extract year, month, day
SELECT 
  EXTRACT(YEAR FROM hire_date) AS hire_year,
  EXTRACT(MONTH FROM hire_date) AS hire_month,
  EXTRACT(DAY FROM hire_date) AS hire_day
FROM employee;

-- 31. Employees hired before 2020
SELECT * FROM employee WHERE hire_date < '2020-01-01';

-- 32. Projects ended in last 30 days
SELECT * FROM projects 
WHERE end_date IS NOT NULL AND end_date>= CURRENT_DATE - INTERVAL '30 days' AND end_date <= CURRENT_DATE;

-- 33. Total days between project dates
SELECT project_name, end_date - start_date AS total_days FROM projects WHERE end_date IS NOT NULL;

-- 34. Format date
SELECT TO_CHAR(DATE '2025-07-23', 'Month DD, YYYY') AS formatted_date;

-- 35. Show project status
SELECT 
  project_name,
  CASE 
    WHEN end_date IS NULL THEN 'Ongoing'
    ELSE 'Completed'
  END AS status
FROM projects;


-- CONDITIONAL FUNCTION

35. Show project status
SELECT 
  project_name,
  CASE 
    WHEN end_date IS NULL THEN 'Ongoing'
    ELSE 'Completed'
  END AS status
FROM projects;

-- 36. Salary labeling
SELECT 
  salary,
  CASE  
    WHEN salary >= 5000 THEN 'High'
    WHEN salary >= 3000 THEN 'Medium'
    ELSE 'Low'
  END AS salary_label
FROM employee;

-- 37. Email fallback
SELECT 
  email,
  COALESCE(email, 'No Email') AS email_status
FROM employee;

-- 38. Veteran if hired before 2015
SELECT 
  first_name, 
  CASE  
    WHEN hire_date < '2015-01-01' THEN 'Veteran'
    ELSE 'Recent'
  END 
FROM employee;

-- 39. Default salary if NULL
SELECT 
  COALESCE(salary, 3000) AS adjusted_salary
FROM employee;

-- 40. Department categorization
SELECT 
  e.first_name, 
  d.department_name,
  CASE 
    WHEN d.department_name = 'Information Technology' THEN 'IT'
    WHEN d.department_name = 'Human Resources' THEN 'HR'
    ELSE 'Other'
  END 
FROM employee e
JOIN departments d ON e.department_id = d.department_id;

-- 41. Mark unassigned employees
SELECT 
  e.first_name,
  CASE 
    WHEN ep.employee_id IS NULL THEN 'Unassigned'
    ELSE 'Assigned'
  END 
FROM employee e
LEFT JOIN employee_projects ep ON e.employee_id = ep.employee_id;

-- 42. Tax band by salary
SELECT 
  salary,
  CASE 
    WHEN salary >= 6000 THEN 'Band A'
    WHEN salary >= 4000 THEN 'Band B'
    ELSE 'Band C'
  END 
FROM employee;

-- 43. Label project duration
SELECT 
  project_name,
  CASE 
    WHEN end_date IS NULL THEN 'Ongoing'
    WHEN end_date - start_date > 365 THEN 'Long-Term'
    ELSE 'Short-Term'
  END 
FROM projects;

-- 44. Even/odd salary
SELECT 
  salary,
  CASE 
    WHEN MOD(salary, 2) = 0 THEN 'Even'
    ELSE 'Odd'
  END 
FROM employee;

-- 45. Fallback names
SELECT 
  COALESCE(first_name, 'Unknown') AS first_name,
  COALESCE(last_name, 'Unknown') AS last_name,
  CONCAT(COALESCE(first_name, 'Unknown'), ' ', COALESCE(last_name, 'Unknown')) AS full_name
FROM employee;

-- 46. Long/Short name
SELECT 
  CONCAT(first_name, ' ', last_name) AS full_name,
  CASE 
    WHEN LENGTH(CONCAT(first_name, last_name)) > 10 THEN 'Long Name'
    ELSE 'Short Name'
  END 
FROM employee;

-- 47. Dummy email check
SELECT 
  email,
  CASE 
    WHEN UPPER(email) LIKE '%TEST%' THEN 'Dummy Account'
    ELSE 'Real Account'
  END AS email_type
FROM employee;

-- 48. Seniority by hire year
SELECT 
  first_name,
  hire_date,
  CASE 
    WHEN EXTRACT(YEAR FROM hire_date) <= 2015 THEN 'Senior'
    WHEN EXTRACT(YEAR FROM hire_date) <= 2019 THEN 'Mid-Level'
    ELSE 'Junior'
  END AS seniority_level
FROM employee;

-- 49. Salary increment range
SELECT 
  salary,
  CASE 
    WHEN salary >= 6000 THEN '5% Increase'
    WHEN salary >= 4000 THEN '10% Increase'
    ELSE '15% Increase'
  END AS increment_range
FROM employee;

-- 50. Anniversary month
SELECT 
  hire_date,
  CASE 
    WHEN EXTRACT(MONTH FROM hire_date) = EXTRACT(MONTH FROM CURRENT_DATE) THEN 'Anniversary Month'
    ELSE 'Not Anniversary'
  END AS anniversary_status
FROM employee;
