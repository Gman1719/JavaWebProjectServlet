<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="models.Employee" %>
<%
    // Security check
    if(session.getAttribute("role") == null || !"admin".equals(session.getAttribute("role"))) { 
        response.sendRedirect(request.getContextPath() + "/index.html"); 
        return; 
    }
    
    Employee emp = (Employee) request.getAttribute("employee");
    if (emp == null) {
        response.sendRedirect("ViewEmployees");
        return;
    }
%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Edit Employee | Admin Portal</title>
    <link href="https://fonts.googleapis.com/css2?family=Inter:wght@300;400;500;600;700;800&display=swap" rel="stylesheet">
    <style>
        :root { 
            --primary: #4f46e5; --primary-dark: #4338ca; 
            --sidebar: #020617; --bg: #f8fafc; --white: #ffffff; 
            --border: #e2e8f0; --text: #0f172a; --muted: #64748b;
            --error: #ef4444;
        }

        * { box-sizing: border-box; }
        body { font-family: 'Inter', sans-serif; background: var(--bg); margin: 0; color: var(--text); display: flex; min-height: 100vh; }
        
        /* Sidebar */
        .sidebar { width: 260px; background: var(--sidebar); color: white; position: fixed; height: 100vh; padding: 40px 20px; display: flex; flex-direction: column; z-index: 100; }
        .sidebar-header { font-weight: 800; letter-spacing: 2px; font-size: .75rem; color: #818cf8; margin-bottom: 50px; padding-left: 18px; text-transform: uppercase; }
        .nav-links a { display: flex; align-items: center; padding: 14px 18px; margin-bottom: 8px; border-radius: 12px; color: #94a3b8; text-decoration: none; font-size: 0.9rem; font-weight: 500; transition: all .2s ease; }
        .nav-links a:hover, .nav-links a.active { background: rgba(255,255,255,.06); color: white; }

        /* Top Header */
        .top-header { width: calc(100% - 260px); margin-left: 260px; height: 70px; background: white; border-bottom: 1px solid var(--border); display: flex; justify-content: space-between; align-items: center; padding: 0 40px; position: fixed; top: 0; z-index: 99; }
        .logout-top { color: #ef4444; text-decoration: none; font-size: 0.85rem; font-weight: 700; padding: 8px 16px; border-radius: 8px; border: 1px solid #fee2e2; background: #fef2f2; transition: 0.2s; }
        .logout-top:hover { background: #fee2e2; }

        /* Content Area */
        .main-content { margin-left: 260px; width: calc(100% - 260px); padding-top: 70px; display: flex; justify-content: center; }
        .container { width: 100%; max-width: 600px; margin: 60px auto; padding: 0 20px; }

        .form-card { background: var(--white); padding: 40px; border-radius: 24px; border: 1px solid var(--border); box-shadow: 0 1px 3px rgba(0,0,0,0.1); }
        .section-label { font-size:.7rem; font-weight:800; color:var(--primary); letter-spacing:1.5px; text-transform:uppercase; }
        .card-title { font-size: 1.5rem; font-weight: 800; margin: 8px 0 30px; letter-spacing: -0.025em; }

        /* Form Styling */
        .form-grid { display: grid; grid-template-columns: 1fr 1fr; gap: 20px; margin-bottom: 20px; }
        .form-group { margin-bottom: 20px; }
        .full-width { grid-column: span 2; }
        
        label { display: block; margin-bottom: 8px; font-weight: 600; font-size: 0.85rem; color: var(--text); }
        input { width: 100%; padding: 12px 16px; border: 1px solid var(--border); border-radius: 12px; font-size: 0.95rem; font-family: inherit; transition: 0.2s; background: #fcfcfd; }
        input:focus { outline: none; border-color: var(--primary); background: white; box-shadow: 0 0 0 4px rgba(79, 70, 229, 0.06); }
        
        .btn { width: 100%; padding: 14px; background: var(--primary); border: none; color: white; border-radius: 12px; cursor: pointer; font-weight: 700; font-size: 1rem; margin-top: 10px; transition: 0.2s; }
        .btn:hover { background: var(--primary-dark); transform: translateY(-1px); }
        
        .alert-error { background: #fef2f2; color: var(--error); padding: 14px; border-radius: 12px; font-size: 0.85rem; margin-bottom: 25px; border: 1px solid #fee2e2; text-align: center; font-weight: 500; }
        .back-link { display: block; text-align: center; margin-top: 25px; text-decoration: none; color: var(--muted); font-size: 0.85rem; font-weight: 500; }
        .back-link:hover { color: var(--primary); }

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
        Management / <strong>Edit Employee</strong>
    </div>
    <a href="LogoutServlet" class="logout-top">Logout</a>
</header>

<main class="main-content">
    <div class="container">
        <div class="form-card">
            <span class="section-label">Data Correction</span>
            <h2 class="card-title">Update Employee</h2>
            
            <% if(request.getParameter("error") != null) { %>
                <div class="alert-error">
                    Database update failed. Please check your data.
                </div>
            <% } %>

            <form action="UpdateEmployee" method="post" id="updateForm">
                <input type="hidden" name="id" value="<%= emp.getId() %>">

                <div class="form-group">
                    <label>Full Name</label>
                    <input type="text" name="name" value="<%= emp.getName() %>" required>
                </div>

                <div class="form-group">
                    <label>Email Address</label>
                    <input type="email" name="email" value="<%= emp.getEmail() %>" required>
                </div>

                <div class="form-grid">
                    <div class="form-group">
                        <label>Department</label>
                        <input type="text" name="department" value="<%= emp.getDepartment() %>">
                    </div>
                    <div class="form-group">
                        <label>Designation</label>
                        <input type="text" name="designation" value="<%= emp.getDesignation() %>">
                    </div>
                </div>

                <div class="form-group">
                    <label>Monthly Salary</label>
                    <input type="number" name="salary" step="0.01" value="<%= emp.getSalary() %>" required>
                </div>

                <button type="submit" class="btn">Update Records</button>
            </form>
            
            <a href="ViewEmployees" class="back-link">Return to Employee List</a>
        </div>
    </div>
</main>

<script>
    document.getElementById('updateForm').onsubmit = function() {
        const btn = this.querySelector('.btn');
        btn.innerHTML = "Processing...";
        btn.disabled = true;
        btn.style.opacity = "0.7";
    };
</script>

</body>
</html>