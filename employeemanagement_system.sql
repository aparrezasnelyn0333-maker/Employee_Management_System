USE employeemanagement_system;
ALTER TABLE employee
ADD COLUMN position_id INT;

SELECT * FROM departments;


CREATE TABLE departments (
    department_id INT PRIMARY KEY,
    department_name VARCHAR(100) NOT NULL,
    location VARCHAR(100),
    phone VARCHAR(20),
    email VARCHAR(100)
);
SELECT * FROM employee;
DESCRIBE employee;

USE employee_management_db;
DESCRIBE employee;
CREATE TABLE employee (
    employee_id INT PRIMARY KEY AUTO_INCREMENT,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    department_id INT,
    position_id INT,
    
    FOREIGN KEY (department_id)
    REFERENCES departments(department_id)
);

ALTER TABLE employee
DROP COLUMN gender,
DROP COLUMN birth_date,
DROP COLUMN phone,
DROP COLUMN email,
DROP COLUMN address,
DROP COLUMN salary, 
DROP COLUMN hire_date,
DROP COLUMN position;

USE employeemanagement_system;
INSERT INTO employee
(employee_id, first_name, last_name, department_id, position_id)
VALUES
(1, 'John', 'Santos', 1, 1),
(2, 'Maria', 'Reyes', 2, 2),
(5,'Peter', 'Cruz', 5,3),
(4, 'Anna', 'Garcia', 4, 4),
(6,'Mark', 'Lopez', 6,6);
 
 SHOW TABLES;
 SELECT * FROM employee;
 SELECT * FROM departments;

INSERT INTO departments
(department_id, department_name, location, phone, email)
VALUE
(8, 'accountant', 'Building E', '09975942413', 'accountant@company.com');

SELECT * FROM positions;
INSERT INTO positions
(position_id, position_title, salary_grade, minimum_salary, maximum_salary)
VALUES
(4, 'Administrative Assistant', 'SG-08', 18000.00, 25000.00),
(5, 'Marketing Officer', 'SG-10', 22000.00, 30000.00);

SELECT * FROM employment_details;

SELECT department_id, department_name
FROM departments;

SELECT employee_id
FROM employees;

INSERT INTO employment_details
(detail_id, employee_id, employment_type, hire_date, employment_status)
VALUES
(1, 1, 'Full-Time', '2024-01-15', 'Active'),
(2, 2, 'Part-Time', '2024-02-10', 'Active'),
(3, 3, 'Contractual', '2024-03-05', 'Active'),
(4, 4, 'Temporary', '2024-04-20', 'Active'),
(5, 5, 'Internship', '2024-05-12', 'Active');

SELECT * FROM employment_details;

SELECT * FROM employee_contacts;

INSERT INTO employee_contacts
(contact_id, employee_id, phone_number, email, emergency_contact)
VALUES
(1, 1, '09171234501', 'john.santos@email.com', '09181234501'),
(2, 2, '09171234502', 'maria.reyes@email.com', '09181234502'),
(3, 3, '09171234503', 'peter.cruz@email.com', '09181234503'),
(4, 4, '09171234504', 'anna.garcia@email.com', '09181234504'),
(5, 5, '09171234505', 'mark.lopez@email.com', '09181234505');

DESCRIBE employee_contacts;

SELECT * FROM employee_addresses;

DESCRIBE employee_addresses;

INSERT INTO employee_addresses
(addresses_id, employee_id, street, city, province)
VALUES
(1, 1, 'Poblacion Street', 'Talibon', 'Bohol'),
(2, 2, 'Rizal Street', 'Tagbilaran City', 'Bohol'),
(3, 3, 'Mabini Street', 'Ubay', 'Bohol'),
(4, 4, 'Bonifacio Street', 'Getafe', 'Bohol'),
(5, 5, 'Quezon Street', 'Trinidad', 'Bohol');

SELECT * FROM employee_addresses;

SELECT * FROM attendance;

DESCRIBE attendance;

INSERT INTO attendance
(attendance_id, employee_id, attendance_date, time_in, time_out)
VALUES
(1, 1, '2026-12-01', '08:00:00', '17:00:00'),
(2, 2, '2026-12-01', '08:05:00', '17:00:00'),
(3, 3, '2026-12-01', '07:55:00', '16:55:00'),
(4, 4, '2026-12-01', '08:10:00', '17:05:00'),
(5, 5, '2026-12-01', '08:00:00', '17:10:00');

SELECT * FROM attendance;

SELECT * FROM leave_requests;

DESCRIBE leave_requests;

SELECT * FROM leave_types;

DESCRIBE leave_types;

INSERT INTO leave_types
(leave_type_id, leave_name, description, allowance_days, is_paid)
VALUES
(1, 'Vacation Leave', 'Leave for personal vacation', 15, 1),
(2, 'Sick Leave', 'Leave for illness or medical needs', 15, 1),
(3, 'Emergency Leave', 'Leave for urgent personal matters', 5, 1),
(4, 'Maternity Leave', 'Leave for maternity purposes', 105, 1),
(5, 'Paternity Leave', 'Leave for paternity purposes', 7, 1);

SELECT * FROM leave_requests;
DESCRIBE leave_requests;

INSERT INTO leave_requests
(request_id, employee_id, leave_type_id, start_date, request_status)
VALUES
(1, 1, 1, '2026-12-08', 'Approved'),
(2, 2, 2, '2026-12-09', 'Pending'),
(3, 3, 3, '2026-12-10', 'Approved'),
(4, 4, 4, '2026-12-11', 'Pending'),
(5, 5, 5, '2026-12-12', 'Rejected');

SELECT * FROM schedules;
DESCRIBE schedules;

INSERT INTO schedules
(schedule_id, employee_id, shift_id, schedule_date, workday_status)
VALUES
(1, 1, 1, '2026-12-01', 'Working'),
(2, 2, 2, '2026-12-01', 'Working'),
(3, 3, 3, '2026-12-01', 'Working'),
(4, 4, 4, '2026-12-01', 'Working'),
(5, 5, 5, '2026-12-01', 'Working');

SELECT * FROM shifts;
DESCRIBE shifts;

INSERT INTO shifts
(shift_id, shift_name, start_time, end_time, break_minutes)
VALUES
(1, 'Morning Shift', '08:00:00', '17:00:00', 60),
(2, 'Afternoon Shift', '13:00:00', '22:00:00', 60),
(3, 'Night Shift', '22:00:00', '07:00:00', 60),
(4, 'Flexible Shift', '09:00:00', '18:00:00', 60),
(5, 'Regular Shift', '07:00:00', '16:00:00', 60);

SELECT * FROM payroll;
DESCRIBE payroll;
INSERT INTO payroll
(payroll_id, employee_id, pay_date, basic_salary, net_pay)
VALUES
(1, 1, '2026-12-05', 45000.00, 43000.00),
(2, 2, '2026-12-05', 35000.00, 33500.00),
(3, 3, '2026-12-05', 38000.00, 36000.00),
(4, 4, '2026-12-05', 25000.00, 24000.00),
(5, 5, '2026-12-05', 30000.00, 28500.00);

SELECT * FROM deductions;
DESCRIBE deductions;
INSERT INTO deductions
(deduction_id, employee_id, deduction_name, amount, deduction_date)
VALUES
(1, 1, 'SSS Contribution', 500.00, '2026-12-05'),
(2, 2, 'PhilHealth Contribution', 350.00, '2026-12-05'),
(3, 3, 'Pag-IBIG Contribution', 200.00, '2026-12-05'),
(4, 4, 'Tax Deduction', 450.00, '2026-12-05'),
(5, 5, 'SSS Contribution', 500.00, '2026-12-05');

SELECT * FROM benefits;
DESCRIBE benefits;
INSERT INTO benefits
(benefit_id, employee_id, benefit_name, amount, benefit_status)
VALUES
(1, 1, 'Health Insurance', 2000.00, 'Active'),
(2, 2, 'Transportation Allowance', 1500.00, 'Active'),
(3, 3, 'Meal Allowance', 1000.00, 'Active'),
(4, 4, 'Medical Allowance', 1200.00, 'Active'),
(5, 5, 'Housing Allowance', 2500.00, 'Active');

SELECT * FROM users;
DESCRIBE users;
INSERT INTO users
(user_id, employee_id, username, password_hash, user_role)
VALUES
(1, 1, 'jsantos', 'sample_hash_001', 'Admin'),
(2, 2, 'mreyes', 'sample_hash_002', 'HR'),
(3, 3, 'pcruz', 'sample_hash_003', 'Employee'),
(4, 4, 'agarcia', 'sample_hash_004', 'Employee'),
(5, 5, 'mlopez', 'sample_hash_005', 'Employee');

SELECT
    TABLE_NAME,
    TABLE_ROWS
FROM information_schema.TABLES
WHERE TABLE_SCHEMA = 'mydb'
ORDER BY TABLE_NAME;



UPDATE employees
SET department_id = 2
WHERE employee_id = 3;

-- 1 UPDATE RECORDS
UPDATE employees
SET department_id = 2
WHERE employee_id = 3;

-- 2 SUBQUERY RECORDS
SELECT * 
FROM employees
WHERE employee_id = 1;

-- COMBINED query

-- 7 Arregate
SELECT *
FROM employee
WHERE
INNER JOIN departments
ON employee_id = department_id
 
INNER JOIN



INSERT INTO departments
(department_id, department_name, location, phone, email)
VALUES
(4,'Marketing','Building A', '09508668193' , 'marketing@company.com'),
(5, 'Operations', 'Building B' , '09945991410', 'operations@company.com'),
(6, 'Sales' , 'Bulding C' , '09941123390' , 'sales@company.com');

SELECT * FROM positions;

INSERT INTO positions
(position_id, position_title, salary_grade, minimum_salary, maximum_salary)
VALUES
(4, 'Administrative Assistant', 'SG-08', 18000.00, 25000.00),
(5, 'Marketing Officer', 'SG-10', 22000.00, 30000.00);

SELECT * FROM employment_details;

SELECT department_id, department_name
FROM departments;

SELECT employee_id
FROM employees;

INSERT INTO employment_details
(detail_id, employee_id, employment_type, hire_date, employment_status)
VALUES
(1, 1, 'Full-Time', '2024-01-15', 'Active'),
(2, 2, 'Part-Time', '2024-02-10', 'Active'),
(3, 3, 'Contractual', '2024-03-05', 'Active'),
(4, 4, 'Temporary', '2024-04-20', 'Active'),
(5, 5, 'Internship', '2024-05-12', 'Active');

SELECT * FROM employment_details;

SELECT * FROM employee_contacts;

INSERT INTO employee_contacts
(contact_id, employee_id, phone_number, email, emergency_contact)
VALUES
(1, 1, '09171234501', 'john.santos@email.com', '09181234501'),
(2, 2, '09171234502', 'maria.reyes@email.com', '09181234502'),
(3, 3, '09171234503', 'peter.cruz@email.com', '09181234503'),
(4, 4, '09171234504', 'anna.garcia@email.com', '09181234504'),
(5, 5, '09171234505', 'mark.lopez@email.com', '09181234505');

DESCRIBE employee_contacts;

SELECT * FROM employee_addresses;

DESCRIBE employee_addresses;

INSERT INTO employee_addresses
(addresses_id, employee_id, street, city, province)
VALUES
(1, 1, 'Poblacion Street', 'Talibon', 'Bohol'),
(2, 2, 'Rizal Street', 'Tagbilaran City', 'Bohol'),
(3, 3, 'Mabini Street', 'Ubay', 'Bohol'),
(4, 4, 'Bonifacio Street', 'Getafe', 'Bohol'),
(5, 5, 'Quezon Street', 'Trinidad', 'Bohol');

SELECT * FROM employee_addresses;

SELECT * FROM attendance;

DESCRIBE attendance;

INSERT INTO attendance
(attendance_id, employee_id, attendance_date, time_in, time_out)
VALUES
(1, 1, '2026-12-01', '08:00:00', '17:00:00'),
(2, 2, '2026-12-01', '08:05:00', '17:00:00'),
(3, 3, '2026-12-01', '07:55:00', '16:55:00'),
(4, 4, '2026-12-01', '08:10:00', '17:05:00'),
(5, 5, '2026-12-01', '08:00:00', '17:10:00');

SELECT * FROM attendance;

SELECT * FROM leave_requests;

DESCRIBE leave_requests;

SELECT * FROM leave_types;

DESCRIBE leave_types;

INSERT INTO leave_types
(leave_type_id, leave_name, description, allowance_days, is_paid)
VALUES
(1, 'Vacation Leave', 'Leave for personal vacation', 15, 1),
(2, 'Sick Leave', 'Leave for illness or medical needs', 15, 1),
(3, 'Emergency Leave', 'Leave for urgent personal matters', 5, 1),
(4, 'Maternity Leave', 'Leave for maternity purposes', 105, 1),
(5, 'Paternity Leave', 'Leave for paternity purposes', 7, 1);

SELECT * FROM leave_requests;
DESCRIBE leave_requests;

INSERT INTO leave_requests
(request_id, employee_id, leave_type_id, start_date, request_status)
VALUES
(1, 1, 1, '2026-12-08', 'Approved'),
(2, 2, 2, '2026-12-09', 'Pending'),
(3, 3, 3, '2026-12-10', 'Approved'),
(4, 4, 4, '2026-12-11', 'Pending'),
(5, 5, 5, '2026-12-12', 'Rejected');

SELECT * FROM schedules;
DESCRIBE schedules;

INSERT INTO schedules
(schedule_id, employee_id, shift_id, schedule_date, workday_status)
VALUES
(1, 1, 1, '2026-12-01', 'Working'),
(2, 2, 2, '2026-12-01', 'Working'),
(3, 3, 3, '2026-12-01', 'Working'),
(4, 4, 4, '2026-12-01', 'Working'),
(5, 5, 5, '2026-12-01', 'Working');

SELECT * FROM shifts;
DESCRIBE shifts;

INSERT INTO shifts
(shift_id, shift_name, start_time, end_time, break_minutes)
VALUES
(1, 'Morning Shift', '08:00:00', '17:00:00', 60),
(2, 'Afternoon Shift', '13:00:00', '22:00:00', 60),
(3, 'Night Shift', '22:00:00', '07:00:00', 60),
(4, 'Flexible Shift', '09:00:00', '18:00:00', 60),
(5, 'Regular Shift', '07:00:00', '16:00:00', 60);

SELECT * FROM payroll;
DESCRIBE payroll;
INSERT INTO payroll
(payroll_id, employee_id, pay_date, basic_salary, net_pay)
VALUES
(1, 1, '2026-12-05', 45000.00, 43000.00),
(2, 2, '2026-12-05', 35000.00, 33500.00),
(3, 3, '2026-12-05', 38000.00, 36000.00),
(4, 4, '2026-12-05', 25000.00, 24000.00),
(5, 5, '2026-12-05', 30000.00, 28500.00);

SELECT * FROM deductions;
DESCRIBE deductions;
INSERT INTO deductions
(deduction_id, employee_id, deduction_name, amount, deduction_date)
VALUES
(1, 1, 'SSS Contribution', 500.00, '2026-12-05'),
(2, 2, 'PhilHealth Contribution', 350.00, '2026-12-05'),
(3, 3, 'Pag-IBIG Contribution', 200.00, '2026-12-05'),
(4, 4, 'Tax Deduction', 450.00, '2026-12-05'),
(5, 5, 'SSS Contribution', 500.00, '2026-12-05');

SELECT * FROM benefits;
DESCRIBE benefits;
INSERT INTO benefits
(benefit_id, employee_id, benefit_name, amount, benefit_status)
VALUES
(1, 1, 'Health Insurance', 2000.00, 'Active'),
(2, 2, 'Transportation Allowance', 1500.00, 'Active'),
(3, 3, 'Meal Allowance', 1000.00, 'Active'),
(4, 4, 'Medical Allowance', 1200.00, 'Active'),
(5, 5, 'Housing Allowance', 2500.00, 'Active');

SELECT * FROM users;
DESCRIBE users;
INSERT INTO users
(user_id, employee_id, username, password_hash, user_role)
VALUES
(1, 1, 'jsantos', 'sample_hash_001', 'Admin'),
(2, 2, 'mreyes', 'sample_hash_002', 'HR'),
(3, 3, 'pcruz', 'sample_hash_003', 'Employee'),
(4, 4, 'agarcia', 'sample_hash_004', 'Employee'),
(5, 5, 'mlopez', 'sample_hash_005', 'Employee');

SELECT
    TABLE_NAME,
    TABLE_ROWS
FROM information_schema.TABLES
WHERE TABLE_SCHEMA = 'mydb'
ORDER BY TABLE_NAME;

SELECT * FROM position;
CREATE TABLE positions (
    position_id INT PRIMARY KEY,
    position_title VARCHAR(100) NOT NULL,
    salary_grade VARCHAR(100),
    minimum_salary Decimal(10, 2),
    maximum_salary Decimal(10, 2)
);
SELECT * FROM attendance;
	CREATE TABLE attendance (
	attedance_id INT PRIMARY KEY,
    employee_id INT NOT NULL,
    attendance_date DATE,
    time_in time,
    time_out time
);
SELECT * FROM employee_addresses;
CREATE TABLE employee_addresses (
	employee_addresses_id INT PRIMARY KEY,
    employee_id INT NOT NULL,
    street VARCHAR(100),
    city VARCHAR(100),
    province VARCHAR (100)
);
SELECT * FROM shifts;
CREATE TABLE shift (
	shift_id INT PRIMARY KEY,
	shift_name VARCHAR(100),
    start_time TIME,
    end_time TIME,
    break_minutes INT
);
SELECT * FROM user;
CREATE TABLE user (
	user_id INT PRIMARY KEY,
	employee_id INT,
    username VARCHAR(50),
    end_time TIME,
    password_hash VARCHAR(100),
    user_role VARCHAR(100)
    );

SELECT * FROM leave_types;
CREATE TABLE leave_type(
	leave_type_id INT PRIMARY KEY,
	leave_name VARCHAR(100),
    description VARCHAR(100),
    allowance_days INT,
    is_paid TINYINT(1)
    );
SELECT * FROM leave_request;
CREATE TABLE leave_requests(
	leave_request_id INT PRIMARY KEY,
	employee_id INT,
    leave_type_id INT,
    start_date DATE,
    leave_request_status VARCHAR(100)
    );
SELECT * FROM employeement_details;
CREATE TABLE employment_details(
	employment_details_id INT PRIMARY KEY,
    employee_id INT,
    employment_type VARCHAR (100),
    hire_date DATE,
    employment_status VARCHAR(50)
    );
SELECT * FROM employee_contacts;
CREATE TABLE employee_contacts(
	employee_contact_id INT PRIMARY KEY,
	employee_id INT,
    phone_number VARCHAR (100),
    email VARCHAR(50),
    emergency_contact VARCHAR (100)
    );

CREATE TABLE schedules(
schedule_id INT,
employee_id INT,
shift_id INT,
schedule_date DATE,
weekday_status VARCHAR(50)
    );
    
CREATE TABLE benefits(
	benefits_id INT PRIMARY KEY,
    employee_id INT,
    benefit_name VARCHAR (100),
    amount DECIMAL (10,2),
    benefit_status VARCHAR (50)
    );
    
    CREATE TABLE deductions(
    deduction_id INT PRIMARY KEY,
    employee_id INT,
    deduction_name VARCHAR (100),
    amount DECIMAL(10,2),
    deduction_date DATE 
    );
	CREATE TABLE payroll(
    payroll_id INT PRIMARY KEY,
    employee_id INT,
    pay_date DATE,
    basic_salary DECIMAL (10,2)
    );
    
	SELECT * FROM departments
ORDER BY department_id;

SELECT department_id, department_name
FROM departments
ORDER BY department_id;

SELECT * FROM departments
ORDER BY department_id;
INSERT INTO departments
(department_id, department_name, location, phone, email)
VALUES
(1, 'Human Resources', 'Building A', '09171234501', 'hr@company.com'),
(2, 'Information Technology', 'Building B', '09171234502', 'it@company.com'),
(3, 'Finance', 'Building C', '09171234503', 'finance@company.com');

SELECT * FROM positions
ORDER BY position_id;
INSERT INTO positions
(position_id, position_title, salary_grade, minimum_salary, maximum_salary)
VALUES
(1, 'HR Manager', 'SG-15', 35000.00, 45000.00),
(2, 'IT Specialist', 'SG-12', 28000.00, 38000.00),
(3, 'Accountant', 'SG-13', 30000.00, 40000.00),
(4, 'Administrative Assistant', 'SG-08', 18000.00, 25000.00),
(5, 'Marketing Officer', 'SG-10', 22000.00, 30000.00);

SELECT * FROM positions
ORDER BY position_id;

SELECT * FROM employee
ORDER BY employee_id;

DESCRIBE employee;

INSERT INTO employee
(employee_id, first_name, last_name, department_id, position_id)
VALUES
(1, 'John', 'Santos', 1, 1),
(2, 'Maria', 'Reyes', 2, 2),
(3, 'Peter', 'Cruz', 3, 3),
(4, 'Anna', 'Garcia', 4, 4),
(5, 'Mark', 'Lopez', 5, 5),
(6, 'Sarah', 'Mendoza', 1, 2),
(7, 'James', 'Dela Cruz', 2, 3),
(8, 'Angela', 'Ramos', 3, 4),
(9, 'Daniel', 'Torres', 4, 5),
(10, 'Nicole', 'Bautista', 6, 1);

SELECT * FROM employee
ORDER BY employee_id;

SELECT * FROM employment_details;
DESCRIBE employment_details;

INSERT INTO employment_details
(employment_details_id, employee_id, employment_type, hire_date, employment_status)
VALUES
(1, 1, 'Full-Time', '2024-01-15', 'Active'),
(2, 2, 'Part-Time', '2024-02-10', 'Active'),
(3, 3, 'Contractual', '2024-03-05', 'Active'),
(4, 4, 'Temporary', '2024-04-20', 'Active'),
(5, 5, 'Internship', '2024-05-12', 'Active');

SELECT * FROM employee_contacts;

INSERT INTO employee_contacts
(employee_contact_id, employee_id, phone_number, email, emergency_contact)
VALUES
(1, 1, '09171234501', 'john.santos@email.com', '09181234501'),
(2, 2, '09171234502', 'maria.reyes@email.com', '09181234502'),
(3, 3, '09171234503', 'peter.cruz@email.com', '09181234503'),
(4, 4, '09171234504', 'anna.garcia@email.com', '09181234504'),
(5, 5, '09171234505', 'mark.lopez@email.com', '09181234505');

SELECT * FROM employee_addresses;
DESCRIBE employee_addresses;

INSERT INTO employee_addresses
(employee_addresses_id, employee_id, street, city, province)
VALUES
(1, 1, 'Poblacion Street', 'Talibon', 'Bohol'),
(2, 2, 'Rizal Street', 'Tagbilaran City', 'Bohol'),
(3, 3, 'Mabini Street', 'Ubay', 'Bohol'),
(4, 4, 'Bonifacio Street', 'Getafe', 'Bohol'),
(5, 5, 'Quezon Street', 'Trinidad', 'Bohol');

SELECT * FROM attendance;
DESCRIBE attendance;

INSERT INTO attendance
(attedance_id, employee_id, attendance_date, time_in, mtime_out)
VALUES
(1, 1, '2026-12-01', '08:00:00', '17:00:00'),
(2, 2, '2026-12-01', '08:05:00', '17:00:00'),
(3, 3, '2026-12-01', '07:55:00', '16:55:00'),
(4, 4, '2026-12-01', '08:10:00', '17:05:00'),
(5, 5, '2026-12-01', '08:00:00', '17:10:00');

SELECT * FROM leave_requests;
DESCRIBE leave_requests;

SELECT * FROM leave_type;
DESCRIBE leave_type;

INSERT INTO leave_type
(leave_type_id, leave_name, description, allowance_days, is_paid)
VALUES
(1, 'Vacation Leave', 'Leave for personal vacation', 15, 1),
(2, 'Sick Leave', 'Leave for illness or medical needs', 15, 1),
(3, 'Emergency Leave', 'Leave for urgent personal matters', 5, 1),
(4, 'Maternity Leave', 'Leave for maternity purposes', 105, 1),
(5, 'Paternity Leave', 'Leave for paternity purposes', 7, 1);

INSERT INTO leave_requests
(leave_request_id, employee_id, leave_type_id, start_date, leave_request_status)
VALUES
(1, 1, 1, '2026-12-08', 'Approved'),
(2, 2, 2, '2026-12-09', 'Pending'),
(3, 3, 3, '2026-12-10', 'Approved'),
(4, 4, 4, '2026-12-11', 'Pending'),
(5, 5, 5, '2026-12-12', 'Rejected');

SELECT * FROM shift;
DESCRIBE shift;

INSERT INTO shift
(shift_id, shift_name, start_time, end_time, break_minutes)
VALUES
(1, 'Morning Shift', '08:00:00', '17:00:00', 60),
(2, 'Afternoon Shift', '13:00:00', '22:00:00', 60),
(3, 'Night Shift', '22:00:00', '07:00:00', 60),
(4, 'Flexible Shift', '09:00:00', '18:00:00', 60),
(5, 'Regular Shift', '07:00:00', '16:00:00', 60);

SELECT * FROM schedules;
DESCRIBE schedules;

INSERT INTO schedules
(schedule_id, employee_id, shift_id, schedule_date, weekday_status)
VALUES
(1, 1, 1, '2026-12-08', 'Working'),
(2, 2, 2, '2026-12-08', 'Working'),
(3, 3, 3, '2026-12-08', 'Working'),
(4, 4, 4, '2026-12-08', 'Working'),
(5, 5, 5, '2026-12-08', 'Working');

SELECT * FROM payroll;
DESCRIBE payroll;

INSERT INTO payroll
(payroll_id, employee_id, pay_date, basic_salary)
VALUES
(1, 1, '2026-12-05', 45000.00),
(2, 2, '2026-12-05', 35000.00),
(3, 3, '2026-12-05', 38000.00),
(4, 4, '2026-12-05', 25000.00),
(5, 5, '2026-12-05', 30000.00);

SELECT * FROM deductions;
DESCRIBE deductions;

INSERT INTO deductions
(deduction_id, employee_id, deduction_name, amount, deduction_date)
VALUES
(1, 1, 'SSS Contribution', 500.00, '2026-12-05'),
(2, 2, 'PhilHealth Contribution', 350.00, '2026-12-05'),
(3, 3, 'Pag-IBIG Contribution', 200.00, '2026-12-05'),
(4, 4, 'Tax Deduction', 450.00, '2026-12-05'),
(5, 5, 'SSS Contribution', 500.00, '2026-12-05');

SELECT * FROM benefits;
DESCRIBE benefits;

INSERT INTO benefits
(benefits_id, employee_id, benefit_name, amount, benefit_status)
VALUES
(1, 1, 'Health Insurance', 2000.00, 'Active'),
(2, 2, 'Transportation Allowance', 1500.00, 'Active'),
(3, 3, 'Meal Allowance', 1000.00, 'Active'),
(4, 4, 'Medical Allowance', 1200.00, 'Active'),
(5, 5, 'Housing Allowance', 2500.00, 'Active');

SELECT * FROM user;
DESCRIBE user;

INSERT INTO user
(user_id, employee_id, username, end_time, password_hash, user_role)
VALUES
(1, 1, 'john.santos', '17:00:00', 'sample_hash_001', 'Admin'),
(2, 2, 'maria.reyes', '17:00:00', 'sample_hash_002', 'HR Staff'),
(3, 3, 'peter.cruz', '17:00:00', 'sample_hash_003', 'Accountant'),
(4, 4, 'anna.garcia', '17:00:00', 'sample_hash_004', 'Staff'),
(5, 5, 'mark.lopez', '17:00:00', 'sample_hash_005', 'Staff');

SELECT COUNT(*) AS total_departments FROM departments;
SELECT COUNT(*) AS total_positions FROM positions;
SELECT COUNT(*) AS total_employee FROM employee;
SELECT COUNT(*) AS total_employment_details FROM employment_details;
SELECT COUNT(*) AS total_employee_contacts FROM employee_contacts;
SELECT COUNT(*) AS total_employee_addresses FROM employee_addresses;
SELECT COUNT(*) AS total_attendance FROM attendance;
SELECT COUNT(*) AS total_leave_requests FROM leave_requests;
SELECT COUNT(*) AS total_leave_type FROM leave_type;
SELECT COUNT(*) AS total_schedules FROM schedules;
SELECT COUNT(*) AS total_shifts FROM shifts;
SELECT COUNT(*) AS total_payroll FROM payroll;
SELECT COUNT(*) AS total_deductions FROM deductions;
SELECT COUNT(*) AS total_benefits FROM benefits;
SELECT COUNT(*) AS total_users FROM users;

SELECT * FROM departments;
SELECT * FROM positions;
SELECT * FROM employee;
SELECT * FROM employment_details;
SELECT * FROM employee_contacts;
SELECT * FROM employee_addresses;
SELECT * FROM attendance;
SELECT * FROM leave_requests;
SELECT * FROM leave_type;
SELECT * FROM schedules;
SELECT * FROM shift;
SELECT * FROM payroll;
SELECT * FROM deductions;
SELECT * FROM benefits;
SELECT * FROM user;