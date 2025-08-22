using my_company from '../db/src/common';
using { data as external } from './external/data';
service employee @(path:'/my-service') {
  entity Departments as projection on my_company.Department;
  entity Employees   as projection on my_company.Employee;
  entity Salaries    as projection on my_company.Salary;


  entity customer  as projection on external.Customers;  
  

}