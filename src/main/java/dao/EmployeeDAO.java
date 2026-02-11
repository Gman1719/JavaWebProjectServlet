package dao;

import java.sql.*;
import java.util.ArrayList;
import java.util.List;
import models.Employee;
import utils.DBConnection;

public class EmployeeDAO {
    
    public boolean addEmployee(Employee emp) throws Exception {
        // Includes all 9 fields from your SQL schema
        String sql = "INSERT INTO users (username, email, password, role, department, designation, salary, phone, address) VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?)";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setString(1, emp.getName());
            ps.setString(2, emp.getEmail());
            ps.setString(3, emp.getPassword());
            ps.setString(4, emp.getRole());
            ps.setString(5, emp.getDepartment());
            ps.setString(6, emp.getDesignation());
            ps.setDouble(7, emp.getSalary());
            ps.setString(8, emp.getPhone()); // Will handle null/empty from Servlet
            ps.setString(9, emp.getAddress()); // Will handle null/empty from Servlet
            return ps.executeUpdate() > 0;
        }
    }

    public List<Employee> getAllEmployees() throws Exception {
        List<Employee> list = new ArrayList<>();
        String sql = "SELECT id, username, email, department, designation, salary, phone, address FROM users WHERE role='employee' ORDER BY id DESC";
        try (Connection conn = DBConnection.getConnection();
             Statement st = conn.createStatement();
             ResultSet rs = st.executeQuery(sql)) {
            while (rs.next()) {
                Employee e = new Employee();
                e.setId(rs.getInt("id"));
                e.setName(rs.getString("username"));
                e.setEmail(rs.getString("email"));
                e.setDepartment(rs.getString("department"));
                e.setDesignation(rs.getString("designation"));
                e.setSalary(rs.getDouble("salary"));
                e.setPhone(rs.getString("phone"));
                e.setAddress(rs.getString("address"));
                list.add(e);
            }
        }
        return list;
    }

    public Employee getEmployeeById(int id) throws Exception {
        String sql = "SELECT * FROM users WHERE id = ?";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setInt(1, id);
            try (ResultSet rs = ps.executeQuery()) {
                if (rs.next()) {
                    Employee e = new Employee();
                    e.setId(rs.getInt("id"));
                    e.setName(rs.getString("username"));
                    e.setEmail(rs.getString("email"));
                    e.setDepartment(rs.getString("department"));
                    e.setDesignation(rs.getString("designation"));
                    e.setSalary(rs.getDouble("salary"));
                    e.setPhone(rs.getString("phone"));
                    e.setAddress(rs.getString("address"));
                    return e;
                }
            }
        }
        return null;
    }

    public boolean updateEmployee(Employee emp) {
        // Updated to ensure all fields required by your schema are handled
        String sql = "UPDATE users SET username=?, email=?, department=?, designation=?, salary=?, phone=?, address=? WHERE id=?";
        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {
            ps.setString(1, emp.getName());
            ps.setString(2, emp.getEmail());
            ps.setString(3, emp.getDepartment());
            ps.setString(4, emp.getDesignation());
            ps.setDouble(5, emp.getSalary());
            ps.setString(6, emp.getPhone());
            ps.setString(7, emp.getAddress());
            ps.setInt(8, emp.getId());
            return ps.executeUpdate() > 0;
        } catch (Exception e) {
            e.printStackTrace();
            return false;
        }
    }

    public boolean deleteEmployee(int id) throws Exception {
        String sql = "DELETE FROM users WHERE id = ?";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setInt(1, id);
            return ps.executeUpdate() > 0;
        }
    }
}