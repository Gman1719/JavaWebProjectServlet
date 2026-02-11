package controllers;

import dao.EmployeeDAO;
import java.io.IOException;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;

@WebServlet("/DeleteEmployeeServlet") // Matches JSP Action
public class DeleteEmployeeServlet extends HttpServlet {
    private EmployeeDAO employeeDAO = new EmployeeDAO();

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        try {
            int id = Integer.parseInt(request.getParameter("id"));
            employeeDAO.deleteEmployee(id);
            
            // Redirect to the list servlet, NOT the jsp
            response.sendRedirect("ViewEmployeeServlet");
        } catch (Exception e) {
            e.printStackTrace();
            response.sendRedirect("ViewEmployeeServlet?error=delete");
        }
    }
}