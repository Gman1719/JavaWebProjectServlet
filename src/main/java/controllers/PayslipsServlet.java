package controllers;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import java.io.IOException;
import java.sql.*;
import java.util.*;
import utils.DBConnection;
import utils.SessionManager;

@WebServlet("/Payslips")
public class PayslipsServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        
        // 1. SECURITY: Verify user role via SessionManager
        if (!SessionManager.checkAccess(request, response, "employee")) {
            return; // SessionManager handles the redirect to index.html
        }

        // 2. RETRIEVAL: Get logged-in user ID
        int userId = SessionManager.getUserId(request);
        List<Map<String, Object>> payslipList = new ArrayList<>();

        // 3. DATABASE LOGIC: Fetch records matching the SQL schema provided
        String sql = "SELECT month, basic_salary, allowances, deductions, net_salary " +
                     "FROM payrolls WHERE user_id = ? ORDER BY id DESC";

        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {
            
            ps.setInt(1, userId);
            
            try (ResultSet rs = ps.executeQuery()) {
                while (rs.next()) {
                    Map<String, Object> slip = new HashMap<>();
                    // Map database column names strictly to your SQL script
                    slip.put("month", rs.getString("month"));
                    slip.put("basic", rs.getDouble("basic_salary"));
                    slip.put("allowances", rs.getDouble("allowances"));
                    slip.put("deductions", rs.getDouble("deductions"));
                    slip.put("net", rs.getDouble("net_salary"));
                    
                    payslipList.add(slip);
                }
            }
            
            // 4. VIEW DATA: Forward list to JSP
            request.setAttribute("payslips", payslipList);
            request.getRequestDispatcher("/WEB-INF/jsp/Payslips.jsp").forward(request, response);

        } catch (Exception e) {
            // Logs detailed error for debugging
            e.printStackTrace(); 
            // Redirects to dashboard with a clear error message in the URL
            response.sendRedirect(request.getContextPath() + "/EmployeeDashboard?error=payslip_load_failed");
        }
    }
}