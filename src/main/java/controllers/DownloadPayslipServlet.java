package controllers;

import java.io.IOException;
import java.sql.*;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import com.lowagie.text.*; // Requires OpenPDF JAR
import com.lowagie.text.pdf.PdfWriter;
import utils.DBConnection;
import utils.SessionManager;

@WebServlet("/DownloadPayslip")
public class DownloadPayslipServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;

    protected void doGet(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        
        // 1. Security Check
        if (!SessionManager.checkAccess(request, response, "employee")) return;
        
        int userId = SessionManager.getUserId(request);
        String month = request.getParameter("month");

        if (month == null || month.isEmpty()) {
            response.sendRedirect("Payslips?error=invalid_month");
            return;
        }

        try (Connection con = DBConnection.getConnection()) {
            String sql = "SELECT * FROM payrolls WHERE user_id = ? AND month = ?";
            try (PreparedStatement ps = con.prepareStatement(sql)) {
                ps.setInt(1, userId);
                ps.setString(2, month);
                
                try (ResultSet rs = ps.executeQuery()) {
                    if (rs.next()) {
                        // SET HEADERS ONLY IF DATA IS FOUND
                        response.setContentType("application/pdf");
                        response.setHeader("Content-Disposition", "attachment; filename=Payslip_" + month.replace(" ", "_") + ".pdf");
                        
                        generatePDF(rs, response);
                    } else {
                        response.sendRedirect("Payslips?error=not_found");
                    }
                }
            }
        } catch (Exception e) {
            e.printStackTrace();
            // Don't redirect if the PDF has already started downloading
            if (!response.isCommitted()) {
                response.sendRedirect("Payslips?error=system_error");
            }
        }
    }

    private void generatePDF(ResultSet rs, HttpServletResponse response) throws DocumentException, IOException, SQLException {
        Document document = new Document(PageSize.A4);
        // Direct stream to response
        PdfWriter.getInstance(document, response.getOutputStream());
        
        document.open();
        
        Font headerFont = FontFactory.getFont(FontFactory.HELVETICA_BOLD, 20);
        Paragraph header = new Paragraph("EMPLOYEE PAYSLIP", headerFont);
        header.setAlignment(Element.ALIGN_CENTER);
        document.add(header);
        
        document.add(new Paragraph(" ")); // Gap
        document.add(new Paragraph("Month: " + rs.getString("month")));
        document.add(new Paragraph("--------------------------------------------------------------------------"));
        
        document.add(new Paragraph("Basic Salary:  $" + String.format("%.2f", rs.getDouble("basic_salary"))));
        document.add(new Paragraph("Allowances:    $" + String.format("%.2f", rs.getDouble("allowances"))));
        document.add(new Paragraph("Deductions:    -$" + String.format("%.2f", rs.getDouble("deductions"))));
        
        document.add(new Paragraph("--------------------------------------------------------------------------"));
        
        Font netFont = FontFactory.getFont(FontFactory.HELVETICA_BOLD, 14);
        document.add(new Paragraph("TOTAL NET PAY: $" + String.format("%.2f", rs.getDouble("net_salary")), netFont));
        
        document.close();
    }
}