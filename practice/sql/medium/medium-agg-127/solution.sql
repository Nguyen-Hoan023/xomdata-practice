-- Xom Data · Top 10 highest-paid employees and their leave days
-- Problem: https://xomdata.com/practice/medium-agg-127
-- Solved: 2026-12-10

with salary as (
    SELECT employee_id, 
            sum(net_salary) as total_salary
    from payroll
    GROUP BY employee_id
),
leave_st as (
    SELECT employee_id,
            count(*) as leave_count
    from leaves
    WHERE status = 'approved'
    GROUP BY employee_id
),
avg_dep as(
        SELECT e.full_name,
                e.employee_code,
                d.department_name,
                COALESCE(s.total_salary, 0) as total_received_salary,
                COALESCE(l.leave_count, 0) as leave_count,
                AVG(COALESCE(s.total_salary, 0)) over(PARTITION BY e.department_id) as avg_dep
        from employees e
            JOIN departments d on d.id = e.department_id
            LEFT JOIN salary s on s.employee_id = e.id
            LEFT JOIN leave_st l on l.employee_id = e.id        
)
SELECT full_name,
        employee_code,
        department_name,
        total_received_salary,
        leave_count,
        ROUND((total_received_salary - avg_dep) * 100.0 / NULLIF(avg_dep, 0), 2) as pct_above_dept_avg 
from avg_dep
ORDER BY total_received_salary desc, employee_code asc
LIMIT 10;
