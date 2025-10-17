package com.demo.Employee;

import java.sql.*;
import java.util.ArrayList;
import java.util.List;

public class EmployeeDao {

    public boolean save(EmployeeClass emp) throws SQLException {
        String sql = "INSERT INTO employees (empid, empname, department) VALUES (?, ?, ?)";
        try (Connection con = DBUtil.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {
            ps.setInt(1, emp.getEmpid());
            ps.setString(2, emp.getEmpname());
            ps.setString(3, emp.getDepartment());
            return ps.executeUpdate() > 0;
        }
    }

    public boolean update(EmployeeClass emp) throws SQLException {
        String sql = "UPDATE employees SET empname = ?, department = ? WHERE empid = ?";
        try (Connection con = DBUtil.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {
            ps.setString(1, emp.getEmpname());
            ps.setString(2, emp.getDepartment());
            ps.setInt(3, emp.getEmpid());
            return ps.executeUpdate() > 0;
        }
    }

    public boolean delete(int empid) throws SQLException {
        String sql = "DELETE FROM employees WHERE empid = ?";
        try (Connection con = DBUtil.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {
            ps.setInt(1, empid);
            return ps.executeUpdate() > 0;
        }
    }

    public EmployeeClass findById(int empid) throws SQLException {
        String sql = "SELECT empid, empname, department FROM employees WHERE empid = ?";
        try (Connection con = DBUtil.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {
            ps.setInt(1, empid);
            try (ResultSet rs = ps.executeQuery()) {
                if (rs.next()) {
                    return new EmployeeClass(rs.getInt("empid"), rs.getString("empname"), rs.getString("department"));
                }
            }
        }
        return null;
    }

    public List<EmployeeClass> findAll() throws SQLException {
        String sql = "SELECT empid, empname, department FROM employees ORDER BY empid";
        List<EmployeeClass> list = new ArrayList<>();
        try (Connection con = DBUtil.getConnection();
             PreparedStatement ps = con.prepareStatement(sql);
             ResultSet rs = ps.executeQuery()) {
            while (rs.next()) {
                list.add(new EmployeeClass(rs.getInt("empid"), rs.getString("empname"), rs.getString("department")));
            }
        }
        return list;
    }
}
