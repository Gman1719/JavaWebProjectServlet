<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.util.List, models.Payroll" %>
<%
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
    <title>Payroll Management | Admin Portal</title>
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
        body { font-family: 'Inter', sans-serif; background: var(--bg); display: flex; min-height: 100vh; color: var(--text); }

        /* ===== SIDEBAR ===== */
        .sidebar {
            width: 260px; background: var(--sidebar); color: white; position: fixed;
            height: 100vh; padding: 40px 20px; display: flex; flex-direction: column; z-index: 100;
        }
        .sidebar-header {
            font-weight: 800; letter-spacing: 2px; font-size: .75rem; color: #818cf8;
            margin-bottom: 50px; padding-left: 18px; text-transform: uppercase;
        }
        .nav-links a {
            display: flex; align-items: center; padding: 14px 18px; margin-bottom: 8px;
            border-radius: 12px; color: #94a3b8; text-decoration: none; font-size: 0.9rem;
            font-weight: 500; transition: all 0.2s ease;
        }
        .nav-links a:hover, .nav-links a.active { background: rgba(255, 255, 255, 0.06); color: white; }

        /* ===== TOP HEADER ===== */
        .top-header {
            width: calc(100% - 260px); margin-left: 260px; height: 70px; background: white;
            border-bottom: 1px solid var(--border); display: flex; justify-content: space-between;
            align-items: center; padding: 0 40px; position: fixed; top: 0; z-index: 99;
        }
        .logout-top {
            color: #ef4444; text-decoration: none; font-size: 0.85rem; font-weight: 700;
            padding: 8px 16px; border-radius: 8px; border: 1px solid #fee2e2; background: #fef2f2; transition: 0.2s;
        }
        .logout-top:hover { background: #fee2e2; }

        /* ===== MAIN CONTENT ===== */
        .main-content { margin-left: 260px; width: calc(100% - 260px); padding-top: 70px; }
        .container { max-width: 1150px; margin: 40px auto; padding: 0 30px; }

        .section-label { font-size: .7rem; font-weight: 800; color: var(--primary); letter-spacing: 1.5px; text-transform: uppercase; }
        .page-title { font-size: 1.6rem; font-weight: 800; margin-bottom: 25px; letter-spacing: -0.025em; }

        /* Card Styling */
        .card { 
            background: var(--white); padding: 35px; border-radius: 24px; 
            border: 1px solid var(--border); box-shadow: 0 1px 3px 0 rgba(0, 0, 0, 0.05); margin-bottom: 30px;
        }

        /* Form Layout Grid */
        .form-grid { display: grid; grid-template-columns: repeat(2, 1fr); gap: 20px; }
        .form-group { display: flex; flex-direction: column; gap: 8px; }
        .form-group label { font-size: 0.85rem; font-weight: 600; color: var(--text); }
        
        input { 
            padding: 12px 16px; border: 1px solid var(--border); border-radius: 12px; 
            font-size: 0.95rem; background: #fcfcfd; transition: 0.2s;
        }
        input:focus { outline: none; border-color: var(--primary); box-shadow: 0 0 0 4px rgba(79, 70, 229, 0.06); }

        .btn { 
            background: var(--primary); color: white; padding: 14px; border: none; 
            border-radius: 12px; cursor: pointer; font-weight: 700; font-size: 1rem;
            transition: 0.2s; margin-top: 10px; grid-column: span 2;
        }
        .btn:hover { background: var(--primary-dark); transform: translateY(-1px); }

        /* Table Styling */
        .table-card { padding: 0; overflow: hidden; }
        table { width: 100%; border-collapse: collapse; }
        th { 
            text-align: left; padding: 16px 24px; background: #fcfcfd; 
            color: var(--muted); font-size: 0.65rem; text-transform: uppercase; 
            letter-spacing: 1px; border-bottom: 1px solid var(--border);
        }
        td { padding: 20px 24px; border-bottom: 1px solid #f8fafc; font-size: 0.9rem; }
        .net-salary { font-weight: 800; color: var(--text); }

        /* Alerts */
        .alert { padding: 16px; border-radius: 12px; font-size: 0.9rem; font-weight: 500; margin-bottom: 20px; }
        .alert-success { background: #f0fdf4; border: 1px solid #dcfce7; color: #166534; }
        .alert-error { background: #fef2f2; border: 1px solid #fee2e2; color: #991b1b; }

        @media (max-width: 900px) {
            .sidebar { display: none; }
            .top-header, .main-content { width: 100%; margin-left: 0; }
            .form-grid { grid-template-columns: 1fr; }
            .btn { grid-column: span 1; }
        }
    </style>
</head>
<body>

    <aside class="sidebar">
        <div class="sidebar-header">Admin Portal</div>
        <nav class="nav-links">
            <a href="AdminDashboard">Overview</a>
            <a href="ViewEmployees">Manage Employees</a>
            <a href="PayrollServlet" class="active">Payroll Management</a>
            <a href="ChangePasswordServlet">Change Password</a>
        </nav>
    </aside>

    <header class="top-header">
        <div style="font-size: 0.9rem; color: var(--muted); font-weight: 500;">
            Financials / <strong>Payroll Processing</strong>
        </div>
        <a href="LogoutServlet" class="logout-top">Logout</a>
    </header>

    <main class="main-content">
        <div class="container">
            <div class="card">
                <span class="section-label">Actions</span>
                <h2 class="page-title">Generate New Payroll</h2>
                
                <% if("success".equals(request.getParameter("msg"))) { %>
                    <div class="alert alert-success">Payroll record generated successfully!</div>
                <% } %>
                <% if("invalid_emp".equals(request.getParameter("error"))) { %>
                    <div class="alert alert-error">Employee ID not found in database.</div>
                <% } else if(request.getParameter("error") != null) { %>
                    <div class="alert alert-error">Error generating payroll. Please check your inputs.</div>
                <% } %>

                <form action="PayrollServlet" method="post">
                    <div class="form-grid">
                        <div class="form-group">
                            <label>Employee ID</label>
                            <input type="number" name="employeeId" placeholder="ID Number" required>
                        </div>
                        <div class="form-group">
                            <label>Payroll Month</label>
                            <input type="text" name="month" placeholder="e.g. Jan 2026" required>
                        </div>
                        <div class="form-group">
                            <label>Deductions ($)</label>
                            <input type="number" name="deductions" step="0.01" placeholder="0.00" required>
                        </div>
                        <div class="form-group">
                            <label>Allowances ($)</label>
                            <input type="number" name="allowances" step="0.01" placeholder="0.00" required>
                        </div>
                        <button type="submit" class="btn">Generate & Save Payroll</button>
                    </div>
                </form>
            </div>

            <div class="card table-card">
                <div style="padding: 24px 30px; border-bottom: 1px solid var(--border);">
                    <h3 style="font-size: 1.1rem; font-weight: 800;">Payroll History</h3>
                </div>
                <table>
                    <thead>
                        <tr>
                            <th>ID</th>
                            <th>Emp ID</th>
                            <th>Month</th>
                            <th>Basic Salary</th>
                            <th>Deductions</th>
                            <th>Allowances</th>
                            <th>Net Salary</th>
                        </tr>
                    </thead>
                    <tbody>
                        <%
                            List<Payroll> list = (List<Payroll>) request.getAttribute("payrollList");
                            if(list != null && !list.isEmpty()) {
                                for(Payroll p : list) {
                        %>
                        <tr>
                            <td style="color: var(--muted);">#<%= p.getId() %></td>
                            <td style="font-weight: 700;">EMP-<%= p.getEmployeeId() %></td>
                            <td><%= p.getMonth() %></td>
                            <td>$<%= String.format("%.2f", p.getBasicSalary()) %></td>
                            <td style="color: var(--danger);"><%= p.getDeductions() > 0 ? "-$" + String.format("%.2f", p.getDeductions()) : "$0.00" %></td>
                            <td style="color: var(--success);"><%= p.getAllowances() > 0 ? "+$" + String.format("%.2f", p.getAllowances()) : "$0.00" %></td>
                            <td class="net-salary">$<%= String.format("%.2f", p.getNetSalary()) %></td>
                        </tr>
                        <% 
                                }
                            } else {
                        %>
                            <tr><td colspan="7" style="text-align:center; padding: 60px; color: var(--muted);">No records found.</td></tr>
                        <% } %>
                    </tbody>
                </table>
            </div>
        </div>
    </main>

</body>
</html>