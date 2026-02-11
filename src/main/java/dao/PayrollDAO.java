package dao;

import java.sql.*;
import java.util.ArrayList;
import java.util.List;
import models.Payroll;
import utils.DBConnection;

public class PayrollDAO {
    
    public boolean generatePayroll(Payroll p) throws Exception {
        // Business logic for net salary calculation
        double netSalary = p.getBasicSalary() + p.getAllowances() - p.getDeductions();
        
        // FIX: Column name is 'user_id' based on your SQL script
        String sql = "INSERT INTO payrolls (user_id, month, basic_salary, deductions, allowances, net_salary) VALUES (?, ?, ?, ?, ?, ?)";
        
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setInt(1, p.getEmployeeId());
            ps.setString(2, p.getMonth());
            ps.setDouble(3, p.getBasicSalary());
            ps.setDouble(4, p.getDeductions());
            ps.setDouble(5, p.getAllowances());
            ps.setDouble(6, netSalary);
            return ps.executeUpdate() > 0;
        }
    }

    public List<Payroll> getAllPayrolls() throws Exception {
        List<Payroll> list = new ArrayList<>();
        // Using a JOIN to get the username for display purposes
        String sql = "SELECT p.*, u.username FROM payrolls p JOIN users u ON p.user_id = u.id ORDER BY p.id DESC";
        
        try (Connection conn = DBConnection.getConnection();
             Statement st = conn.createStatement();
             ResultSet rs = st.executeQuery(sql)) {
            while (rs.next()) {
                Payroll p = new Payroll();
                p.setId(rs.getInt("id"));
                p.setEmployeeId(rs.getInt("user_id")); // FIX: matching 'user_id'
                p.setMonth(rs.getString("month"));
                p.setBasicSalary(rs.getDouble("basic_salary"));
                p.setDeductions(rs.getDouble("deductions"));
                p.setAllowances(rs.getDouble("allowances"));
                p.setNetSalary(rs.getDouble("net_salary"));
                list.add(p);
            }
        }
        return list;
    }
}