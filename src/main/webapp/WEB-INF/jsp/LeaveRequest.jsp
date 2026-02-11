<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.sql.*, utils.DBConnection" %>
<%
    if(session.getAttribute("role") == null || !"employee".equals(session.getAttribute("role"))) {
        response.sendRedirect(request.getContextPath() + "/index.html");
        return;
    }
    int userId = (int) session.getAttribute("userId");
%>
<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<title>Leave Management | Payroll Portal</title>
<link href="https://fonts.googleapis.com/css2?family=Inter:wght@300;400;500;600;700;800&display=swap" rel="stylesheet">
<script src="https://unpkg.com/lucide@latest"></script>

<style>
:root{
    --primary:#4f46e5;
    --primary-glow:rgba(79, 70, 229, 0.15);
    --sidebar:#020617;
    --bg:#f8fafc;
    --text:#0f172a;
    --muted:#64748b;
    --border:#e2e8f0;
    --card:rgba(255, 255, 255, 0.9);
}

*{box-sizing:border-box; transition: all 0.2s ease-in-out;}
body{
    margin:0;
    font-family:'Inter',sans-serif;
    background-color: var(--bg);
    background-image: radial-gradient(at 0% 0%, hsla(253,16%,7%,1) 0, transparent 50%), 
                      radial-gradient(at 50% 0%, hsla(225,39%,30%,1) 0, transparent 50%);
    background-attachment: fixed;
    display:flex;
    color:var(--text);
    min-height: 100vh;
}

/* ===== SIDEBAR ===== */
.sidebar{
    width:260px;
    background: var(--sidebar);
    color:white;
    position:fixed;
    height:100vh;
    padding:40px 20px;
    display:flex;
    flex-direction:column;
    z-index: 1000;
}
.sidebar-header{
    font-weight:900;
    letter-spacing:3px;
    font-size:.75rem;
    color:#818cf8;
    margin-bottom:50px;
    padding-left: 15px;
    text-transform: uppercase;
}
.nav-links a{
    display:flex;
    align-items:center;
    gap:12px;
    padding:14px 18px;
    margin-bottom:8px;
    border-radius:12px;
    color:#94a3b8;
    text-decoration:none;
    font-weight:500;
    font-size: 0.9rem;
}
.nav-links a:hover, .nav-links a.active{
    background:rgba(255,255,255,0.08);
    color:white;
}

/* ===== MAIN CONTENT ===== */
.main-content{
    margin-left:260px;
    width:calc(100% - 260px);
    position: relative;
}

/* Top Navigation Bar */
.top-nav {
    height: 70px;
    background: rgba(255,255,255,0.7);
    backdrop-filter: blur(12px);
    display: flex;
    align-items: center;
    justify-content: space-between;
    padding: 0 40px;
    border-bottom: 1px solid var(--border);
    position: sticky;
    top: 0;
    z-index: 900;
}

.container{
    max-width:900px;
    margin:40px auto;
    padding:0 20px;
}

/* ===== MODERN CARD STYLE ===== */
.card{
    background:var(--card);
    backdrop-filter: blur(10px);
    border-radius:24px;
    border: 1px solid rgba(255,255,255,0.6);
    padding:40px;
    box-shadow: 0 20px 25px -5px rgba(0,0,0,0.05), 0 10px 10px -5px rgba(0,0,0,0.02);
    margin-bottom:40px;
}

.section-label{
    font-size:.7rem;
    font-weight:800;
    color:var(--primary);
    letter-spacing:2px;
    text-transform:uppercase;
}
.card-title{
    font-size:1.75rem;
    font-weight:800;
    margin:10px 0 30px;
    letter-spacing: -0.025em;
}

/* ===== FORM ELEMENTS ===== */
.form-grid{
    display:grid;
    grid-template-columns:1fr 1fr;
    gap:25px;
    margin-bottom:25px;
}
.field label{
    font-size:.85rem;
    font-weight:700;
    margin-bottom:10px;
    display:block;
    color: #334155;
}
input, textarea{
    width:100%;
    padding:14px 18px;
    border-radius:14px;
    border:1px solid var(--border);
    background: rgba(248, 250, 252, 0.8);
    font-family: inherit;
    font-size: .95rem;
}
input:focus, textarea:focus{
    outline:none;
    border-color:var(--primary);
    background:white;
    box-shadow: 0 0 0 4px var(--primary-glow);
}

.btn{
    background:var(--primary);
    color:white;
    padding:16px 35px;
    border-radius:14px;
    border:none;
    font-weight:700;
    cursor:pointer;
    display: flex;
    align-items: center;
    gap: 10px;
}
.btn:hover{
    transform: translateY(-2px);
    box-shadow: 0 10px 15px -3px rgba(79, 70, 229, 0.4);
}

/* ===== TABLE / HISTORY ===== */
.table-card{
    background: white;
    border-radius: 24px;
    border: 1px solid var(--border);
    overflow: hidden;
}
.table-header{
    padding:25px 30px;
    font-weight:800;
    display: flex;
    justify-content: space-between;
    align-items: center;
}
table{width:100%; border-collapse:collapse;}
th{
    text-align:left;
    padding:15px 30px;
    font-size:.65rem;
    text-transform:uppercase;
    letter-spacing:1px;
    background: #f8fafc;
    color: var(--muted);
}
td{padding:20px 30px; border-top: 1px solid #f1f5f9;}

.status{
    padding:6px 14px;
    border-radius:10px;
    font-size:.7rem;
    font-weight:800;
    text-transform: uppercase;
}
.Pending{background:#fffbeb; color:#92400e; border: 1px solid #fef3c7;}
.Approved{background:#ecfdf5; color:#065f46; border: 1px solid #d1fae5;}
.Rejected{background:#fef2f2; color:#991b1b; border: 1px solid #fee2e2;}

.logout-link {
    color: #ef4444;
    text-decoration: none;
    font-weight: 700;
    font-size: 0.85rem;
    padding: 8px 16px;
    background: #fef2f2;
    border-radius: 10px;
}

@media(max-width:900px){
    .sidebar{display:none}
    .main-content{margin-left:0; width:100%;}
    .form-grid{grid-template-columns: 1fr;}
}
</style>
</head>

<body>

<aside class="sidebar">
    <div class="sidebar-header">Payroll Portal</div>
    <nav class="nav-links">
        <a href="EmployeeDashboard"><i data-lucide="layout-dashboard"></i> Overview</a>
        <a href="EmployeeLeaveRequest" class="active"><i data-lucide="calendar"></i> Leave Requests</a>
        <a href="ChangePasswordServlet"><i data-lucide="lock"></i> Security</a>
    </nav>
</aside>

<main class="main-content">
    <header class="top-nav">
        <div style="font-weight: 600; color: var(--muted)">Management / <span style="color: var(--text)">Leave</span></div>
        <a href="LogoutServlet" class="logout-link">Logout</a>
    </header>

    <div class="container">
        <% if("1".equals(request.getParameter("success"))){ %>
        <div class="card" style="padding:15px 25px; border-left: 5px solid #10b981; margin-bottom: 20px;">
            <div style="display:flex; align-items:center; gap:12px; color:#065f46; font-weight:600;">
                <i data-lucide="check-circle"></i> Request submitted successfully!
            </div>
        </div>
        <% } %>

        <section class="card">
            <span class="section-label">Application Form</span>
            <h2 class="card-title">Request Time Off</h2>

            <form action="EmployeeLeaveRequest" method="post" id="leaveForm">
                <div class="form-grid">
                    <div class="field">
                        <label>Start Date</label>
                        <input type="date" name="start_date" id="start_date" required>
                    </div>
                    <div class="field">
                        <label>End Date</label>
                        <input type="date" name="end_date" id="end_date" required>
                    </div>
                </div>

                <div class="field">
                    <label>Reason for Leave</label>
                    <textarea name="reason" rows="3" placeholder="Explain your request..." required></textarea>
                </div>

                <div style="display:flex; justify-content: flex-end; margin-top: 20px;">
                    <button class="btn" id="submitBtn">
                        <i data-lucide="send"></i> Submit Application
                    </button>
                </div>
            </form>
        </section>

        <section class="table-card">
            <div class="table-header">
                <span>Recent History</span>
                <i data-lucide="history" style="color: var(--muted)"></i>
            </div>
            <table>
                <thead>
                    <tr>
                        <th>Period</th>
                        <th>Reason</th>
                        <th>Status</th>
                    </tr>
                </thead>
                <tbody>
                    <%
                    try(Connection con=DBConnection.getConnection()){
                    PreparedStatement ps=con.prepareStatement(
                    "SELECT * FROM leave_requests WHERE user_id=? ORDER BY id DESC LIMIT 5");
                    ps.setInt(1,userId);
                    ResultSet rs=ps.executeQuery();
                    boolean found=false;
                    while(rs.next()){
                    found=true;
                    String status=rs.getString("status");
                    %>
                    <tr>
                        <td>
                            <div style="font-weight:700;"><%=rs.getDate("start_date")%></div>
                            <div style="font-size: 0.75rem; color:var(--muted)">to <%=rs.getDate("end_date")%></div>
                        </td>
                        <td style="color:var(--muted); font-size: 0.85rem;"><%=rs.getString("reason")%></td>
                        <td><span class="status <%=status%>"><%=status%></span></td>
                    </tr>
                    <% }
                    if(!found){ %>
                    <tr><td colspan="3" style="text-align:center;padding:50px;color:var(--muted)">No records found.</td></tr>
                    <% }}catch(Exception e){ %>
                    <tr><td colspan="3" style="text-align:center; padding:20px;">Error loading data.</td></tr>
                    <% } %>
                </tbody>
            </table>
        </section>
    </div>
</main>

<script>
    // Initialize Icons
    lucide.createIcons();

    const today=new Date().toISOString().split('T')[0];
    start_date.min=today;
    end_date.min=today;
    start_date.onchange=()=>end_date.min=start_date.value;

    leaveForm.onsubmit=()=>{
        submitBtn.innerHTML = '<i data-lucide="loader" class="spin"></i> Submitting...';
        submitBtn.disabled=true;
        submitBtn.style.opacity=.7;
        lucide.createIcons();
    };
</script>

</body>
</html>