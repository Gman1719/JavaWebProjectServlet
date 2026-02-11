package controllers;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import java.io.IOException;
import java.sql.*;
import utils.DBConnection;

@WebServlet("/UpdateProfileServlet")
public class UpdateProfileServlet extends HttpServlet {
    protected void doPost(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        
        HttpSession session = request.getSession(false);
        if (session == null || !"employee".equals(session.getAttribute("role"))) {
            response.sendRedirect("../index.html");
            return;
        }

        int userId = (int) session.getAttribute("userId");
        String phone = request.getParameter("phone");
        String address = request.getParameter("address");

        try (Connection con = DBConnection.getConnection()) {
            String sql = "UPDATE users SET phone = ?, address = ? WHERE id = ?";
            PreparedStatement ps = con.prepareStatement(sql);
            ps.setString(1, phone);
            ps.setString(2, address);
            ps.setInt(3, userId);

            int result = ps.executeUpdate();

            if (result > 0) {
                // Success: Redirect back with a success message
                response.sendRedirect("ViewProfile.jsp?msg=success");
            } else {
                response.sendRedirect("ViewProfile.jsp?msg=error");
            }
        } catch (Exception e) {
            e.printStackTrace();
            response.sendRedirect("ViewProfile.jsp?msg=exception");
        }
    }
}