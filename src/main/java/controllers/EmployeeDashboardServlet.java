package controllers;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import java.io.IOException;
import java.sql.*;
import utils.DBConnection;

@WebServlet("/EmployeeDashboard")
public class EmployeeDashboardServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;

    protected void doGet(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        
        HttpSession session = request.getSession(false);
        
        // 1. Safety Check
        if (session == null || session.getAttribute("userId") == null) {
            response.sendRedirect(request.getContextPath() + "/index.html");
            return;
        }

        int userId = (Integer) session.getAttribute("userId");

        try (Connection con = DBConnection.getConnection()) {
            
            // 2. Fetch Profile Info (Username, Dept, Desig)
            String userQuery = "SELECT username, department, designation FROM users WHERE id = ?";
            try (PreparedStatement ps = con.prepareStatement(userQuery)) {
                ps.setInt(1, userId);
                ResultSet rs = ps.executeQuery();
                if (rs.next()) {
                    request.setAttribute("empName", rs.getString("username"));
                    request.setAttribute("empDept", rs.getString("department"));
                    request.setAttribute("empDesig", rs.getString("designation"));
                }
            }

            // 3. Fetch Quick Stats - Latest Net Salary
            String salaryQuery = "SELECT net_salary FROM payrolls WHERE user_id = ? ORDER BY id DESC LIMIT 1";
            try (PreparedStatement ps = con.prepareStatement(salaryQuery)) {
                ps.setInt(1, userId);
                ResultSet rs = ps.executeQuery();
                request.setAttribute("latestSalary", rs.next() ? rs.getDouble("net_salary") : 0.0);
            }

            // 4. Fetch Quick Stats - Pending Leaves
            String pendingQuery = "SELECT COUNT(*) FROM leave_requests WHERE user_id = ? AND status = 'Pending'";
            try (PreparedStatement ps = con.prepareStatement(pendingQuery)) {
                ps.setInt(1, userId);
                ResultSet rs = ps.executeQuery();
                request.setAttribute("pendingLeaves", rs.next() ? rs.getInt(1) : 0);
            }

            // 5. Fetch Quick Stats - Approved Leaves
            String approvedQuery = "SELECT COUNT(*) FROM leave_requests WHERE user_id = ? AND status = 'Approved'";
            try (PreparedStatement ps = con.prepareStatement(approvedQuery)) {
                ps.setInt(1, userId);
                ResultSet rs = ps.executeQuery();
                request.setAttribute("approvedLeaves", rs.next() ? rs.getInt(1) : 0);
            }

            // 6. Fetch Quick Stats - Days Present
            String attendanceQuery = "SELECT COUNT(*) FROM attendance WHERE user_id = ? AND status = 'Present'";
            try (PreparedStatement ps = con.prepareStatement(attendanceQuery)) {
                ps.setInt(1, userId);
                ResultSet rs = ps.executeQuery();
                request.setAttribute("present", rs.next() ? rs.getInt(1) : 0);
            }

            // 7. Forward to JSP
            request.getRequestDispatcher("/WEB-INF/jsp/EmployeeDashboard.jsp").forward(request, response);

        } catch (Exception e) {
            e.printStackTrace();
            response.sendRedirect(request.getContextPath() + "/index.html?error=server");
        }
    }
}