-- nome dipartimento, job title, somma stipendi, conta dipendenti, media commissioni
-- order by 1,2;   

select depa.department_name,
       jobs.job_title,
       sum(emp.salary) as total_salary,
       count(emp.employee_id) as employee_count,
       case
          when avg(emp.commission_pct) is null then
             'NO COMMISSION'
          else
             concat(
                round(
                   avg(emp.commission_pct) * 100,
                   1
                ),
                '%'
             )
       end as average_commission
  from hr.departments depa
  join hr.employees emp
on depa.department_id = emp.department_id
  join hr.jobs jobs
on emp.job_id = jobs.job_id
 group by depa.department_name,
          jobs.job_title
 order by 1,
          2;