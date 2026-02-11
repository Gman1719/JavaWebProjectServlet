package controllers;

import dao.EmployeeDAO;
import models.Employee;
import java.io.IOException;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;

@WebServlet("/UpdateEmployee")
public class UpdateEmployeeServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;
    private EmployeeDAO employeeDAO = new EmployeeDAO();

    // doGet: Fetches the existing employee data to pre-fill the form
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        
        HttpSession session = request.getSession(false);
        if (session == null || !"admin".equals(session.getAttribute("role"))) {
            response.sendRedirect(request.getContextPath() + "/index.html");
            return;
        }

        try {
            int id = Integer.parseInt(request.getParameter("id"));
            Employee emp = employeeDAO.getEmployeeById(id);
            
            if (emp != null) {
                request.setAttribute("employee", emp);
                request.getRequestDispatcher("/WEB-INF/jsp/updateEmployee.jsp").forward(request, response);
            } else {
                response.sendRedirect("ViewEmployees?error=notfound");
            }
        } catch (Exception e) {
            response.sendRedirect("ViewEmployees?error=invalid_id");
        }
    }

    // doPost: Receives the updated data from the form and saves it
    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        
        try {
            // 1. Extract data from the request
            int id = Integer.parseInt(request.getParameter("id"));
            String name = request.getParameter("name");
            String email = request.getParameter("email");
            String dept = request.getParameter("department");
            String desg = request.getParameter("designation");
            double salary = Double.parseDouble(request.getParameter("salary"));

            // 2. Map to Model
            Employee emp = new Employee();
            emp.setId(id);
            emp.setName(name);
            emp.setEmail(email);
            emp.setDepartment(dept);
            emp.setDesignation(desg);
            emp.setSalary(salary);
            
            // Standardizing empty fields to prevent DAO issues
            emp.setPhone("");
            emp.setAddress("");

            // 3. Execute Update via DAO
            boolean success = employeeDAO.updateEmployee(emp);

            if (success) {
                // Redirect back to the table with a success flag
                response.sendRedirect("ViewEmployees?msg=updated");
            } else {
                // Redirect back to the form with an error flag
                response.sendRedirect("UpdateEmployee?id=" + id + "&error=db_failed");
            }
            
        } catch (Exception e) {
            e.printStackTrace();
            response.sendRedirect("ViewEmployees?error=exception");
        }
    }
}