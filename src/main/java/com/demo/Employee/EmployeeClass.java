package com.demo.Employee;



public class EmployeeClass {
    private int empid;
    private String empname;
    private String department;

    public EmployeeClass() {}

    public EmployeeClass(int empid, String empname, String department) {
        this.empid = empid;
        this.empname = empname;
        this.department = department;
    }

    public int getEmpid() { return empid; }
    public void setEmpid(int empid) { this.empid = empid; }
    public String getEmpname() { return empname; }
    public void setEmpname(String empname) { this.empname = empname; }
    public String getDepartment() { return department; }
    public void setDepartment(String department) { this.department = department; }
}

