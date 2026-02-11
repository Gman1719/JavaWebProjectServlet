package controllers;

import dao.EmployeeDAO;
import models.Employee;
import java.io.IOException;
import java.util.List;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;

@WebServlet("/ViewEmployees") 
public class ViewEmployeesServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;
    private EmployeeDAO employeeDAO = new EmployeeDAO();

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        
        System.out.println(">>> ViewEmployees Servlet accessed successfully!");

        HttpSession session = request.getSession(false);
        if (session == null || !"admin".equals(session.getAttribute("role"))) {
            response.sendRedirect(request.getContextPath() + "/index.html");
            return;
        }

        try {
            List<Employee> list = employeeDAO.getAllEmployees();
            request.setAttribute("employeeList", list);
            request.getRequestDispatcher("/WEB-INF/jsp/viewEmployees.jsp").forward(request, response);
        } catch (Exception e) {
            e.printStackTrace();
            response.sendRedirect("AdminDashboard?error=load_failed");
        }
    }
}