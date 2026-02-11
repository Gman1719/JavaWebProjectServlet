<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Add New Employee | Admin Portal</title>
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
            display: flex;
            justify-content: center;
        }

        .container {
            width: 100%;
            max-width: 700px;
            margin: 60px auto;
            padding: 0 20px;
        }

        .card { 
            background: var(--white); 
            padding: 45px; 
            border-radius: 24px; 
            box-shadow: 0 1px 3px 0 rgba(0, 0, 0, 0.1); 
            border: 1px solid var(--border);
        }

        .section-label {
            font-size: .7rem;
            font-weight: 800;
            color: var(--primary);
            letter-spacing: 1.5px;
            text-transform: uppercase;
        }

        h2 { 
            font-size: 1.6rem;
            font-weight: 800;
            margin: 8px 0 30px;
            letter-spacing: -0.025em;
        }

        /* Form Layout Grid */
        .form-grid {
            display: grid;
            grid-template-columns: 1fr 1fr;
            gap: 20px;
            margin-bottom: 10px;
        }
        .full-width { grid-column: span 2; }

        .form-group { margin-bottom: 20px; }

        label { 
            display: block; 
            margin-bottom: 10px; 
            font-weight: 600; 
            font-size: 0.85rem;
        }

        input { 
            width: 100%; 
            padding: 12px 16px; 
            border: 1px solid var(--border); 
            border-radius: 12px; 
            font-family: inherit;
            font-size: 0.95rem;
            transition: all 0.2s;
            background: #fcfcfd;
        }

        input:focus {
            outline: none;
            border-color: var(--primary);
            background: var(--white);
            box-shadow: 0 0 0 4px rgba(79, 70, 229, 0.06);
        }

        .btn { 
            width: 100%; 
            padding: 14px; 
            background: var(--primary); 
            border: none; 
            color: white; 
            border-radius: 12px; 
            cursor: pointer; 
            font-size: 1rem; 
            font-weight: 700; 
            margin-top: 20px; 
            transition: all 0.2s;
        }

        .btn:hover { 
            background: var(--primary-dark); 
            transform: translateY(-1px);
        }

        .back-link { 
            display: block; 
            text-align: center; 
            margin-top: 25px; 
            text-decoration: none; 
            color: var(--muted); 
            font-size: 0.85rem;
            font-weight: 500;
        }

        .back-link:hover { color: var(--primary); }

        .error { 
            background: #fef2f2;
            color: var(--danger); 
            padding: 14px;
            border-radius: 12px;
            text-align: center; 
            font-size: 0.85rem;
            font-weight: 600; 
            margin-bottom: 25px; 
            border: 1px solid #fee2e2;
        }

        @media (max-width: 900px) {
            .sidebar { display: none; }
            .top-header, .main-content { width: 100%; margin-left: 0; }
            .form-grid { grid-template-columns: 1fr; }
            .full-width { grid-column: span 1; }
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
            Management / <strong>Add Employee</strong>
        </div>
        <a href="LogoutServlet" class="logout-top">Logout</a>
    </header>

    <main class="main-content">
        <div class="container">
            <div class="card">
                <span class="section-label">New Registration</span>
                <h2>Add Employee</h2>
                
                <% if(request.getParameter("error") != null) { %>
                    <div class="error">Failed to save employee. Please check your inputs.</div>
                <% } %>

                <form action="AddEmployee" method="post">
                    <div class="form-group">
                        <label>Username / Full Name</label>
                        <input type="text" name="name" placeholder="John Doe" required>
                    </div>

                    <div class="form-group">
                        <label>Email Address</label>
                        <input type="email" name="email" placeholder="john@company.com" required>
                    </div>

                    <div class="form-grid">
                        <div class="form-group">
                            <label>Department</label>
                            <input type="text" name="department" placeholder="e.g. Finance">
                        </div>
                        <div class="form-group">
                            <label>Designation</label>
                            <input type="text" name="designation" placeholder="e.g. Specialist">
                        </div>
                    </div>

                    <div class="form-group">
                        <label>Basic Salary</label>
                        <input type="number" name="salary" step="0.01" placeholder="0.00" required>
                    </div>

                    <button type="submit" class="btn">Save Employee Profile</button>
                </form>
                <a href="AdminDashboard" class="back-link">Return to Dashboard</a>
            </div>
        </div>
    </main>

</body>
</html>