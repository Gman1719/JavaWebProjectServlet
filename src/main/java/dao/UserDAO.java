package dao;

import java.sql.*;
import java.util.HashMap;
import java.util.Map;
import utils.DBConnection;

public class UserDAO {
    
    // Validate and return User ID if valid, else return -1
    public int validateAndGetId(String username, String password, String role) throws Exception {
        String sql = "SELECT id FROM users WHERE username = ? AND password = ? AND role = ?";
        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {
            ps.setString(1, username);
            ps.setString(2, password);
            ps.setString(3, role);
            try (ResultSet rs = ps.executeQuery()) {
                if (rs.next()) return rs.getInt("id");
            }
        }
        return -1;
    }

    public Map<String, Object> getEmployeeStats(int userId) throws Exception {
        Map<String, Object> stats = new HashMap<>();
        String sql = "SELECT " +
            "(SELECT net_salary FROM payrolls WHERE user_id = ? ORDER BY id DESC LIMIT 1) as latestSalary, " +
            "(SELECT COUNT(*) FROM leave_requests WHERE user_id = ? AND status = 'Pending') as pendingLeaves, " +
            "(SELECT COUNT(*) FROM leave_requests WHERE user_id = ? AND status = 'Approved') as approvedLeaves, " +
            "(SELECT COUNT(*) FROM attendance WHERE user_id = ? AND status = 'Present') as present, " +
            "(SELECT COUNT(*) FROM attendance WHERE user_id = ? AND status = 'Absent') as absent";

        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {
            for(int i = 1; i <= 5; i++) ps.setInt(i, userId);
            try (ResultSet rs = ps.executeQuery()) {
                if (rs.next()) {
                    stats.put("latestSalary", rs.getDouble("latestSalary"));
                    stats.put("pendingLeaves", rs.getInt("pendingLeaves"));
                    stats.put("approvedLeaves", rs.getInt("approvedLeaves"));
                    stats.put("present", rs.getInt("present"));
                    stats.put("absent", rs.getInt("absent"));
                }
            }
        }
        return stats;
    }
}