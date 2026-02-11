package controllers;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import java.io.IOException;
import java.sql.*;
import utils.DBConnection;
import utils.SessionManager;

@WebServlet("/ChangePasswordServlet")
public class ChangePasswordServlet extends HttpServlet {
    
    // GET: Display the password change form
    protected void doGet(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        // Security check
        if (!SessionManager.isLoggedIn(request)) {
            response.sendRedirect(request.getContextPath() + "/index.html");
            return;
        }
        // Forward to the JSP hidden in WEB-INF
        request.getRequestDispatcher("/WEB-INF/jsp/ChangePassword.jsp").forward(request, response);
    }

    // POST: Process the password change
    protected void doPost(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        
        if (!SessionManager.isLoggedIn(request)) {
            response.sendRedirect(request.getContextPath() + "/index.html");
            return;
        }

        int userId = SessionManager.getUserId(request);
        String oldPass = request.getParameter("oldPassword");
        String newPass = request.getParameter("newPassword");
        String confirmPass = request.getParameter("confirmPassword");

        // Basic validation
        if (newPass == null || !newPass.equals(confirmPass)) {
            response.sendRedirect("ChangePasswordServlet?msg=match_error");
            return;
        }

        try (Connection con = DBConnection.getConnection()) {
            // 1. Verify Old Password
            PreparedStatement psCheck = con.prepareStatement("SELECT password FROM users WHERE id = ?");
            psCheck.setInt(1, userId);
            ResultSet rs = psCheck.executeQuery();
            
            if (rs.next() && rs.getString("password").equals(oldPass)) {
                // 2. Update to New Password
                PreparedStatement psUpdate = con.prepareStatement("UPDATE users SET password = ? WHERE id = ?");
                psUpdate.setString(1, newPass);
                psUpdate.setInt(2, userId);
                psUpdate.executeUpdate();
                
                response.sendRedirect("ChangePasswordServlet?msg=success");
            } else {
                response.sendRedirect("ChangePasswordServlet?msg=old_wrong");
            }
        } catch (Exception e) {
            e.printStackTrace();
            response.sendRedirect("ChangePasswordServlet?msg=error");
        }
    }
}