-- DROP DATABASE IF EXISTS
DROP DATABASE IF EXISTS employee_payroll;

-- CREATE DATABASE
CREATE DATABASE employee_payroll;
USE employee_payroll;

-------------------------------------------------
-- Users Table (Admin + Employee)
-------------------------------------------------
CREATE TABLE users (
    id INT AUTO_INCREMENT PRIMARY KEY,
    username VARCHAR(100) UNIQUE NOT NULL,
    email VARCHAR(100),                   -- optional for admin
    password VARCHAR(255) NOT NULL,
    role ENUM('admin','employee') NOT NULL,
    department VARCHAR(50),
    designation VARCHAR(50),
    salary DOUBLE,
    phone VARCHAR(20),
    address VARCHAR(255),
    joining_date DATE
);

-- Sample Admins
INSERT INTO users (username, password, role) VALUES
('admin1', 'admin123', 'admin'),
('admin2', 'password123', 'admin');

-- Sample Employees
INSERT INTO users (username, email, password, role, department, designation, salary, phone, address, joining_date) VALUES
('Employee1', 'alice.johnson@example.com', 'emp123', 'employee', 'HR', 'Manager', 5000.00, '1234567890', '123 HR Street', '2023-01-10'),
('getiye', 'bob.smith@example.com', 'get123', 'employee', 'IT', 'Developer', 4500.00, '2345678901', '456 IT Avenue', '2023-02-15'),
('Charlie Brown', 'charlie.brown@example.com', 'charlie123', 'employee', 'Finance', 'Accountant', 4000.00, '3456789012', '789 Finance Blvd', '2023-03-20'),
('Diana Prince', 'diana.prince@example.com', 'diana123', 'employee', 'Marketing', 'Executive', 3500.00, '4567890123', '101 Marketing Rd', '2023-04-25');

-------------------------------------------------
-- Payroll Table
-------------------------------------------------
CREATE TABLE payrolls (
    id INT AUTO_INCREMENT PRIMARY KEY,
    user_id INT NOT NULL,
    month VARCHAR(20) NOT NULL,
    basic_salary DOUBLE NOT NULL,
    deductions DOUBLE DEFAULT 0,
    allowances DOUBLE DEFAULT 0,
    net_salary DOUBLE NOT NULL,
    FOREIGN KEY (user_id) REFERENCES users(id) ON DELETE CASCADE
);

-- Sample Payrolls
INSERT INTO payrolls (user_id, month, basic_salary, deductions, allowances, net_salary) VALUES
(3, 'December 2025', 5000.00, 500.00, 200.00, 4700.00),
(4, 'December 2025', 4500.00, 400.00, 150.00, 4250.00),
(5, 'December 2025', 4000.00, 300.00, 100.00, 3800.00),
(6, 'December 2025', 3500.00, 200.00, 100.00, 3400.00);

-------------------------------------------------
-- Leave Requests Table
-------------------------------------------------
CREATE TABLE leave_requests (
    id INT AUTO_INCREMENT PRIMARY KEY,
    user_id INT NOT NULL,
    start_date DATE NOT NULL,
    end_date DATE NOT NULL,
    reason VARCHAR(255),
    status ENUM('Pending','Approved','Rejected') DEFAULT 'Pending',
    FOREIGN KEY (user_id) REFERENCES users(id) ON DELETE CASCADE
);

-- Sample Leave Requests
INSERT INTO leave_requests (user_id, start_date, end_date, reason, status) VALUES
(3, '2025-12-20', '2025-12-25', 'Family vacation', 'Pending'),
(4, '2025-12-15', '2025-12-16', 'Medical leave', 'Approved'),
(5, '2025-12-10', '2025-12-12', 'Personal work', 'Rejected'),
(6, '2025-12-18', '2025-12-19', 'Conference', 'Pending');

-------------------------------------------------
-- Attendance Table
-------------------------------------------------
CREATE TABLE attendance (
    id INT AUTO_INCREMENT PRIMARY KEY,
    user_id INT NOT NULL,
    date DATE NOT NULL,
    status ENUM('Present','Absent','On Leave') DEFAULT 'Present',
    FOREIGN KEY (user_id) REFERENCES users(id) ON DELETE CASCADE
);

-- Sample Attendance
INSERT INTO attendance (user_id, date, status) VALUES
(3, '2025-12-01', 'Present'),
(3, '2025-12-02', 'Present'),
(4, '2025-12-01', 'Absent'),
(4, '2025-12-02', 'Present'),
(5, '2025-12-01', 'On Leave'),
(6, '2025-12-01', 'Present');

-------------------------------------------------
-- Notifications Table
-------------------------------------------------
CREATE TABLE notifications (
    id INT AUTO_INCREMENT PRIMARY KEY,
    user_id INT NOT NULL,
    message VARCHAR(255) NOT NULL,
    type ENUM('Salary','Leave','Info') DEFAULT 'Info',
    is_read BOOLEAN DEFAULT FALSE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (user_id) REFERENCES users(id) ON DELETE CASCADE
);

-- Sample Notifications
INSERT INTO notifications (user_id, message, type) VALUES
(3, 'Your December 2025 payslip is generated', 'Salary'),
(4, 'Your leave request from 2025-12-15 to 2025-12-16 has been approved', 'Leave'),
(5, 'Your leave request from 2025-12-10 to 2025-12-12 has been rejected', 'Leave');



ALTER TABLE attendance 
ADD COLUMN check_in TIME DEFAULT NULL,
ADD COLUMN check_out TIME DEFAULT NULL;

ALTER TABLE attendance ADD UNIQUE KEY unique_user_date (user_id, date);
ALTER TABLE attendance 
MODIFY COLUMN status ENUM('Present', 'Absent', 'On Leave', 'Late') DEFAULT 'Present';