package dao;

import java.sql.*;
import java.util.ArrayList;
import java.util.List;
import models.LeaveRequest;
import utils.DBConnection;

public class LeaveRequestDAO {
    
    public List<LeaveRequest> getAllLeaves() throws Exception {
        List<LeaveRequest> list = new ArrayList<>();
        // Using a JOIN to fetch the employee name for the dashboard
        String sql = "SELECT lr.*, u.username FROM leave_requests lr JOIN users u ON lr.user_id = u.id ORDER BY lr.id DESC";
        
        try (Connection conn = DBConnection.getConnection();
             Statement st = conn.createStatement();
             ResultSet rs = st.executeQuery(sql)) {
            while (rs.next()) {
                LeaveRequest lr = new LeaveRequest();
                lr.setId(rs.getInt("id"));
                lr.setEmployeeId(rs.getInt("user_id")); // FIX: matching 'user_id'
                lr.setStartDate(rs.getDate("start_date"));
                lr.setEndDate(rs.getDate("end_date"));
                lr.setReason(rs.getString("reason"));
                lr.setStatus(rs.getString("status"));
                list.add(lr);
            }
        }
        return list;
    }

    public boolean updateLeaveStatus(int requestId, String status) throws Exception {
        String sql = "UPDATE leave_requests SET status = ? WHERE id = ?";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setString(1, status);
            ps.setInt(2, requestId);
            return ps.executeUpdate() > 0;
        }
    }
}