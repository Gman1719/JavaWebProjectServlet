<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.util.List, models.LeaveRequest" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Leave Management | Admin Portal</title>
    <style>
        :root {
            --primary: #4f46e5;
            --primary-light: #6366f1;
            --primary-dark: #4338ca;
            --secondary: #06b6d4;
            --dark: #0f172a;
            --dark-light: #1e293b;
            --light: #f8fafc;
            --light-gray: #e2e8f0;
            --success: #10b981;
            --danger: #ef4444;
            --warning: #f59e0b;
            --sidebar-width: 260px;
            --header-height: 70px;
            --border-radius: 12px;
            --transition: all 0.3s ease;
            --shadow: 0 4px 15px rgba(0, 0, 0, 0.05);
        }

        * { margin: 0; padding: 0; box-sizing: border-box; }

        body {
            font-family: 'Inter', -apple-system, sans-serif;
            background: var(--light);
            color: var(--dark);
            line-height: 1.6;
            display: flex;
        }

        /* Sidebar */
        .sidebar {
            width: var(--sidebar-width);
            height: 100vh;
            background: var(--dark);
            color: white;
            position: fixed;
            display: flex;
            flex-direction: column;
            transition: var(--transition);
        }

        .sidebar-header {
            padding: 30px 20px;
            text-align: left;
            font-weight: 800;
            font-size: 0.85rem;
            letter-spacing: 2px;
            color: var(--primary-light);
            border-bottom: 1px solid rgba(255, 255, 255, 0.05);
        }

        .nav-links { list-style: none; padding: 20px 15px; flex: 1; }
        .nav-links li { margin-bottom: 5px; }
        .nav-links a {
            display: block;
            padding: 14px 20px;
            color: #94a3b8;
            text-decoration: none;
            transition: var(--transition);
            border-radius: 8px;
            font-size: 0.95rem;
            font-weight: 500;
        }

        .nav-links a:hover, .nav-links a.active {
            background: rgba(255, 255, 255, 0.08);
            color: white;
        }

        .nav-links a.active {
            background: var(--primary);
            box-shadow: 0 4px 12px rgba(79, 70, 229, 0.3);
        }

        /* Main Content */
        .main-content {
            margin-left: var(--sidebar-width);
            width: calc(100% - var(--sidebar-width));
            min-height: 100vh;
        }

        .header {
            background: white;
            padding: 0 40px;
            height: var(--header-height);
            display: flex;
            justify-content: space-between;
            align-items: center;
            border-bottom: 1px solid var(--light-gray);
        }

        .page-title { font-size: 1.25rem; font-weight: 700; color: var(--dark); }

        .user-info { display: flex; align-items: center; gap: 15px; font-size: 0.9rem; }

        .logout-link {
            color: var(--danger);
            text-decoration: none;
            font-weight: 600;
            margin-left: 15px;
            padding: 6px 12px;
            border-radius: 6px;
            background: #fff1f2;
        }

        .container { padding: 40px; max-width: 1400px; margin: 0 auto; }

        /* Alerts */
        .alert {
            padding: 16px 24px;
            border-radius: var(--border-radius);
            margin-bottom: 30px;
            font-weight: 500;
            font-size: 0.9rem;
            border: 1px solid transparent;
        }
        .alert-success { background: #f0fdf4; color: #166534; border-color: #bbf7d0; }
        .alert-warning { background: #fffbeb; color: #92400e; border-color: #fef3c7; }
        .alert-error { background: #fef2f2; color: #991b1b; border-color: #fee2e2; }

        /* Card */
        .card {
            background: white;
            border-radius: 16px;
            box-shadow: var(--shadow);
            border: 1px solid var(--light-gray);
            overflow: hidden;
        }

        .card-header {
            padding: 30px;
            border-bottom: 1px solid var(--light-gray);
            display: flex;
            justify-content: space-between;
            align-items: center;
        }

        .card-title { font-size: 1.1rem; font-weight: 700; }

        .stats-group { display: flex; gap: 12px; }
        .stat-pill {
            padding: 6px 14px;
            border-radius: 100px;
            font-size: 0.75rem;
            font-weight: 700;
            text-transform: uppercase;
            letter-spacing: 0.5px;
        }
        .stat-pending { background: #fef3c7; color: #92400e; }
        .stat-approved { background: #d1fae5; color: #065f46; }

        /* Table */
        .table-responsive { overflow-x: auto; }
        table { width: 100%; border-collapse: collapse; }
        
        th {
            background: #fcfcfd;
            padding: 16px 30px;
            text-align: left;
            font-size: 0.75rem;
            text-transform: uppercase;
            letter-spacing: 1px;
            color: #64748b;
            border-bottom: 1px solid var(--light-gray);
        }

        td { padding: 20px 30px; border-bottom: 1px solid #f8fafc; vertical-align: middle; }

        .employee-name { font-weight: 600; display: block; }
        .date-range { color: #64748b; font-size: 0.85rem; }

        /* Status Badges */
        .status-badge {
            padding: 4px 12px;
            border-radius: 6px;
            font-size: 0.75rem;
            font-weight: 700;
        }
        .status-Pending { background: #fffbeb; color: #92400e; }
        .status-Approved { background: #f0fdf4; color: #166534; }
        .status-Rejected { background: #fef2f2; color: #991b1b; }

        /* Buttons */
        .btn-group { display: flex; gap: 8px; }
        .btn {
            padding: 8px 16px;
            border-radius: 8px;
            font-size: 0.8rem;
            font-weight: 600;
            text-decoration: none;
            transition: 0.2s;
            border: none;
            cursor: pointer;
        }
        .btn-approve { background: var(--primary); color: white; }
        .btn-reject { background: #f1f5f9; color: var(--dark); }
        .btn-approve:hover { background: var(--primary-dark); }
        .btn-reject:hover { background: #e2e8f0; }

        .btn-processed { color: #94a3b8; font-size: 0.8rem; font-style: italic; }

        @media (max-width: 992px) {
            .sidebar { width: 0; overflow: hidden; }
            .main-content { margin-left: 0; width: 100%; }
        }
    </style>
</head>
<body>

    <aside class="sidebar">
        <div class="sidebar-header">ADMIN PANEL</div>
        <ul class="nav-links">
            <li><a href="AdminDashboard">Dashboard</a></li>
            <li><a href="LeaveRequestServlet" class="active">Leave Requests</a></li>
            <li><a href="LogoutServlet">Logout</a></li>
        </ul>
    </aside>

    <main class="main-content">
        <header class="header">
            <div class="page-title">Leave Management</div>
            <div class="user-info">
                <span>Admin: <strong>${sessionScope.username}</strong></span>
                <a href="LogoutServlet" class="logout-link">Sign Out</a>
            </div>
        </header>

        <div class="container">
            <%-- Alerts --%>
            <% 
                String msg = request.getParameter("msg");
                if ("success".equals(msg)) { 
            %>
                <div class="alert alert-success">Request processed successfully.</div>
            <% } else if (request.getParameter("error") != null) { %>
                <div class="alert alert-error">Error: <%= request.getParameter("error") %></div>
            <% } %>

            <div class="card">
                <div class="card-header">
                    <div class="card-title">Leave Applications</div>
                    <div class="stats-group">
                        <%
                            List<LeaveRequest> list = (List<LeaveRequest>) request.getAttribute("leaveList");
                            int pending = 0;
                            if (list != null) {
                                for (LeaveRequest lr : list) if ("Pending".equalsIgnoreCase(lr.getStatus())) pending++;
                            }
                        %>
                        <span class="stat-pill stat-pending">Pending: <%= pending %></span>
                    </div>
                </div>

                <div class="table-responsive">
                    <table>
                        <thead>
                            <tr>
                                <th>Employee</th>
                                <th>Period</th>
                                <th>Reason</th>
                                <th>Status</th>
                                <th>Decision</th>
                            </tr>
                        </thead>
                        <tbody>
                            <%
                                if (list != null && !list.isEmpty()) {
                                    for (LeaveRequest lr : list) {
                                        String status = lr.getStatus();
                            %>
                            <tr>
                                <td><span class="employee-name"><%= lr.getEmployeeName() %></span></td>
                                <td>
                                    <div><%= lr.getStartDate() %></div>
                                    <div class="date-range">to <%= lr.getEndDate() %></div>
                                </td>
                                <td><%= lr.getReason() %></td>
                                <td><span class="status-badge status-<%= status %>"><%= status %></span></td>
                                <td>
                                    <% if ("Pending".equalsIgnoreCase(status)) { %>
                                        <div class="btn-group">
                                            <a href="LeaveRequestServlet?action=approve&id=<%= lr.getId() %>" class="btn btn-approve">Approve</a>
                                            <a href="LeaveRequestServlet?action=reject&id=<%= lr.getId() %>" class="btn btn-reject">Reject</a>
                                        </div>
                                    <% } else { %>
                                        <span class="btn-processed">Processed</span>
                                    <% } %>
                                </td>
                            </tr>
                            <%
                                    }
                                } else {
                            %>
                            <tr>
                                <td colspan="5" style="text-align: center; padding: 60px; color: #94a3b8;">No records found.</td>
                            </tr>
                            <% } %>
                        </tbody>
                    </table>
                </div>
            </div>
        </div>
    </main>

    <script>
        // Auto-hide alerts
        setTimeout(() => {
            const alerts = document.querySelectorAll('.alert');
            alerts.forEach(a => a.style.display = 'none');
        }, 4000);
    </script>
</body>
</html>