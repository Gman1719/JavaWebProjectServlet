# Employee Payroll Management System

## Project Overview

The **Employee Payroll Management System** is a web-based application developed using **Java Servlets**, **JSP**, and **MySQL**. The system allows organizations to efficiently manage employee payroll details, including salary calculation, deductions, bonuses, and generating payslips.

This project is ideal for learning **Java web development**, **servlet programming**, **database integration**, and basic **employee management operations**.

---

## Features

* **Employee Management**

  * Add, edit, and delete employee records.
  * View employee details.
* **Payroll Management**

  * Calculate monthly salaries automatically.
  * Manage bonuses, deductions, and tax calculations.
  * Generate detailed payslips for employees.
  
* **Authentication**

  * Secure login for admin and Employee users.

---

## Technologies Used

* **Backend:** Java Servlets, JSP
* **Frontend:** HTML, CSS
* **Database:** MySQL
* **Server:** Apache Tomcat
* **Development Tools:** Eclipse IDE 

---

## System Requirements

* **Java JDK** 8 or higher
* **Apache Tomcat** 8.0 or higher
* **MySQL** 5.7 or higher
* Web browser (Chrome, Firefox, Edge)

---


## Project Structure

```
EmployeePayrollSystem/
│
├── src/                  # Java Servlet and utility classes
├── WebContent/           # JSP, HTML, CSS, JS files
│   ├── css/
│   ├── js/
│   └── images/
├── database.sql          # SQL script to create database and tables
├── README.md             # Project documentation
└── WEB-INF/
    └── web.xml           # Servlet configuration
```

# Employee Payroll Management System

## Project Overview

The **Employee Payroll Management System** is a web-based application developed using **Java Servlets**, **JSP**, and **MySQL**. The system allows organizations to efficiently manage employee payroll details, including salary calculation, deductions, bonuses, and generating payslips.

This project is ideal for learning **Java web development**, **servlet programming**, **database integration**, and basic **employee management operations**.

---

## Features

* **Employee Management**

  * Add, edit, and delete employee records.
  * View employee details.
* **Payroll Management**

  * Calculate monthly salaries automatically.
  * Manage bonuses, deductions, and tax calculations.
  * Generate detailed payslips for employees.

* **Authentication**

  * Secure login for admin and Employee users.

---

## Technologies Used

* **Backend:** Java Servlets, JSP
* **Frontend:** HTML, CSS
* **Database:** MySQL
* **Server:** Apache Tomcat
* **Development Tools:** Eclipse IDE 

---

## System Requirements

* **Java JDK** 8 or higher
* **Apache Tomcat** 8.0 or higher
* **MySQL** 5.7 or higher
* Web browser (Chrome, Firefox, Edge)

---

## Installation & Setup

1. **Clone the repository**

   ```bash
   git clone <your-repository-link>
   ```
2. **Import project in IDE**

   * Open Eclipse or IntelliJ IDEA.
   * Import as a **Dynamic Web Project**.
3. **Database Setup**

   * Create a MySQL database named `payroll_db`.
   * Execute the SQL script `mySql.sql` included in the project to create tables.
4. **Configure Database Connection**

   * Update `DBConnection.java` with your MySQL credentials.
5. **Run the Project**

   * Start Apache Tomcat server.
   * Run the project on Tomcat.
   * Access the application via: `http://localhost:8080/EmployeePayrollSystem/`
6. **Login Credentials (Default)**

   * **Username:** admin
   * **Password:** admin123
   * **Username:** Employee1
   * **Password:** emp123
---

## Project Structure

```
JavaServletProject/
│
├── src/
│   └── main/
│       ├── java/
│       │   ├── controllers/   # Servlets handling requests
│       │   ├── dao/           # Data access objects
│       │   ├── models/        # Java classes representing entities
│       │   └── utils/         # Utility classes like DB connection
│       │       └── web.xml    # Servlet configuration
│       └── Source/
│           └── mySql.sql      # Database setup script
├── webapp/
│   ├── META-INF/
│   ├── WEB-INF/
│   │   └── web.xml            # Servlet configuration
│   └── index.html             # Home page
├── build/                     # Compiled classes
└── README.md                  # Project documentation
```

---

## Usage

1. Log in as admin and Employee.
2. Add employees with their details.
3. Input payroll information for each employee.
4. Generate monthly payslips and view reports.
5. Edit or remove employee data as needed.

---

## Future Enhancements

* Role-based authentication for HR and Payroll Manager.
* Email notification for payslips.
* Integration with third-party payroll APIs.
* Responsive UI for mobile devices.

---

## Author

**Getiye Demis**
Email: getiyedemis17@gmail.com
GitHub: [github.com/Gman1719](https://github.com/Gman1719)

---


