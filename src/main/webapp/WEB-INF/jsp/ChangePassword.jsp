<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%
    // Security Check: Ensure user is logged in
    if (session.getAttribute("role") == null) {
        response.sendRedirect(request.getContextPath() + "/index.html");
        return;
    }
%>
<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<title>Change Password | Payroll Portal</title>
<link href="https://fonts.googleapis.com/css2?family=Inter:wght@300;400;500;600;700&display=swap" rel="stylesheet">

<style>
:root {
    --primary: #4f46e5;
    --primary-dark: #4338ca;
    --sidebar-bg: #0f172a;
    --bg-body: #f8fafc;
    --text-main: #1e293b;
    --text-muted: #64748b;
    --white: #ffffff;
    --border: #e2e8f0;
    --danger: #ef4444;
    --success: #10b981;
}

* { box-sizing: border-box; margin: 0; padding: 0; }

body {
    font-family: 'Inter', sans-serif;
    background-color: var(--bg-body);
    display: flex;
    min-height: 100vh;
    color: var(--text-main);
}

/* ================= SIDEBAR ================= */
.sidebar {
    width: 260px;
    height: 100vh;
    background: var(--sidebar-bg);
    color: #fff;
    position: fixed;
    display: flex;
    flex-direction: column;
}

.sidebar-header {
    padding: 40px 30px;
    font-weight: 800;
    font-size: 0.85rem;
    letter-spacing: 2px;
    color: var(--primary);
    text-transform: uppercase;
}

.nav-links {
    list-style: none;
    padding: 0 15px;
}

.nav-links a {
    display: block;
    padding: 14px 20px;
    color: #94a3b8;
    text-decoration: none;
    border-radius: 12px;
    font-size: 0.9rem;
    font-weight: 500;
    transition: 0.2s;
    margin-bottom: 5px;
}

.nav-links a:hover {
    background: rgba(255, 255, 255, 0.05);
    color: #fff;
}

/* ================= MAIN ================= */
.main-content {
    margin-left: 260px;
    flex: 1;
    display: flex;
    flex-direction: column;
}

.header {
    background: var(--white);
    padding: 20px 40px;
    display: flex;
    justify-content: space-between;
    align-items: center;
    border-bottom: 1px solid var(--border);
}

.breadcrumb {
    font-size: 0.85rem;
    color: var(--text-muted);
}

.breadcrumb strong {
    color: var(--text-main);
}

.container {
    padding: 60px 20px;
    display: flex;
    justify-content: center;
    align-items: center;
}

/* ================= CARD ================= */
.form-card {
    background: var(--white);
    padding: 45px;
    border-radius: 24px;
    width: 100%;
    max-width: 440px;
    border: 1px solid var(--border);
    box-shadow: 0 10px 15px -3px rgba(0, 0, 0, 0.04);
}

.form-card h2 {
    text-align: left;
    margin-bottom: 10px;
    font-size: 1.5rem;
    font-weight: 800;
    letter-spacing: -0.02em;
}

.subtitle {
    display: block;
    margin-bottom: 30px;
    color: var(--text-muted);
    font-size: 0.9rem;
}

/* ================= FORM ================= */
.form-group {
    margin-bottom: 24px;
}

.form-group label {
    display: block;
    margin-bottom: 8px;
    font-weight: 600;
    font-size: 0.85rem;
    color: var(--text-main);
}

.form-group input {
    width: 100%;
    padding: 12px 16px;
    border: 1px solid var(--border);
    border-radius: 10px;
    font-size: 0.95rem;
    font-family: inherit;
    background: #fcfcfd;
    transition: 0.2s;
}

.form-group input:focus {
    outline: none;
    border-color: var(--primary);
    background: var(--white);
    box-shadow: 0 0 0 4px rgba(79, 70, 229, 0.08);
}

/* ================= BUTTON ================= */
.btn-update {
    width: 100%;
    background: var(--primary);
    color: #fff;
    border: none;
    padding: 14px;
    border-radius: 12px;
    cursor: pointer;
    font-size: 0.95rem;
    font-weight: 700;
    transition: 0.2s;
    margin-top: 10px;
}

.btn-update:hover {
    background: var(--primary-dark);
}

/* ================= MESSAGES ================= */
.msg {
    padding: 14px;
    border-radius: 10px;
    margin-bottom: 25px;
    font-size: 0.85rem;
    font-weight: 500;
    border: 1px solid transparent;
}

.error {
    background: #fff1f2;
    color: var(--danger);
    border-color: #fecaca;
}

.success {
    background: #f0fdf4;
    color: var(--success);
    border-color: #bbf7d0;
}

/* ================= LINK ================= */
.back-link {
    display: block;
    text-align: center;
    margin-top: 25px;
    color: var(--text-muted);
    text-decoration: none;
    font-size: 0.85rem;
    font-weight: 500;
    transition: 0.2s;
}

.back-link:hover {
    color: var(--primary);
}

@media (max-width: 900px) {
    .sidebar { display: none; }
    .main-content { margin-left: 0; }
}
</style>
</head>

<body>

<aside class="sidebar">
    <div class="sidebar-header">Payroll Portal</div>
    <ul class="nav-links">
        <li>
            <a href="${pageContext.request.contextPath}/${sessionScope.role == 'admin' ? 'AdminDashboard' : 'EmployeeDashboard'}">
                Dashboard
            </a>
        </li>
        <li>
            <a href="${pageContext.request.contextPath}/ChangePasswordServlet" style="background: rgba(255,255,255,0.05); color: #fff;">
                Change Password
            </a>
        </li>
        <li style="margin-top: auto; padding-bottom: 20px;">
            <a href="${pageContext.request.contextPath}/LogoutServlet" style="color: #f87171;">Logout</a>
        </li>
    </ul>
</aside>

<div class="main-content">
    <div class="header">
        <div class="breadcrumb">Settings / <strong>Change Password</strong></div>
        <div style="font-size: 0.85rem; color: var(--text-muted);">
            User: <strong>${sessionScope.username}</strong>
        </div>
    </div>

    <div class="container">
        <div class="form-card">
            <h2>Change Password</h2>
            <span class="subtitle">Enter your current password and choose a new secure one.</span>

            <% 
                String msg = request.getParameter("msg");
                if ("success".equals(msg)) {
            %>
                <div class="msg success">Password updated successfully.</div>
            <% } else if ("old_wrong".equals(msg)) { %>
                <div class="msg error">Current password is incorrect.</div>
            <% } else if ("match_error".equals(msg)) { %>
                <div class="msg error">New passwords do not match.</div>
            <% } else if ("error".equals(msg)) { %>
                <div class="msg error">Something went wrong. Please try again.</div>
            <% } %>

            <form action="${pageContext.request.contextPath}/ChangePasswordServlet" method="post">
                <div class="form-group">
                    <label>Current Password</label>
                    <input type="password" name="oldPassword" required>
                </div>

                <div class="form-group">
                    <label>New Password</label>
                    <input type="password" name="newPassword" required>
                </div>

                <div class="form-group">
                    <label>Confirm New Password</label>
                    <input type="password" name="confirmPassword" required>
                </div>

                <button type="submit" class="btn-update">Update Password</button>

                <a class="back-link"
                   href="${pageContext.request.contextPath}/${sessionScope.role == 'admin' ? 'AdminDashboard' : 'EmployeeDashboard'}">
                   Return to Dashboard
                </a>
            </form>
        </div>
    </div>
</div>

</body>
</html>