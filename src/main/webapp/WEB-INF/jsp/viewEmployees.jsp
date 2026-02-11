<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.util.List, models.Employee" %>
<%
    // Security Gate
    HttpSession sess = request.getSession(false);
    if (sess == null || !"admin".equals(sess.getAttribute("role"))) {
        response.sendRedirect(request.getContextPath() + "/index.html");
        return;
    }

    // Capture messages sent from ViewEmployeesServlet
    String successMsg = (String) request.getAttribute("successMessage");
%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Employee Directory | Admin Portal</title>
    <link href="https://fonts.googleapis.com/css2?family=Inter:wght@300;400;500;600;700;800&display=swap" rel="stylesheet">
    <style>
        :root {
            --primary: #4f46e5;
            --primary-dark: #4338ca;
            --sidebar: #020617;
            --bg: #f8fafc;
            --text: #0f172a;
            --muted: #64748b;
            --white: #ffffff;
            --border: #e2e8f0;
            --success: #10b981;
            --danger: #ef4444;
        }

        * { margin: 0; padding: 0; box-sizing: border-box; }

        body { 
            font-family: 'Inter', sans-serif; 
            background: var(--bg); 
            display: flex; 
            min-height: 100vh; 
            color: var(--text);
        }

        /* ===== SIDEBAR ===== */
        .sidebar {
            width: 260px;
            background: var(--sidebar);
            color: white;
            position: fixed;
            height: 100vh;
            padding: 40px 20px;
            display: flex;
            flex-direction: column;
            z-index: 100;
        }
        .sidebar-header {
            font-weight: 800;
            letter-spacing: 2px;
            font-size: .75rem;
            color: #818cf8;
            margin-bottom: 50px;
            padding-left: 18px;
            text-transform: uppercase;
        }
        .nav-links a {
            display: flex;
            align-items: center;
            padding: 14px 18px;
            margin-bottom: 8px;
            border-radius: 12px;
            color: #94a3b8;
            text-decoration: none;
            font-size: 0.9rem;
            font-weight: 500;
            transition: all 0.2s ease;
        }
        .nav-links a:hover, .nav-links a.active {
            background: rgba(255, 255, 255, 0.06);
            color: white;
        }

        /* ===== TOP HEADER ===== */
        .top-header {
            width: calc(100% - 260px);
            margin-left: 260px;
            height: 70px;
            background: white;
            border-bottom: 1px solid var(--border);
            display: flex;
            justify-content: space-between;
            align-items: center;
            padding: 0 40px;
            position: fixed;
            top: 0;
            z-index: 99;
        }
        .logout-top {
            color: #ef4444;
            text-decoration: none;
            font-size: 0.85rem;
            font-weight: 700;
            padding: 8px 16px;
            border-radius: 8px;
            border: 1px solid #fee2e2;
            background: #fef2f2;
            transition: 0.2s;
        }
        .logout-top:hover { background: #fee2e2; }

        /* ===== MAIN CONTENT ===== */
        .main-content {
            margin-left: 260px;
            width: calc(100% - 260px);
            padding-top: 70px;
        }

        .container {
            max-width: 1100px;
            margin: 40px auto;
            padding: 0 30px;
        }

        .table-header-row {
            display: flex;
            justify-content: space-between;
            align-items: flex-end;
            margin-bottom: 25px;
        }

        .section-label {
            font-size: .7rem;
            font-weight: 800;
            color: var(--primary);
            letter-spacing: 1.5px;
            text-transform: uppercase;
        }

        .page-title {
            font-size: 1.6rem;
            font-weight: 800;
            letter-spacing: -0.025em;
        }

        .add-btn {
            background: var(--primary);
            color: white;
            padding: 12px 24px;
            border-radius: 12px;
            text-decoration: none;
            font-weight: 700;
            font-size: 0.9rem;
            transition: 0.2s;
            box-shadow: 0 4px 12px rgba(79, 70, 229, 0.2);
        }
        .add-btn:hover {
            background: var(--primary-dark);
            transform: translateY(-1px);
        }

        /* Alert Toast */
        .alert {
            background: #f0fdf4;
            border: 1px solid #dcfce7;
            padding: 16px 24px;
            border-radius: 12px;
            color: #166534;
            font-size: 0.9rem;
            font-weight: 500;
            margin-bottom: 30px;
        }

        /* Table Card */
        .table-card {
            background: var(--white);
            border-radius: 24px;
            overflow: hidden;
            border: 1px solid var(--border);
            box-shadow: 0 1px 3px 0 rgba(0, 0, 0, 0.05);
        }

        table { width: 100%; border-collapse: collapse; }
        th { 
            text-align: left; 
            padding: 16px 24px; 
            background: #fcfcfd; 
            color: var(--muted);
            font-size: 0.65rem;
            text-transform: uppercase;
            letter-spacing: 1px;
            border-bottom: 1px solid var(--border);
        }
        td { padding: 20px 24px; border-bottom: 1px solid #f8fafc; font-size: 0.9rem; }
        tr:last-child td { border-bottom: none; }
        
        .emp-name { font-weight: 700; color: var(--text); }
        .emp-email { color: var(--muted); font-size: 0.8rem; margin-top: 2px; }

        .dept-badge {
            display: inline-block;
            padding: 4px 10px;
            background: #eff6ff;
            color: #1e40af;
            border-radius: 6px;
            font-size: 0.75rem;
            font-weight: 700;
        }

        .salary-text { 
            font-weight: 700; 
            color: var(--success); 
        }

        /* Action Buttons */
        .action-btns { display: flex; gap: 8px; }
        .btn {
            padding: 8px 14px;
            border-radius: 8px;
            text-decoration: none;
            font-size: 0.8rem;
            font-weight: 700;
            transition: 0.2s;
        }
        .btn-edit { background: #f1f5f9; color: var(--text); }
        .btn-edit:hover { background: var(--border); }
        
        .btn-remove { background: #fff1f2; color: var(--danger); }
        .btn-remove:hover { background: #fee2e2; }

        @media (max-width: 900px) {
            .sidebar { display: none; }
            .top-header, .main-content { width: 100%; margin-left: 0; }
        }
    </style>
</head>
<body>

    <aside class="sidebar">
        <div class="sidebar-header">Admin Portal</div>
        <nav class="nav-links">
            <a href="AdminDashboard">Overview</a>
            <a href="ViewEmployees" class="active">Manage Employees</a>
            <a href="PayrollProcessing">Payroll</a>
            <a href="ChangePasswordServlet">Change Password</a>
        </nav>
    </aside>

    <header class="top-header">
        <div style="font-size: 0.9rem; color: var(--muted); font-weight: 500;">
            Management / <strong>Employee Directory</strong>
        </div>
        <a href="LogoutServlet" class="logout-top">Logout</a>
    </header>

    <main class="main-content">
        <div class="container">
            <div class="table-header-row">
                <div>
                    <span class="section-label">Organization</span>
                    <h2 class="page-title">Employee Directory</h2>
                </div>
                <a href="AddEmployee" class="add-btn">Register New Employee</a>
            </div>

            <% if (successMsg != null) { %>
                <div class="alert">
                    <%= successMsg %>
                </div>
            <% } %>

            <div class="table-card">
                <table>
                    <thead>
                        <tr>
                            <th>ID</th>
                            <th>Employee Details</th>
                            <th>Department & Role</th>
                            <th>Salary</th>
                            <th>Actions</th>
                        </tr>
                    </thead>
                    <tbody>
                        <%
                            List<Employee> list = (List<Employee>) request.getAttribute("employeeList");
                            if (list != null && !list.isEmpty()) {
                                for (Employee emp : list) {
                        %>
                        <tr>
                            <td style="color: var(--muted); font-weight: 600;">#<%= emp.getId() %></td>
                            <td>
                                <div class="emp-name"><%= emp.getName() %></div>
                                <div class="emp-email"><%= emp.getEmail() %></div>
                            </td>
                            <td>
                                <span class="dept-badge"><%= emp.getDepartment() %></span>
                                <div style="font-size: 0.75rem; color: var(--muted); margin-top: 4px;"><%= emp.getDesignation() %></div>
                            </td>
                            <td class="salary-text">$<%= String.format("%.2f", emp.getSalary()) %></td>
                            <td>
                                <div class="action-btns">
                                    <a href="UpdateEmployee?id=<%= emp.getId() %>" class="btn btn-edit">Edit</a>
                                    <a href="DeleteEmployee?id=<%= emp.getId() %>" class="btn btn-remove" 
                                       onclick="return confirm('Are you sure you want to remove this employee?')">Remove</a>
                                </div>
                            </td>
                        </tr>
                        <% 
                                }
                            } else { 
                        %>
                        <tr>
                            <td colspan="5" style="text-align:center; padding: 80px; color: var(--muted);">
                                <div style="font-size: 1.1rem; font-weight: 500;">No employee records found.</div>
                                <div style="font-size: 0.85rem; margin-top: 4px;">Click the button above to register your first employee.</div>
                            </td>
                        </tr>
                        <% } %>
                    </tbody>
                </table>
            </div>
        </div>
    </main>

</body>
</html>