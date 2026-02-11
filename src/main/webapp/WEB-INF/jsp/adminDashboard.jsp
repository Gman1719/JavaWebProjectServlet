<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="utils.SessionManager" %>
<%
    // Security gate
    HttpSession sess = request.getSession(false);
    if(sess == null || !"admin".equals(sess.getAttribute("role"))) { 
        response.sendRedirect(request.getContextPath() + "/index.html"); 
        return; 
    }
%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Payroll Admin Dashboard</title>
    <link href="https://fonts.googleapis.com/css2?family=Inter:wght@300;400;500;600;700&display=swap" rel="stylesheet">
    <style>
        :root {
            --primary: #4f46e5;
            --sidebar-bg: #0f172a;
            --bg-body: #f8fafc;
            --text-main: #1e293b;
            --text-muted: #64748b;
            --sidebar-width: 260px;
        }

        * { margin: 0; padding: 0; box-sizing: border-box; }

        body {
            font-family: 'Inter', sans-serif;
            background-color: var(--bg-body);
            color: var(--text-main);
            display: flex;
            min-height: 100vh;
        }

        /* Sidebar Styling */
        .sidebar {
            width: var(--sidebar-width);
            background: var(--sidebar-bg);
            color: white;
            position: fixed;
            height: 100vh;
            display: flex;
            flex-direction: column;
        }

        .sidebar h2 {
            padding: 40px 30px;
            font-weight: 700;
            font-size: 1.1rem;
            letter-spacing: 1px;
            color: var(--primary);
            text-transform: uppercase;
            border-bottom: 1px solid rgba(255, 255, 255, 0.05);
        }

        .nav-links { list-style: none; padding: 20px 15px; }
        .nav-links a {
            display: block;
            padding: 14px 20px;
            color: #94a3b8;
            text-decoration: none;
            border-radius: 12px;
            font-size: 0.95rem;
            font-weight: 500;
            transition: 0.2s;
            margin-bottom: 4px;
        }

        .nav-links a:hover {
            background: rgba(255, 255, 255, 0.05);
            color: white;
        }

        /* Main Content */
        .main-content {
            margin-left: var(--sidebar-width);
            flex: 1;
            padding: 40px;
        }

        .header {
            display: flex;
            justify-content: space-between;
            align-items: center;
            margin-bottom: 40px;
        }

        .header h1 {
            font-size: 1.5rem;
            font-weight: 700;
            color: var(--text-main);
        }

        /* Card Grid */
        .card-grid {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(240px, 1fr));
            gap: 25px;
        }

        .card {
            background: white;
            padding: 30px;
            border-radius: 20px;
            text-decoration: none;
            color: inherit;
            display: flex;
            flex-direction: column;
            transition: all 0.3s ease;
            border: 1px solid #edf2f7;
            box-shadow: 0 4px 6px -1px rgba(0, 0, 0, 0.05);
        }

        .card:hover {
            transform: translateY(-5px);
            box-shadow: 0 20px 25px -5px rgba(0, 0, 0, 0.1);
        }

        .card h3 {
            margin: 0;
            color: var(--text-muted);
            font-size: 0.8rem;
            text-transform: uppercase;
            letter-spacing: 1px;
            font-weight: 600;
        }

        .card p {
            font-size: 1.8rem;
            font-weight: 800;
            color: var(--text-main);
            margin-top: 15px;
        }

        .logout-btn {
            background: #fee2e2;
            color: #ef4444;
            padding: 10px 20px;
            border-radius: 10px;
            text-decoration: none;
            font-weight: 600;
            font-size: 0.9rem;
            transition: 0.2s;
        }

        .logout-btn:hover { background: #fecaca; }

    </style>
</head>
<body>

<aside class="sidebar">
    <h2>Payroll Admin</h2>
    <div class="nav-links">
        <a href="ViewEmployees">View Employees</a>
        <a href="AddEmployee">Add Employee</a>
        <a href="PayrollServlet">Manage Payroll</a>
        <a href="LeaveRequestServlet">Leave Requests</a>
        <a href="LogoutServlet">Logout</a>
    </div>
</aside>

<main class="main-content">
    <div class="header">
        <h1>Welcome, Admin (${sessionScope.username})</h1>
        <a href="LogoutServlet" class="logout-btn">Logout</a>
    </div>

    <div class="card-grid">
        <a href="ViewEmployees" class="card" style="border-top: 4px solid #4f46e5;">
            <h3>Total Employees</h3>
            <p>${totalEmployees != null ? totalEmployees : 0}</p>
        </a>

        <div class="card" style="border-top: 4px solid #2980b9;">
            <h3>User Roles</h3>
            <p>${totalDept != null ? totalDept : 'Admin/Emp'}</p>
        </div>

        <a href="LeaveRequestServlet" class="card" style="border-top: 4px solid #f1c40f;">
            <h3>Pending Leaves</h3>
            <p>${pendingLeaves != null ? pendingLeaves : 0}</p>
        </a>

        <div class="card" style="border-top: 4px solid #27ae60;">
            <h3>Total Payroll</h3>
            <p>$${totalPayroll != null ? totalPayroll : '0.00'}</p>
        </div>

        <div class="card" style="border-top: 4px solid #e67e22;">
            <h3>On Leave Today</h3>
            <p>${onLeaveToday != null ? onLeaveToday : 0}</p>
        </div>

        <div class="card" style="border-top: 4px solid #c0392b;">
            <h3>System Status</h3>
            <p style="color: #27ae60;">Online</p>
        </div>
    </div>
</main>

</body>
</html>