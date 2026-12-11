use praveen;
show databases;
show tables;
select * from employees2;
-- Display each employee's salary rounded to the nearest thousand.
select first_name,round(salary -3) from employees2;
-- Display each employee's salary rounded to exactly two decimal places.
select first_name,round(salary,2) from employees2;
-- Display the next whole-number value greater than or equal to each employee's salary.
select first_name,ceil(salary) from employees2;
-- Display the whole-number value immediately below each employee's salary.
select first_name,floor(salary) from employees2;
-- Calculate each employee's salary multiplied by itself.
select first_name,power(salary,2) from employees2;
-- Calculate the square root of each employee's salary.
select first_name,sqrt(salary) from employees2;
-- Display the absolute difference between each employee's salary and 60000.
select first_name,abs(salary+60000)from employees2;
-- Find the remainder when each employee's salary is divided by 1000
select first_name,mod(salary,1000) from employees2;
-- Generate a different random value for every employee's.
select first_name,rand(1) from employees2;
-- Display whether each employee's salary is positive, negative, or zero.
select first_name,sign(salary)from employees2;
-- For every employee, display the highest value among salary, bonus, and commission.
select first_name,greatest(salary,bonus,commission)from employees2;
-- For every employee, display the lowest value among salary, bonus, and commission.
select first_name,least(salary,bonus,commission)from employees2;
-- Display all employee names in capital letters.
select upper(first_name)from employees2;
-- Display all employee names in lowercase letters.
select lower(first_name)from employees2;
-- Display the number of characters in each employee's first name.
select first_name,length(first_name)from employees2;
-- Display the number of characters in each employee's full name.
select length(concat(first_name,last_name)) from employees2;
-- Extract the first 3 characters from every employee's first name.
select substr(first_name,1,3) from employees2;
-- Extract the last 3 characters from every employee's last name.
select substr(last_name,1,3) from employees2;
-- Display the first 4 characters of every employee's first name.
select substr(first_name,1,4) from employees2;
-- Combine first_name and last_name into a single full-name column.
select concat(first_name,last_name) from employees2;
-- Combine first_name, last_name, and department into one column separated by -.
select department,concat(first_name,last_name) from employees2;
-- Replace every occurrence of the letter a in employee names with @.
select replace(first_name,'a','@')from employees2;
-- Remove unnecessary spaces from the beginning and end of employee names.
select trim(first_name)from employees2;
-- Display every first name with * added to the left until the total length becomes 10.
select first_name,Lpad(first_name, 10, '*')from employees2;
-- Display every first name with * added to the right until the total length becomes 10.
select first_name,Rpad(first_name, 10, '*')from employees2;
-- Find the position of the letter a in each employee's first name.
select instr(first_name,'a')from employees2;
-- Find employees whose first name contains the text an.
select * from employees2 where first_name like '%an%';
-- Find the position where son starts in each employee's last name.
select last_name,instr(last_name, 'son')from employees2; 
-- Display employees whose first name has more than 5 characters.
select * from employees2 where length(first_name)>5;
-- Display each employee's full name, its length, and the position of the first occurrence of the letter a in that full name.
select concat(first_name,last_name),length(concat(first_name,last_name)),instr(concat(first_name,last_name), 'a')from employees2;