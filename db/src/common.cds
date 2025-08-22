namespace my_company;

using { managed } from '@sap/cds/common';

@odata.draft.enabled
entity Department : managed {
  key dept_id        : Integer;
  name          : String(100);
  location      : String(100);

  employees : Composition of many Employee
              on employees.department = $self;
}

entity Employee : managed {
  key emp_id          : Integer;
  name            : String(100);
  job_title       : String(100);

  department      : Association to Department;

  salaries : Composition of many Salary
             on salaries.employee = $self;
}

entity Salary : managed {
  key Acc_no          : Integer;
  amount          : Decimal(15,2);
  currency        : String(3);
  effective_from  : Date;
  effective_to    : Date;

  employee        : Association to Employee;
}
