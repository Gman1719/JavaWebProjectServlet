<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.util.*" %>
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
    <title>My Payslips | Payroll System</title>
    <link href="https://fonts.googleapis.com/css2?family=Inter:wght@300;400;500;600;700&display=swap" rel="stylesheet">
    <style>
        :root { 
            --primary: #4f46e5; 
            --primary-dark: #4338ca;
            --primary-soft: #eef2ff;
            --dark: #0f172a; 
            --bg-body: #f8fafc; 
            --text-main: #1e293b;
            --text-muted: #64748b;
            --success: #10b981; 
            --danger: #ef4444; 
            --white: #ffffff;
            --border: #e2e8f0;
        }

        * { margin: 0; padding: 0; box-sizing: border-box; }

        body { 
            font-family: 'Inter', sans-serif; 
            background: var(--bg-body); 
            color: var(--text-main);
            line-height: 1.6;
        }

        .container { 
            max-width: 1100px; 
            margin: 60px auto; 
            padding: 0 30px; 
        }

        .page-header { 
            display: flex; 
            justify-content: space-between; 
            align-items: flex-end; 
            margin-bottom: 40px; 
        }

        .page-header h2 { 
            font-size: 1.75rem;
            font-weight: 800;
            letter-spacing: -0.02em;
            color: var(--dark);
        }

        .page-header p {
            color: var(--text-muted);
            font-size: 0.95rem;
            margin-top: 5px;
        }

        .back-link { 
            color: var(--text-muted); 
            text-decoration: none; 
            font-weight: 600; 
            font-size: 0.85rem;
            padding: 8px 16px;
            border-radius: 8px;
            border: 1px solid var(--border);
            transition: all 0.2s;
            background: var(--white);
        }

        .back-link:hover { 
            color: var(--primary); 
            border-color: var(--primary);
            background: var(--primary-soft);
        }

        .card { 
            background: var(--white); 
            border-radius: 20px; 
            box-shadow: 0 4px 6px -1px rgba(0, 0, 0, 0.05), 0 10px 15px -5px rgba(0, 0, 0, 0.05); 
            overflow: hidden; 
            border: 1px solid var(--border);
        }

        table { width: 100%; border-collapse: collapse; text-align: left; }

        th { 
            background: #fcfcfd; 
            padding: 18px 25px; 
            color: var(--text-muted); 
            font-size: 0.75rem; 
            text-transform: uppercase; 
            letter-spacing: 1px;
            font-weight: 700;
            border-bottom: 1px solid var(--border);
        }

        td { 
            padding: 20px 25px; 
            border-bottom: 1px solid #f8fafc; 
            font-size: 0.9rem; 
        }

        tr:last-child td { border-bottom: none; }

        .month-name {
            font-weight: 700;
            color: var(--dark);
            display: block;
        }

        .amount { 
            font-family: 'Inter', sans-serif; 
            font-weight: 500; 
            color: var(--text-main);
        }

        .net-salary { 
            color: var(--success); 
            font-weight: 700; 
            font-size: 1rem;
        }

        /* Hover effect removed as requested */
        .btn-download { 
            display: inline-block;
            background: var(--primary); 
            color: white; 
            padding: 8px 16px; 
            border-radius: 8px; 
            text-decoration: none; 
            font-size: 0.75rem; 
            font-weight: 700;
            letter-spacing: 0.5px;
        }

        /* Simple color change only */
        .btn-download:hover { 
            background: var(--primary-dark); 
        }

        .empty-state {
            padding: 80px 0;
            text-align: center;
            color: var(--text-muted);
            font-weight: 500;
        }

        @media (max-width: 768px) {
            .container { margin: 30px auto; }
            .page-header { flex-direction: column; align-items: flex-start; gap: 20px; }
            th:nth-child(2), td:nth-child(2), th:nth-child(3), td:nth-child(3) { display: none; }
        }
    </style>
</head>
<body>

<div class="container">
    <div class="page-header">
        <div>
            <h2>My Payroll History</h2>
            <p>View and download your monthly compensation statements</p>
        </div>
        <a href="EmployeeDashboard" class="back-link">Return to Dashboard</a>
    </div>

    <div class="card">
        <table>
            <thead>
                <tr>
                    <th>Month Period</th>
                    <th>Basic</th>
                    <th>Allowances</th>
                    <th>Deductions</th>
                    <th>Net Pay</th>
                    <th>Action</th>
                </tr>
            </thead>
            <tbody>
                <%
                    List<Map<String, Object>> payslips = (List<Map<String, Object>>) request.getAttribute("payslips");
                    if (payslips != null && !payslips.isEmpty()) {
                        for (Map<String, Object> slip : payslips) {
                %>
                <tr>
                    <td><span class="month-name"><%= slip.get("month") %></span></td>
                    <td class="amount">$<%= String.format("%.2f", slip.get("basic")) %></td>
                    <td class="amount" style="color: #6366f1;">+<%= String.format("%.2f", slip.get("allowances")) %></td>
                    <td class="amount" style="color: var(--danger);">-<%= String.format("%.2f", slip.get("deductions")) %></td>
                    <td><span class="net-salary">$<%= String.format("%.2f", slip.get("net")) %></span></td>
                    <td>
                        <a href="DownloadPayslip?month=<%= java.net.URLEncoder.encode(slip.get("month").toString(), "UTF-8") %>" 
                           class="btn-download">
                           DOWNLOAD PDF
                        </a>
                    </td>
                </tr>
                <% 
                        }
                    } else { 
                %>
                <tr>
                    <td colspan="6">
                        <div class="empty-state">
                            No payroll records found for your account.
                        </div>
                    </td>
                </tr>
                <% } %>
            </tbody>
        </table>
    </div>
</div>

</body>
</html>