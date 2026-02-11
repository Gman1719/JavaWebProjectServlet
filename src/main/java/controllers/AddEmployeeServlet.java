package controllers;

import dao.EmployeeDAO;
import models.Employee;
import java.io.IOException;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;

@WebServlet("/AddEmployee")
public class AddEmployeeServlet extends HttpServlet {
    private EmployeeDAO employeeDAO = new EmployeeDAO();

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        HttpSession session = request.getSession(false);
        if (session == null || !"admin".equals(session.getAttribute("role"))) {
            response.sendRedirect("index.html");
            return;
        }
        request.getRequestDispatcher("/WEB-INF/jsp/addEmployee.jsp").forward(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        
        try {
            String name = request.getParameter("name");
            String email = request.getParameter("email");
            String salaryStr = request.getParameter("salary");

            // Basic Validation
            if (name == null || name.isEmpty() || email == null || !email.contains("@")) {
                response.sendRedirect("AddEmployee?error=invalid");
                return;
            }

            Employee emp = new Employee();
            emp.setName(name);
            emp.setEmail(email);
            emp.setDepartment(request.getParameter("department"));
            emp.setDesignation(request.getParameter("designation"));
            emp.setSalary(Double.parseDouble(salaryStr));
            
            // Integrated Logic
            emp.setRole("employee");
            emp.setPassword("Welcome@123"); // Default Password
            emp.setPhone("");   // Future-proofing empty fields
            emp.setAddress(""); 

            if (employeeDAO.addEmployee(emp)) {
                response.sendRedirect("ViewEmployeeServlet?msg=added");
            } else {
                response.sendRedirect("AddEmployee?error=failed");
            }
        } catch (Exception e) {
            e.printStackTrace();
            response.sendRedirect("AddEmployee?error=exception");
        }
    }
}