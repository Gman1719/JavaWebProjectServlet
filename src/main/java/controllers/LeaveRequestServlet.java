package controllers;

import java.io.IOException;
import java.sql.*;
import java.util.ArrayList;
import java.util.List;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;

import models.LeaveRequest;
import utils.DBConnection;
import utils.SessionManager;

@WebServlet("/LeaveRequestServlet")
public class LeaveRequestServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        
        // 1. CENTRALIZED SECURITY CHECK
        // Uses your SessionManager to verify 'admin' role and prevent cache leaks
        if (!SessionManager.checkAccess(request, response, "admin")) {
            return;
        }

        String action = request.getParameter("action");
        String idStr = request.getParameter("id");

        try (Connection con = DBConnection.getConnection()) {
            
            // 2. PROCESS APPROVAL/REJECTION
            if (action != null && idStr != null) {
                processLeaveAction(request, response, con, action, idStr);
                return; // Stop execution here as processLeaveAction handles the redirect
            }

            // 3. FETCH DATA FOR VIEWING
            fetchAndDisplayLeaves(request, response, con);

        } catch (Exception e) {
            e.printStackTrace();
            response.sendRedirect(request.getContextPath() + "/AdminDashboard?error=db_error");
        }
    }

    /**
     * Handles the logic for updating a leave status.
     */
    private void processLeaveAction(HttpServletRequest request, HttpServletResponse response, 
                                    Connection con, String action, String idStr) throws IOException {
        try {
            int requestId = Integer.parseInt(idStr);
            String newStatus = action.equalsIgnoreCase("approve") ? "Approved" : "Rejected";

            // Only update if currently 'Pending' to maintain data integrity
            String sql = "UPDATE leave_requests SET status = ? WHERE id = ? AND status = 'Pending'";
            
            try (PreparedStatement ps = con.prepareStatement(sql)) {
                ps.setString(1, newStatus);
                ps.setInt(2, requestId);
                int rows = ps.executeUpdate();

                String msg = (rows > 0) ? "success" : "already_processed";
                response.sendRedirect(request.getContextPath() + "/LeaveRequestServlet?msg=" + msg);
            }
        } catch (NumberFormatException | SQLException e) {
            response.sendRedirect(request.getContextPath() + "/LeaveRequestServlet?error=invalid_request");
        }
    }

    /**
     * Fetches the list of leave requests and forwards to the JSP.
     */
    private void fetchAndDisplayLeaves(HttpServletRequest request, HttpServletResponse response, 
                                       Connection con) throws ServletException, IOException, SQLException {
        
        List<LeaveRequest> leaveList = new ArrayList<>();
        // JOIN query to get the employee username directly from the users table
        String sql = "SELECT lr.*, u.username FROM leave_requests lr " +
                     "JOIN users u ON lr.user_id = u.id ORDER BY lr.id DESC";
        
        try (PreparedStatement ps = con.prepareStatement(sql);
             ResultSet rs = ps.executeQuery()) {
            
            while (rs.next()) {
                LeaveRequest lr = new LeaveRequest();
                lr.setId(rs.getInt("id"));
                lr.setEmployeeId(rs.getInt("user_id"));
                lr.setEmployeeName(rs.getString("username"));
                lr.setStartDate(rs.getDate("start_date"));
                lr.setEndDate(rs.getDate("end_date"));
                lr.setReason(rs.getString("reason") != null ? rs.getString("reason") : "N/A");
                lr.setStatus(rs.getString("status"));
                leaveList.add(lr);
            }
        }
        
        request.setAttribute("leaveList", leaveList);
        request.getRequestDispatcher("/WEB-INF/jsp/viewLeaves.jsp").forward(request, response);
    }
}