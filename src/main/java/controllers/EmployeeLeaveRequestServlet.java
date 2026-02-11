package controllers;

import utils.DBConnection;
import java.io.IOException;
import java.sql.*;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;

/**
 * Controller for Employees to view their own leave history and submit new requests.
 */
@WebServlet("/EmployeeLeaveRequest") 
public class EmployeeLeaveRequestServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        
        HttpSession session = request.getSession(false);
        
        // 1. Security Check
        if (session == null || !"employee".equals(session.getAttribute("role"))) {
            response.sendRedirect(request.getContextPath() + "/index.html");
            return;
        }

        // 2. Forward to the private JSP
        request.getRequestDispatcher("/WEB-INF/jsp/LeaveRequest.jsp").forward(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession(false);
        if (session == null || !"employee".equals(session.getAttribute("role"))) {
            response.sendRedirect(request.getContextPath() + "/index.html");
            return;
        }

        int userId = (int) session.getAttribute("userId");
        String start = request.getParameter("start_date");
        String end = request.getParameter("end_date");
        String reason = request.getParameter("reason");

        // 3. Database operation
        try (Connection con = DBConnection.getConnection()) {
            // 'status' defaults to 'Pending' in your SQL schema, but we set it explicitly for clarity
            String sql = "INSERT INTO leave_requests(user_id, start_date, end_date, reason, status) VALUES(?,?,?,?,'Pending')";
            try (PreparedStatement ps = con.prepareStatement(sql)) {
                ps.setInt(1, userId);
                ps.setDate(2, java.sql.Date.valueOf(start));
                ps.setDate(3, java.sql.Date.valueOf(end));
                ps.setString(4, reason);
                ps.executeUpdate();
            }

            // 4. Redirect to the GET method (Success)
            response.sendRedirect(request.getContextPath() + "/EmployeeLeaveRequest?success=1");
            
        } catch (Exception e) {
            e.printStackTrace();
            // Redirect to the GET method (Error)
            response.sendRedirect(request.getContextPath() + "/EmployeeLeaveRequest?error=1");
        }
    }
}