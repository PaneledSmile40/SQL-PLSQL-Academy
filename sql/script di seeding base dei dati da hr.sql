drop table employees;
drop table jobs;

CREATE TABLE employees as SELECT * FROM hr.employees;
CREATE TABLE jobs as SELECT * FROM hr.jobs;



SELECT * FROM employees where job_id LIKE 'AD_PRES';


SELECT * FROM JOBS;
