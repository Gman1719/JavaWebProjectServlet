<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.util.*" %>

<!DOCTYPE html>
<html>
<head>
    <title>Admin Reports</title>

    <style>
        body {
            font-family: Arial, sans-serif;
            background: #f8fafc;
            padding: 30px;
        }

        h1 { margin-bottom: 10px; }
        p { color: #555; }

        .grid {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(240px, 1fr));
            gap: 20px;
            margin: 30px 0;
        }

        .card {
            background: #fff;
            padding: 20px;
            border-radius: 10px;
            border: 1px solid #e5e7eb;
        }

        .value {
            font-size: 26px;
            font-weight: bold;
            color: #4f46e5;
        }

        .btn {
            display: inline-block;
            margin-top: 10px;
            padding: 8px 14px;
            background: #4f46e5;
            color: #fff;
            text-decoration: none;
            border-radius: 6px;
            font-size: 14px;
        }

        table {
            width: 100%;
            border-collapse: collapse;
            background: #fff;
            border-radius: 10px;
            overflow: hidden;
        }

        th, td {
            padding: 14px;
            border-bottom: 1px solid #eee;
            text-align: left;
        }

        th {
            background: #f1f5f9;
        }
    </style>
</head>

<body>

<%
    Integer totalEmployees = (Integer) request.getAttribute("totalEmployees");
    Double totalPayroll = (Double) request.getAttribute("totalPayroll");
    List<Map<String, Object>> payrollSummary =
            (List<Map<String, Object>>) request.getAttribute("payrollSummary");
%>

<h1>📊 Admin Reports</h1>
<p>Payroll and workforce overview</p>

<div class="grid">
    <div class="card">
        <h3>Total Employees</h3>
        <div class="value"><%= totalEmployees %></div>
    </div>

    <div class="card">
        <h3>Total Payroll</h3>
        <div class="value">$<%= totalPayroll %></div>
    </div>

    <div class="card">
        <h3>Attendance & Leave</h3>
        <a href="AttendanceReport" class="btn">Attendance</a>
        <a href="LeaveReport" class="btn">Leaves</a>
    </div>

    <div class="card">
        <h3>Export</h3>
        <a href="Reports?export=pdf" class="btn">Download PDF</a>
    </div>
</div>

<h2>📅 Monthly Payroll Summary</h2>

<table>
    <tr>
        <th>Month</th>
        <th>Total Salary</th>
    </tr>

<%
    if (payrollSummary != null && !payrollSummary.isEmpty()) {
        for (Map<String, Object> row : payrollSummary) {
%>
    <tr>
        <td><%= row.get("month") %></td>
        <td>$<%= row.get("total") %></td>
    </tr>
<%
        }
    } else {
%>
    <tr>
        <td colspan="2" style="text-align:center;">No data available</td>
    </tr>
<%
    }
%>
</table>

</body>
</html>
