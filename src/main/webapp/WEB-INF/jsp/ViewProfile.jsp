<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.sql.*, utils.DBConnection" %>
<%
    // Security Check
    String role = (String) session.getAttribute("role");
    if(role == null || !"employee".equals(role)) {
        response.sendRedirect("../index.html");
        return;
    }

    int userId = (int) session.getAttribute("userId");
    String username = "", email = "", dept = "", desig = "", phone = "", address = "", joinDate = "";
    double salary = 0;

    // Fetch latest data to ensure form is current
    try (Connection con = DBConnection.getConnection()) {
        PreparedStatement ps = con.prepareStatement("SELECT * FROM users WHERE id=?");
        ps.setInt(1, userId);
        ResultSet rs = ps.executeQuery();
        if(rs.next()) {
            username = rs.getString("username");
            email = rs.getString("email");
            dept = rs.getString("department");
            desig = rs.getString("designation");
            salary = rs.getDouble("salary");
            phone = rs.getString("phone");
            address = rs.getString("address");
            joinDate = rs.getString("joining_date");
        }
    } catch(Exception e) { e.printStackTrace(); }
%>

<!DOCTYPE html>
<html>
<head>
    <title>My Profile | Payroll System</title>
    <link rel="stylesheet" href="../css/employee.css">
    <style>
        .profile-container { max-width: 600px; margin: 40px auto; background: white; padding: 30px; border-radius: 12px; box-shadow: 0 10px 25px rgba(0,0,0,0.1); }
        .profile-container h2 { text-align: center; color: #2c3e50; margin-bottom: 25px; border-bottom: 2px solid #4facfe; padding-bottom: 10px; }
        
        .alert { padding: 10px; border-radius: 5px; margin-bottom: 20px; text-align: center; font-weight: bold; }
        .alert-success { background: #d4edda; color: #155724; border: 1px solid #c3e6cb; }
        .alert-error { background: #f8d7da; color: #721c24; border: 1px solid #f5c6cb; }

        .form-group { margin-bottom: 15px; }
        label { display: block; margin-bottom: 5px; font-weight: 600; color: #555; font-size: 0.9rem; }
        input { width: 100%; padding: 12px; border: 1px solid #ddd; border-radius: 6px; box-sizing: border-box; transition: 0.3s; }
        input[readonly] { background-color: #f8f9fa; color: #6c757d; cursor: not-allowed; border: 1px solid #eee; }
        input:focus { border-color: #4facfe; outline: none; box-shadow: 0 0 5px rgba(79, 172, 254, 0.3); }

        .btn-update { background: linear-gradient(to right, #4facfe 0%, #00f2fe 100%); color: white; cursor: pointer; border: none; font-size: 16px; font-weight: bold; margin-top: 20px; }
        .btn-update:hover { opacity: 0.9; transform: translateY(-1px); }
        .back-link { display: block; text-align: center; margin-top: 20px; color: #4facfe; text-decoration: none; font-size: 0.9rem; }
    </style>
</head>
<body>

<div class="profile-container">
    <h2>My Personal Profile</h2>

    <%-- Feedback Messages --%>
    <% String msg = request.getParameter("msg"); %>
    <% if("success".equals(msg)) { %>
        <div class="alert alert-success">✓ Profile updated successfully!</div>
    <% } else if("error".equals(msg)) { %>
        <div class="alert alert-error">✗ Failed to update profile.</div>
    <% } %>

    <form action="UpdateProfileServlet" method="post">
        <div class="form-group">
            <label>Username (Identity)</label>
            <input type="text" value="<%= username %>" readonly>
        </div>

        <div class="form-group">
            <label>Email Address</label>
            <input type="email" value="<%= email %>" readonly>
        </div>

        <div style="display: flex; gap: 15px;">
            <div class="form-group" style="flex: 1;">
                <label>Department</label>
                <input type="text" value="<%= dept %>" readonly>
            </div>
            <div class="form-group" style="flex: 1;">
                <label>Designation</label>
                <input type="text" value="<%= desig %>" readonly>
            </div>
        </div>

        <div style="display: flex; gap: 15px;">
            <div class="form-group" style="flex: 1;">
                <label>Base Salary</label>
                <input type="text" value="$<%= String.format("%.2f", salary) %>" readonly>
            </div>
            <div class="form-group" style="flex: 1;">
                <label>Joining Date</label>
                <input type="text" value="<%= joinDate %>" readonly>
            </div>
        </div>

        <hr style="border: 0; border-top: 1px solid #eee; margin: 20px 0;">

        <div class="form-group">
            <label>Phone Number (Editable)</label>
            <input type="text" name="phone" value="<%= (phone != null) ? phone : "" %>" placeholder="Enter phone number" required>
        </div>

        <div class="form-group">
            <label>Residential Address (Editable)</label>
            <input type="text" name="address" value="<%= (address != null) ? address : "" %>" placeholder="Enter home address" required>
        </div>

        <input type="submit" value="Save Changes" class="btn-update">
    </form>
    
    <a href="EmployeeDashboard" class="back-link">← Back to Dashboard</a>
</div>

</body>
</html>