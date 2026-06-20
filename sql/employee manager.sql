select empl.first_name
       || ' '
       || empl.last_name as dipendente_nominativo,
       jobs.job_title as dipendente_mansione,
       memp.first_name
       || ' '
       || memp.last_name as manager_nominativo,
       mjob.job_title as manager_mansione,
       loca.city as dipendente_citta,
       coun.country_name as dipendente_paese
  from hr.employees empl
  join hr.employees memp
on empl.manager_id = memp.employee_id
  join hr.jobs jobs
on empl.job_id = jobs.job_id
  join hr.jobs mjob
on memp.job_id = mjob.job_id
  join hr.departments depa
on empl.department_id = depa.department_id
  join hr.locations loca
on depa.location_id = loca.location_id
  join hr.countries coun
on loca.country_id = coun.country_id;