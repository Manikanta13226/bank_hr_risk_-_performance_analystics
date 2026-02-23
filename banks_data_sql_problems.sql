create database bank;
use bank;

select * from bnk_data;

-- Data Exploration
select count(*) as total_rec from bnk_data;

-- data cleaning 
select * from bnk_data
where
	employee_id is null
    or
    branch_id is null
    or
    role is null
    or
    salary is null
    or 
    loan_portfolio_value is null
    or 
    training_completion_percent is null
    or 
    sales_achievement_percent is null
    or 
    complaints_count is null
    or 
    attrition_flag is null
    or
    misconduct_flag is null;
    
-- HR analystical problems
-- Q.1 which bank branches  are not meeting the mandatory AML training completion threshold of 85% ?

select 
	branch_id,
    count(*) as total_employees,
    case
		when avg(training_completion_percent) >= 85 then 'compliant'
        else 'non-compliant'
	end as compliance_status
from bnk_data
group by branch_id
having  avg(training_completion_percent) <85;

-- Q.2 Which bank branch has the highest average AML training completion rate?

select
	branch_id,
    count(*)  as total_employees,
    avg(training_completion_percent) as avg_completion_percent
from bnk_data
group by branch_id 
order by avg_completion_percent desc
limit 1;

-- Q.3 How many employees left the organization during the reporting period?

select count(*) as total_employees_left
from bnk_data
where attrition_flag=1;

-- Q.4 Which job roles experience the highest employee attrition?
select 
	role,
    count(*) as employee_left
from bnk_data
where attrition_flag = 1
group by role;

-- Q.5 What is the estimated financial loss due to employee attrition based on role-specific replacement costs?
select
	sum(
		case
			when role='Relationship Manager' then  salary*0.75+loan_portfolio_value*0.3
            when role='Teller' then salary*0.75
			else 0
		end
		) as estimated_attrition_cost
from bnk_data
where attrition_flag=1;

-- Q.6 Which branches exceed 120% of their sales achievement target?

select 
	branch_id,
    count(*) as  total_employees,
    avg(sales_achievement_percent) as avg_sales_percent
from bnk_data
group by branch_id
having avg(sales_achievement_percent) > 120;

-- Q.7 find all bank branches that have received more than 25 customer complaints. Display the branch ID (or name) and the total number of complaints

select
	branch_id,
    sum(complaints_count) as total_counts
from bnk_data
group by branch_id
having  sum(complaints_count) > 25;


-- Q.8 find branches whose total sales percentage is greater than 120% and whose total complaints are greater than 25.

select 
	branch_id,
    sum(sales_achievement_percent) as total_sales_percent,
    sum(complaints_count) as total_complaints
from bnk_data
group by branch_id
having sum(sales_achievement_percent) > 120
	and sum(complaints_count) > 25;
    
-- Q.9 retrieve the details of employees whose misconduct status is flagged.

select 
	branch_id,
    employee_id,
    misconduct_flag
from bnk_data
where misconduct_flag=1;

-- Q.10 calculate the clawback amount for employees flagged for misconduct.

select 
	employee_id,
    salary,
    case
		when misconduct_flag = 1 then salary*0.40
        else 0
	end as clawback_amount
from bnk_data
where misconduct_flag=1;

-- Q.10 calculate the average salary for each job role.

select
	role,
    round(avg(salary),2) as avg_salary
from bnk_data
group by role;

-- Q.11 find the top 5 Relationship Managers based on their total loan portfolio value.
select 
	employee_id,
    sum(loan_portfolio_value) as total_loan_portfolio
from bnk_data
where role='Relationship Manager'
group by employee_id
order by  total_loan_portfolio desc
limit 5;

-- Q.12 calculate the average sales achievement for each branch and rank branches from highest to lowest performance.

select
	branch_id,
    round(avg(sales_achievement_percent),2) as avg_sales_acheviement
from bnk_data
group by branch_id
order by avg_sales_acheviement desc;

-- Q.13 identify employees who satisfy all high-risk conditions.
select 
	branch_id, 
    employee_id,
    training_completion_percent,
    complaints_count,
    sales_achievement_percent
from bnk_data
where training_completion_percent < 70
	and complaints_count >30
    and sales_achievement_percent >140;

