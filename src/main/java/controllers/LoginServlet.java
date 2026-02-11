package controllers;

import dao.UserDAO;
import java.io.IOException;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;

@WebServlet("/LoginServlet")
public class LoginServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;
    private UserDAO userDAO = new UserDAO();

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        
        String user = request.getParameter("username");
        String pass = request.getParameter("password");
        String role = request.getParameter("role");

        try {
            // Use the method that returns the primary key ID from the database
            int userId = userDAO.validateAndGetId(user, pass, role);
            
            if (userId != -1) {
                // Create a new session and store critical info
                HttpSession session = request.getSession(true);
                session.setAttribute("userId", userId);
                session.setAttribute("username", user);
                session.setAttribute("role", role);
                
                // FIXED REDIRECTS: Pointing to the Servlet URL mappings
                if ("admin".equals(role)) {
                    // This matches @WebServlet("/AdminDashboard")
                    response.sendRedirect(request.getContextPath() + "/AdminDashboard"); 
                } else {
                    // This matches @WebServlet("/EmployeeDashboard")
                    response.sendRedirect(request.getContextPath() + "/EmployeeDashboard");
                }
            } else {
                // Return to login with error message
                response.sendRedirect(request.getContextPath() + "/index.html?error=invalid");
            }
        } catch (Exception e) {
            e.printStackTrace();
            // Prevent white screen by redirecting to a safe page
            response.sendRedirect(request.getContextPath() + "/index.html?error=server");
        }
    }
}