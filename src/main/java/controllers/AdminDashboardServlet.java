package controllers;

import java.io.IOException;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

import utils.SessionManager;
import utils.DBConnection;

@WebServlet("/AdminDashboard")
public class AdminDashboardServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        
        // 1. Security Check
        if (!SessionManager.checkAccess(request, response, "admin")) {
            return; 
        }

        // 2. Fetch Dashboard Statistics
        try (Connection con = DBConnection.getConnection()) {
            
            // Query 1: Total Employees (Counting only those with 'employee' role)
            try (PreparedStatement ps = con.prepareStatement("SELECT COUNT(*) FROM users WHERE role='employee'")) {
                ResultSet rs = ps.executeQuery();
                request.setAttribute("totalEmployees", rs.next() ? rs.getInt(1) : 0);
            }

            // Query 2: Total Departments
            try (PreparedStatement ps = con.prepareStatement("SELECT COUNT(DISTINCT department) FROM users WHERE department IS NOT NULL AND department != ''")) {
                ResultSet rs = ps.executeQuery();
                request.setAttribute("totalDept", rs.next() ? rs.getInt(1) : 0);
            }

            // Query 3: Pending Leaves
            try (PreparedStatement ps = con.prepareStatement("SELECT COUNT(*) FROM leave_requests WHERE status='Pending'")) {
                ResultSet rs = ps.executeQuery();
                request.setAttribute("pendingLeaves", rs.next() ? rs.getInt(1) : 0);
            }

            // Query 4: Total Monthly Payroll Sum (Cumulative)
            try (PreparedStatement ps = con.prepareStatement("SELECT SUM(net_salary) FROM payrolls")) {
                ResultSet rs = ps.executeQuery();
                request.setAttribute("totalPayroll", rs.next() ? rs.getDouble(1) : 0.0);
            }

            // Query 5: On Leave Today (Employees currently within their approved leave dates)
            try (PreparedStatement ps = con.prepareStatement(
                "SELECT COUNT(*) FROM leave_requests WHERE status='Approved' AND CURRENT_DATE BETWEEN start_date AND end_date")) {
                ResultSet rs = ps.executeQuery();
                request.setAttribute("onLeaveToday", rs.next() ? rs.getInt(1) : 0);
            }

        } catch (SQLException e) {
            e.printStackTrace();
            // Optional: Pass an error message to the JSP
            request.setAttribute("dbError", "Database error: " + e.getMessage());
        }

        // 3. Forwarding to the protected JSP
        // Important: This path must match your file structure exactly
        request.getRequestDispatcher("/WEB-INF/jsp/adminDashboard.jsp").forward(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        doGet(request, response);
    }
}