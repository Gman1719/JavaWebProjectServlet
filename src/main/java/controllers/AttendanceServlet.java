package controllers;

import java.io.IOException;
import java.sql.*;
import java.time.LocalTime;
import java.util.*;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;

import utils.DBConnection;
import utils.SessionManager;
import models.AttendanceSummary;

@WebServlet("/Attendance")
public class AttendanceServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;
    
    // Define office start time (e.g., 09:00 AM)
    private static final LocalTime OFFICE_START_TIME = LocalTime.of(9, 0);

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        
        if (!SessionManager.checkAccess(request, response, "employee")) return;

        int userId = SessionManager.getUserId(request);
        List<Map<String, String>> attendanceList = new ArrayList<>();
        AttendanceSummary summary = new AttendanceSummary();
        String todayStatus = "Not Logged";

        try (Connection con = DBConnection.getConnection()) {
            // Simplified SQL: Always fetch the full history for the user
            String sql = "SELECT date, check_in, check_out, status FROM attendance WHERE user_id = ? ORDER BY date DESC";

            try (PreparedStatement ps = con.prepareStatement(sql)) {
                ps.setInt(1, userId);
                
                try (ResultSet rs = ps.executeQuery()) {
                    while (rs.next()) {
                        Map<String, String> row = new HashMap<>();
                        String dateStr = rs.getString("date");
                        String status = rs.getString("status") != null ? rs.getString("status") : "Absent";
                        
                        row.put("date", dateStr);
                        row.put("check_in", rs.getString("check_in") != null ? rs.getString("check_in") : "--:--");
                        row.put("check_out", rs.getString("check_out") != null ? rs.getString("check_out") : "--:--");
                        row.put("status", status);
                        attendanceList.add(row);

                        // Button logic: Is there a record for today?
                        if (dateStr.equals(java.time.LocalDate.now().toString())) {
                            if (rs.getString("check_out") != null) todayStatus = "Completed";
                            else if (rs.getString("check_in") != null) todayStatus = "In";
                        }

                        // Aggregate Stats for the Dashboard Cards
                        summary.totalDays++;
                        if (status.equalsIgnoreCase("Present") || status.equalsIgnoreCase("Late")) summary.present++;
                        if (status.equalsIgnoreCase("Late")) summary.late++;
                    }
                }
            }
            
            if (summary.totalDays > 0) {
                summary.percentage = ((double) summary.present / summary.totalDays) * 100;
            }

            request.setAttribute("attendanceList", attendanceList);
            request.setAttribute("summary", summary);
            request.setAttribute("todayStatus", todayStatus);
            request.getRequestDispatcher("/WEB-INF/jsp/Attendance.jsp").forward(request, response);

        } catch (SQLException e) {
            e.printStackTrace();
            response.sendRedirect(request.getContextPath() + "/EmployeeDashboard?error=db");
        }
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        
        int userId = SessionManager.getUserId(request);
        String action = request.getParameter("action");
        LocalTime currentTime = LocalTime.now();

        try (Connection con = DBConnection.getConnection()) {
            if ("clockIn".equals(action)) {
                // Determine status automatically
                String status = currentTime.isAfter(OFFICE_START_TIME) ? "Late" : "Present";
                
                String sql = "INSERT INTO attendance (user_id, date, check_in, status) " +
                             "VALUES (?, CURDATE(), CURTIME(), ?) " +
                             "ON DUPLICATE KEY UPDATE check_in = IFNULL(check_in, CURTIME())";
                
                try (PreparedStatement ps = con.prepareStatement(sql)) {
                    ps.setInt(1, userId);
                    ps.setString(2, status);
                    ps.executeUpdate();
                }
            } else if ("clockOut".equals(action)) {
                String sql = "UPDATE attendance SET check_out = CURTIME() WHERE user_id = ? AND date = CURDATE()";
                try (PreparedStatement ps = con.prepareStatement(sql)) {
                    ps.setInt(1, userId);
                    ps.executeUpdate();
                }
            }
        } catch (SQLException e) {
            e.printStackTrace();
            response.sendRedirect("Attendance?error=db_fail");
            return;
        }
        response.sendRedirect("Attendance");
    }
}