<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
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
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Employee Portal</title>
    <link href="https://fonts.googleapis.com/css2?family=Inter:wght@300;400;500;600;700&display=swap" rel="stylesheet">
    <style>
        :root { 
            --primary: #6366f1; 
            --primary-light: #e0e7ff;
            --dark: #0f172a; 
            --light-bg: #f8fafc; 
            --success: #10b981; 
            --warning: #f59e0b; 
            --text-main: #1e293b;
            --text-muted: #64748b;
            --sidebar-width: 280px;
        }
        
        * { transition: all 0.2s ease-in-out; }

        body { 
            font-family: 'Inter', sans-serif; 
            background-color: var(--light-bg); 
            margin: 0; 
            display: flex; 
            color: var(--text-main);
        }
        
        /* SIDEBAR - Sophisticated Dark Mode */
        .sidebar { 
            width: var(--sidebar-width); 
            height: 100vh; 
            background: var(--dark); 
            color: white; 
            position: fixed; 
            box-shadow: 4px 0 10px rgba(0,0,0,0.1);
        }

        .sidebar-header { 
            padding: 40px 30px; 
            font-size: 0.85rem; 
            text-transform: uppercase; 
            letter-spacing: 3px; 
            color: var(--primary);
            font-weight: 800;
        }

        .nav-links { list-style: none; padding: 0 15px; }
        .nav-links li { margin-bottom: 8px; }
        .nav-links a { 
            display: block; 
            padding: 14px 20px; 
            color: #94a3b8; 
            text-decoration: none; 
            border-radius: 12px;
            font-weight: 500;
            font-size: 0.95rem;
        }
        .nav-links a:hover { 
            background: rgba(255, 255, 255, 0.05); 
            color: white; 
        }
        .nav-links a.active {
            background: var(--primary);
            color: white;
            box-shadow: 0 10px 15px -3px rgba(99, 102, 241, 0.4);
        }
        
        /* MAIN CONTENT Area */
        .main-content { 
            margin-left: var(--sidebar-width); 
            width: calc(100% - var(--sidebar-width)); 
            min-height: 100vh; 
        }
        
        /* TOP NAVIGATION */
        .header { 
            background: rgba(255, 255, 255, 0.8);
            backdrop-filter: blur(10px);
            padding: 20px 40px; 
            display: flex; 
            justify-content: space-between; 
            align-items: center; 
            position: sticky;
            top: 0;
            z-index: 100;
        }
        
        .welcome-text { font-size: 1.1rem; font-weight: 400; color: var(--text-muted); }
        .welcome-text strong { color: var(--text-main); font-weight: 700; }

        .container { padding: 40px; max-width: 1200px; margin: 0 auto; }
        
        h2 { font-size: 1.5rem; font-weight: 700; margin-bottom: 30px; letter-spacing: -0.5px; }
        
        /* STAT CARDS - Grid */
        .card-grid { 
            display: grid; 
            grid-template-columns: repeat(auto-fit, minmax(240px, 1fr)); 
            gap: 25px; 
            margin-bottom: 50px; 
        }

        .card { 
            background: white; 
            padding: 30px; 
            border-radius: 20px; 
            box-shadow: 0 1px 3px rgba(0,0,0,0.02), 0 20px 25px -5px rgba(0,0,0,0.05);
            position: relative;
            overflow: hidden;
            border: 1px solid rgba(0,0,0,0.03);
        }
        .card::before {
            content: "";
            position: absolute;
            top: 0; left: 0; width: 100%; height: 4px;
            background: var(--primary);
        }
        .card h3 { 
            margin: 0; 
            color: var(--text-muted); 
            font-size: 0.75rem; 
            text-transform: uppercase; 
            letter-spacing: 1px;
            font-weight: 600;
        }
        .card p { 
            font-size: 2.2rem; 
            font-weight: 800; 
            color: var(--dark); 
            margin: 12px 0 0 0; 
            letter-spacing: -1px;
        }

        /* PROFILE SECTION */
        .info-card { 
            background: white; 
            border-radius: 24px; 
            padding: 40px; 
            box-shadow: 0 20px 25px -5px rgba(0,0,0,0.05);
        }
        .info-card h2 { border: none; margin-bottom: 20px; }
        
        .info-table { width: 100%; border-collapse: collapse; }
        .info-row { display: flex; align-items: center; padding: 20px 0; border-bottom: 1px solid #f1f5f9; }
        .info-row:last-child { border-bottom: none; }
        .info-label { width: 250px; font-weight: 500; color: var(--text-muted); font-size: 0.95rem; }
        .info-value { font-weight: 600; color: var(--text-main); font-size: 1rem; }

        /* BUTTONS */
        .logout-btn { 
            background: #fee2e2; 
            color: #ef4444; 
            text-decoration: none; 
            font-weight: 600; 
            padding: 10px 24px; 
            border-radius: 12px; 
            font-size: 0.9rem;
        }
        .logout-btn:hover { background: #ef4444; color: white; transform: translateY(-2px); }

        /* Responsive */
        @media (max-width: 1024px) {
            .sidebar { width: 80px; }
            .sidebar-header, .nav-links span { display: none; }
            .main-content { margin-left: 80px; width: calc(100% - 80px); }
        }
    </style>
</head>
<body>

    <aside class="sidebar">
        <div class="sidebar-header">Core Systems</div>
        <ul class="nav-links">
            <li><a href="EmployeeDashboard" class="active"><span>Dashboard</span></a></li>
            <li><a href="Payslips"><span>My Payslips</span></a></li>
            <li><a href="Attendance"><span>Attendance</span></a></li>
            <li><a href="EmployeeLeaveRequest"><span>Leave Requests</span></a></li>
            <li><a href="ChangePasswordServlet"><span>Security</span></a></li>
            <li><a href="LogoutServlet"><span>Sign Out</span></a></li>
        </ul>
    </aside>

    <main class="main-content">
        <header class="header">
            <div class="welcome-text">
                Hello, <strong>${sessionScope.username}</strong>
            </div>
            <a href="LogoutServlet" class="logout-btn">Sign Out</a>
        </header>

        <section class="container">
            <h2>Overview</h2>
            
            <div class="card-grid">
                <div class="card" style="border-top-color: var(--success);">
                    <h3>Net Salary</h3>
                    <p>$${latestSalary != null ? latestSalary : '0.00'}</p>
                </div>
                <div class="card" style="border-top-color: var(--warning);">
                    <h3>Pending</h3>
                    <p>${pendingLeaves != null ? pendingLeaves : 0}</p>
                </div>
                <div class="card" style="border-top-color: var(--primary);">
                    <h3>Approved</h3>
                    <p>${approvedLeaves != null ? approvedLeaves : 0}</p>
                </div>
                <div class="card" style="border-top-color: #a855f7;">
                    <h3>Attendance</h3>
                    <p>${present != null ? present : 0}</p>
                </div>
            </div>

            <div class="info-card">
                <h2>Account Profile</h2>
                <div class="info-table">
                    <div class="info-row">
                        <div class="info-label">Display Name</div>
                        <div class="info-value">${empName != null ? empName : 'Guest User'}</div>
                    </div>
                    <div class="info-row">
                        <div class="info-label">Organization Unit</div>
                        <div class="info-value">${empDept != null ? empDept : 'N/A'}</div>
                    </div>
                    <div class="info-row">
                        <div class="info-label">Work Designation</div>
                        <div class="info-value">${empDesig != null ? empDesig : 'N/A'}</div>
                    </div>
                </div>
            </div>
        </section>
    </main>

</body>
</html>