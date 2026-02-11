<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.util.*, models.AttendanceSummary" %>
<%
    if(session.getAttribute("role") == null || !"employee".equals(session.getAttribute("role"))) {
        response.sendRedirect(request.getContextPath() + "/index.html");
        return;
    }
%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Attendance Portal | Payroll</title>
    <link href="https://fonts.googleapis.com/css2?family=Inter:wght@300;400;500;600;700;800&display=swap" rel="stylesheet">
    <script src="https://unpkg.com/lucide@latest"></script>
    <style>
        :root { 
            --primary: #4f46e5; --primary-dark: #4338ca; --success: #22c55e; 
            --danger: #ef4444; --warning: #f59e0b; --info: #3b82f6; 
            --sidebar: #020617; --bg: #f8fafc; --white: #ffffff; --border: #e2e8f0;
        }

        * { box-sizing: border-box; }
        body { font-family: 'Inter', sans-serif; background: var(--bg); margin: 0; color: #1e293b; display: flex; min-height: 100vh; }
        
        /* Sidebar */
        .sidebar { width: 260px; background: var(--sidebar); color: white; position: fixed; height: 100vh; padding: 40px 20px; display: flex; flex-direction: column; z-index: 100; }
        .sidebar-header { font-weight: 800; letter-spacing: 2px; font-size: .75rem; color: #818cf8; margin-bottom: 50px; padding-left: 18px; }
        .nav-links a { display: flex; align-items: center; padding: 14px 18px; margin-bottom: 8px; border-radius: 12px; color: #94a3b8; text-decoration: none; font-size: 0.9rem; font-weight: 500; transition: all .2s ease; }
        .nav-links a:hover, .nav-links a.active { background: rgba(255,255,255,.06); color: white; }

        /* Top Header */
        .top-header { width: calc(100% - 260px); margin-left: 260px; height: 70px; background: white; border-bottom: 1px solid var(--border); display: flex; justify-content: space-between; align-items: center; padding: 0 40px; position: fixed; top: 0; z-index: 99; }
        .logout-top { color: #ef4444; text-decoration: none; font-size: 0.85rem; font-weight: 700; padding: 8px 16px; border-radius: 8px; border: 1px solid #fee2e2; background: #fef2f2; transition: 0.2s; }
        .logout-top:hover { background: #fee2e2; }

        .main-content { margin-left: 260px; width: calc(100% - 260px); padding-top: 70px; }
        .container { max-width: 1100px; margin: 40px auto; padding: 0 30px; }
        
        /* Clock Card */
        .clock-card {
            background: var(--white); padding: 35px; border-radius: 24px; display: flex; 
            justify-content: space-between; align-items: center; 
            box-shadow: 0 1px 3px 0 rgba(0, 0, 0, 0.1); margin-bottom: 30px;
            border: 1px solid var(--border);
        }
        .time-display h2 { margin: 5px 0 0; font-size: 2.5rem; font-weight: 800; color: var(--sidebar); letter-spacing: -1px; }
        .clock-btn { 
            padding: 16px 32px; border-radius: 12px; border: none; font-weight: 700; 
            cursor: pointer; transition: 0.2s; display: flex; align-items: center; gap: 10px; font-size: 0.95rem;
        }
        .btn-in { background: var(--success); color: white; }
        .btn-out { background: var(--warning); color: white; }
        .btn-in:hover { background: #16a34a; transform: translateY(-2px); }

        /* Stats Grid */
        .stats-grid { display: grid; grid-template-columns: repeat(4, 1fr); gap: 20px; margin-bottom: 30px; }
        .stat-box { background: white; padding: 24px; border-radius: 20px; border: 1px solid var(--border); box-shadow: 0 1px 2px rgba(0,0,0,0.05); }
        .stat-label { color: #64748b; font-size: 0.75rem; font-weight: 700; text-transform: uppercase; letter-spacing: 0.5px; }
        .stat-value { font-size: 1.75rem; font-weight: 800; margin-top: 8px; color: var(--sidebar); }

        /* Table Section */
        .table-card { background: white; border-radius: 24px; overflow: hidden; border: 1px solid var(--border); box-shadow: 0 1px 3px rgba(0,0,0,0.05); }
        .table-header { padding: 24px 30px; border-bottom: 1px solid var(--border); display: flex; justify-content: space-between; align-items: center; }
        table { width: 100%; border-collapse: collapse; }
        th { text-align: left; padding: 16px 30px; background: #fcfcfd; color: #64748b; font-size: 0.7rem; text-transform: uppercase; letter-spacing: 1px; border-bottom: 1px solid var(--border); }
        td { padding: 20px 30px; border-bottom: 1px solid #f8fafc; font-size: 0.9rem; }
        
        .badge { padding: 6px 12px; border-radius: 8px; font-size: 0.75rem; font-weight: 700; }
        .status-Present { background: #ecfdf5; color: #166534; }
        .status-Absent { background: #fef2f2; color: #991b1b; }
        .status-Late { background: #fffbeb; color: #92400e; }
        .status-Leave { background: #eff6ff; color: #1e40af; }

        @media (max-width: 900px) {
            .sidebar { display: none; }
            .top-header { width: 100%; margin-left: 0; }
            .main-content { margin-left: 0; width: 100%; }
            .stats-grid { grid-template-columns: repeat(2, 1fr); }
        }
    </style>
</head>
<body>

<aside class="sidebar">
    <div class="sidebar-header">PAYROLL PORTAL</div>
    <nav class="nav-links">
        <a href="EmployeeDashboard">Overview</a>
        <a href="Attendance" class="active">Attendance</a>
        <a href="EmployeeLeaveRequest">Leave Requests</a>
        <a href="ChangePasswordServlet">Change Password</a>
    </nav>
</aside>

<header class="top-header">
    <div style="font-size: 0.9rem; color: var(--muted); font-weight: 500;">
        Services / <strong>Attendance Records</strong>
    </div>
    <a href="LogoutServlet" class="logout-top">Logout</a>
</header>

<main class="main-content">
<div class="container">
    
    <div class="clock-card">
        <div class="time-display">
            <span class="stat-label" id="current-date" style="color:var(--primary); font-weight: 700;">--</span>
            <h2 id="live-clock">00:00:00</h2>
        </div>
        <div style="display: flex; gap: 15px; align-items: center;">
            <button onclick="window.print()" style="padding:12px 20px; border-radius:10px; border:1px solid var(--border); background:white; cursor:pointer; font-weight: 600; font-size: 0.85rem;">
                Download PDF
            </button>
            <form action="Attendance" method="POST" style="margin:0;">
                <% 
                   String lastStatus = (String) request.getAttribute("todayStatus"); 
                   if(lastStatus == null || lastStatus.equals("Not Logged")) { 
                %>
                    <input type="hidden" name="action" value="clockIn">
                    <button type="submit" class="clock-btn btn-in"><i data-lucide="log-in"></i> Clock In</button>
                <% } else if (lastStatus.equals("In")) { %>
                    <input type="hidden" name="action" value="clockOut">
                    <button type="submit" class="clock-btn btn-out"><i data-lucide="log-out"></i> Clock Out</button>
                <% } else { %>
                    <button disabled class="clock-btn" style="background:#f1f5f9; color:#94a3b8; cursor:not-allowed;">Shift Completed</button>
                <% } %>
            </form>
        </div>
    </div>

    <% AttendanceSummary summary = (AttendanceSummary) request.getAttribute("summary"); %>
    <div class="stats-grid">
        <div class="stat-box"><div class="stat-label">Total Logs</div><div class="stat-value"><%= summary.totalDays %></div></div>
        <div class="stat-box"><div class="stat-label">Present</div><div class="stat-value" style="color:var(--success)"><%= summary.present %></div></div>
        <div class="stat-box"><div class="stat-label">Late</div><div class="stat-value" style="color:var(--warning)"><%= summary.late %></div></div>
        <div class="stat-box"><div class="stat-label">Attendance Rate</div><div class="stat-value" style="color:var(--primary)"><%= String.format("%.1f", summary.percentage) %>%</div></div>
    </div>

    <div class="table-card">
        <div class="table-header">
            <h3 style="margin:0; font-size: 1.1rem; font-weight: 800;">Recent Logs</h3>
        </div>
        <table>
            <thead>
                <tr>
                    <th>Date</th>
                    <th>Clock In</th>
                    <th>Clock Out</th>
                    <th>Status</th>
                    <th>Action</th>
                </tr>
            </thead>
            <tbody>
                <% 
                   List<Map<String, String>> list = (List<Map<String, String>>) request.getAttribute("attendanceList");
                   if (list != null && !list.isEmpty()) { 
                       for (Map<String, String> row : list) { 
                %>
                <tr>
                    <td><strong style="color: var(--sidebar);"><%= row.get("date") %></strong></td>
                    <td><%= row.get("check_in") %></td>
                    <td><%= row.get("check_out") %></td>
                    <td><span class="badge status-<%= row.get("status").replace(" ", "") %>"><%= row.get("status") %></span></td>
                    <td><a href="#" style="color:var(--info); font-size:0.8rem; text-decoration:none; font-weight:700;">Dispute</a></td>
                </tr>
                <% 
                       } 
                   } else { 
                %>
                <tr>
                    <td colspan="5" style="text-align:center; color:#64748b; padding: 60px; font-weight: 500;">No records found for your account.</td>
                </tr>
                <% } %>
            </tbody>
        </table>
    </div>
</div>
</main>

<script>
    lucide.createIcons();
    setInterval(() => {
        const now = new Date();
        document.getElementById('live-clock').innerText = now.toLocaleTimeString();
        document.getElementById('current-date').innerText = now.toDateString().toUpperCase();
    }, 1000);
</script>
</body>
</html>