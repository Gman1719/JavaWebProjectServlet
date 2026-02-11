package controllers;

import java.io.IOException;
import java.sql.*;
import java.util.*;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import utils.DBConnection;

import com.lowagie.text.*;
import com.lowagie.text.pdf.*;
import java.awt.Color;

@WebServlet("/Reports")
public class ReportServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        
        // Validation: Ensure only admin can access
        HttpSession session = request.getSession(false);
        if (session == null || !"admin".equals(session.getAttribute("role"))) {
            response.sendRedirect("index.html");
            return;
        }

        List<Map<String, Object>> payrollSummary = new ArrayList<>();
        int totalEmployees = 0;
        int pendingLeaves = 0;
        int presentToday = 0;
        double totalPayrollAmount = 0.0;

        try (Connection con = DBConnection.getConnection()) {
            
            // 1. Get Total Employees
            String countSql = "SELECT COUNT(*) FROM users WHERE role = 'employee'";
            try (PreparedStatement ps = con.prepareStatement(countSql); ResultSet rs = ps.executeQuery()) {
                if (rs.next()) totalEmployees = rs.getInt(1);
            }

            // 2. Get Pending Leaves Count
            String leaveSql = "SELECT COUNT(*) FROM leave_requests WHERE status = 'Pending'";
            try (PreparedStatement ps = con.prepareStatement(leaveSql); ResultSet rs = ps.executeQuery()) {
                if (rs.next()) pendingLeaves = rs.getInt(1);
            }

            // 3. Get Today's Attendance
            String attSql = "SELECT COUNT(*) FROM attendance WHERE date = CURDATE() AND status = 'Present'";
            try (PreparedStatement ps = con.prepareStatement(attSql); ResultSet rs = ps.executeQuery()) {
                if (rs.next()) presentToday = rs.getInt(1);
            }

            // 4. Get Payroll Summary (Fixed Group By)
            String payrollSql = "SELECT month, SUM(net_salary) as monthly_total FROM payrolls GROUP BY month";
            try (PreparedStatement ps = con.prepareStatement(payrollSql); ResultSet rs = ps.executeQuery()) {
                while (rs.next()) {
                    Map<String, Object> row = new HashMap<>();
                    double monthlyTotal = rs.getDouble("monthly_total");
                    row.put("month", rs.getString("month"));
                    row.put("total", monthlyTotal);
                    payrollSummary.add(row);
                    totalPayrollAmount += monthlyTotal;
                }
            }

            // 5. PDF Export Logic
            if ("pdf".equalsIgnoreCase(request.getParameter("export"))) {
                exportToPDF(response, payrollSummary, totalEmployees, totalPayrollAmount);
                return;
            }

            // 6. Set Attributes for JSP
            request.setAttribute("totalEmployees", totalEmployees);
            request.setAttribute("totalPayroll", totalPayrollAmount);
            request.setAttribute("pendingLeaves", pendingLeaves);
            request.setAttribute("presentToday", presentToday);
            request.setAttribute("payrollSummary", payrollSummary);
            
            // Use the directory structure from your project overview
            request.getRequestDispatcher("/WEB-INF/jsp/reports.jsp").forward(request, response);

        } catch (Exception e) {
            e.printStackTrace();
            throw new ServletException("Report Processing Error: " + e.getMessage());
        }
    }

    private void exportToPDF(HttpServletResponse response, List<Map<String, Object>> data, int count, double total) throws IOException {
        response.setContentType("application/pdf");
        response.setHeader("Content-Disposition", "attachment; filename=Payroll_Report.pdf");
        Document doc = new Document();
        try {
            PdfWriter.getInstance(doc, response.getOutputStream());
            doc.open();
            doc.add(new Paragraph("Admin Payroll Report", FontFactory.getFont(FontFactory.HELVETICA_BOLD, 20)));
            doc.add(new Paragraph("Total Employees: " + count));
            doc.add(new Paragraph("Total Budget: $" + total));
            doc.add(new Paragraph(" "));
            
            PdfPTable table = new PdfPTable(2);
            table.addCell("Month");
            table.addCell("Net Salary");
            for (Map<String, Object> row : data) {
                table.addCell(row.get("month").toString());
                table.addCell("$" + row.get("total").toString());
            }
            doc.add(table);
        } catch (Exception e) {
            e.printStackTrace();
        } finally {
            doc.close();
        }
    }
}