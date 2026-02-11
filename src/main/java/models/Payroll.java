package models;

public class Payroll {
    private int id;
    private int employeeId;
    private String month;
    private double basicSalary;
    private double deductions;
    private double allowances;
    private double netSalary;

    public Payroll() {}

    public Payroll(int id, int employeeId, String month, double basicSalary, double deductions, double allowances, double netSalary) {
        this.id = id;
        this.employeeId = employeeId;
        this.month = month;
        this.basicSalary = basicSalary;
        this.deductions = deductions;
        this.allowances = allowances;
        this.netSalary = netSalary;
    }

    // Getters and Setters
    public int getId() { return id; }
    public void setId(int id) { this.id = id; }
    public int getEmployeeId() { return employeeId; }
    public void setEmployeeId(int employeeId) { this.employeeId = employeeId; }
    public String getMonth() { return month; }
    public void setMonth(String month) { this.month = month; }
    public double getBasicSalary() { return basicSalary; }
    public void setBasicSalary(double basicSalary) { this.basicSalary = basicSalary; }
    public double getDeductions() { return deductions; }
    public void setDeductions(double deductions) { this.deductions = deductions; }
    public double getAllowances() { return allowances; }
    public void setAllowances(double allowances) { this.allowances = allowances; }
    public double getNetSalary() { return netSalary; }
    public void setNetSalary(double netSalary) { this.netSalary = netSalary; }
}
