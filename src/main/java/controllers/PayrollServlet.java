package controllers;

import dao.PayrollDAO;
import dao.EmployeeDAO; // Added this
import models.Payroll;
import models.Employee; // Added this
import java.io.IOException;
import java.util.List;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;

@WebServlet("/PayrollServlet") 
public class PayrollServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;
    private PayrollDAO payrollDAO = new PayrollDAO();
    private EmployeeDAO employeeDAO = new EmployeeDAO(); // Initialize EmployeeDAO

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        HttpSession session = request.getSession(false);
        if (session == null || !"admin".equals(session.getAttribute("role"))) {
            response.sendRedirect(request.getContextPath() + "/index.html");
            return;
        }

        try {
            List<Payroll> payrollList = payrollDAO.getAllPayrolls();
            request.setAttribute("payrollList", payrollList);
            request.getRequestDispatcher("/WEB-INF/jsp/payroll.jsp").forward(request, response);
        } catch (Exception e) {
            e.printStackTrace();
            response.sendRedirect("AdminDashboard?error=load_failed");
        }
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        
        HttpSession session = request.getSession(false);
        if (session == null || !"admin".equals(session.getAttribute("role"))) {
            response.sendRedirect(request.getContextPath() + "/index.html");
            return;
        }

        try {
            int empId = Integer.parseInt(request.getParameter("employeeId"));
            
            // 1. Fetch Employee from DB to get their fixed salary
            Employee emp = employeeDAO.getEmployeeById(empId);
            
            if (emp == null) {
                response.sendRedirect("PayrollServlet?error=invalid_emp");
                return;
            }

            // 2. Map data to Payroll object
            Payroll p = new Payroll();
            p.setEmployeeId(empId);
            p.setMonth(request.getParameter("month"));
            
            // AUTOMATICALLY use salary from Employee table
            p.setBasicSalary(emp.getSalary()); 
            
            p.setDeductions(Double.parseDouble(request.getParameter("deductions")));
            p.setAllowances(Double.parseDouble(request.getParameter("allowances")));

            // 3. Save to Database
            boolean success = payrollDAO.generatePayroll(p);
            
            if(success) {
                response.sendRedirect("PayrollServlet?msg=success"); 
            } else {
                response.sendRedirect("PayrollServlet?error=failed");
            }
        } catch (Exception e) {
            e.printStackTrace();
            response.sendRedirect("PayrollServlet?error=exception");
        }
    }    
}