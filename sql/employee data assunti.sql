select empl.first_name
       || ' '
       || empl.last_name as nominativo_dipendente,
       empl.hire_date as data_assunzione,
       case
          when dept.department_name is null then
             'orfano'
          else
             dept.department_name
       end as nome_dipartimento
  from hr.employees empl
  full outer join hr.departments dept
on empl.manager_id = dept.manager_id
 order by dept.department_name asc nulls first;