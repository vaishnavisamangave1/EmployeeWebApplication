<%@ page contentType="text/html;charset=UTF-8" language="java" import="java.util.List, com.demo.Employee.EmployeeClass" %>
<%
    // ✅ Check login session
    String user = (String) session.getAttribute("user");
    if (user == null) {
        response.sendRedirect("login.jsp");
        return;
    }

    // ✅ Get data from servlet
    List<EmployeeClass> employees = (List<EmployeeClass>) request.getAttribute("employees");
    EmployeeClass editEmployee = (EmployeeClass) request.getAttribute("editEmployee");
    String message = (String) request.getAttribute("message");
    String error = (String) request.getAttribute("error");
%>

<!DOCTYPE html>
<html>
<head>
    <title>Employee Management</title>
    <style>
        body {
            font-family: Arial;
            background-color: #f5f6fa;
            margin: 0;
            padding: 0;
        }
        .container {
            width: 800px;
            margin: 30px auto;
            background: #fff;
            padding: 25px;
            border-radius: 8px;
            box-shadow: 0 0 10px #ccc;
        }
        h2 {
            text-align: center;
            color: #333;
        }
        .top {
            display: flex;
            justify-content: space-between;
            align-items: center;
        }
        a.logout {
            background: #e74c3c;
            color: white;
            padding: 6px 10px;
            border-radius: 4px;
            text-decoration: none;
        }
        a.logout:hover {
            background: #c0392b;
        }
        form {
            border: 1px solid #ddd;
            padding: 15px;
            border-radius: 6px;
            margin-bottom: 20px;
            background: #fafafa;
        }
        label {
            display: block;
            margin-top: 8px;
        }
        input[type="text"] {
            width: 100%;
            padding: 6px;
            margin-top: 4px;
            border: 1px solid #ccc;
            border-radius: 4px;
        }
        .btn {
            margin-top: 10px;
            padding: 6px 12px;
            background-color: #3498db;
            border: none;
            color: white;
            border-radius: 4px;
            cursor: pointer;
        }
        .btn:hover {
            background-color: #2980b9;
        }
        table {
            width: 100%;
            border-collapse: collapse;
        }
        table, th, td {
            border: 1px solid #ccc;
        }
        th {
            background: #3498db;
            color: white;
        }
        th, td {
            padding: 8px;
            text-align: left;
        }
        td.actions a {
            text-decoration: none;
            color: #2980b9;
            margin-right: 8px;
        }
        td.actions a:hover {
            text-decoration: underline;
        }
        .message {
            color: green;
            margin-bottom: 10px;
        }
        .error {
            color: red;
            margin-bottom: 10px;
        }
    </style>
</head>
<body>
<div class="container">
    <div class="top">
        <h2>Employee Management</h2>
        <div>
            Logged in as: <strong><%= user %></strong>
            <a href="EmployeeServlet?action=logout" class="logout">Logout</a>
        </div>
    </div>

    <% if (message != null) { %>
        <div class="message"><%= message %></div>
    <% } %>
    <% if (error != null) { %>
        <div class="error"><%= error %></div>
    <% } %>

    <!-- ✅ Employee Form -->
    <form method="post" action="EmployeeServlet">
        <label>Employee ID</label>
        <input type="text" name="empid"
               value="<%= (editEmployee != null ? editEmployee.getEmpid() : "") %>"
               <%= (editEmployee != null ? "readonly" : "") %> />

        <label>Employee Name</label>
        <input type="text" name="empname"
               value="<%= (editEmployee != null ? editEmployee.getEmpname() : "") %>" required />

        <label>Department</label>
        <input type="text" name="department"
               value="<%= (editEmployee != null ? editEmployee.getDepartment() : "") %>" required />

        <% if (editEmployee != null) { %>
            <input type="hidden" name="action" value="update" />
            <input class="btn" type="submit" value="Update" />
            <a href="EmployeeServlet" style="margin-left:10px;">Cancel</a>
        <% } else { %>
            <input type="hidden" name="action" value="save" />
            <input class="btn" type="submit" value="Save" />
        <% } %>
    </form>

    <!-- ✅ Employee Table -->
    <h3>Saved Employees</h3>
    <table>
        <thead>
        <tr>
            <th>Emp ID</th>
            <th>Emp Name</th>
            <th>Department</th>
            <th>Actions</th>
        </tr>
        </thead>
        <tbody>
        <% if (employees != null && !employees.isEmpty()) {
               for (EmployeeClass e : employees) { %>
                   <tr>
                       <td><%= e.getEmpid() %></td>
                       <td><%= e.getEmpname() %></td>
                       <td><%= e.getDepartment() %></td>
                       <td class="actions">
                           <a href="EmployeeServlet?action=edit&empid=<%= e.getEmpid() %>">Edit</a>
                           <a href="EmployeeServlet?action=delete&empid=<%= e.getEmpid() %>"
                              onclick="return confirm('Are you sure you want to delete this record?');">Delete</a>
                       </td>
                   </tr>
        <%       }
           } else { %>
            <tr><td colspan="4" style="text-align:center;">No records found.</td></tr>
        <% } %>
        </tbody>
    </table>
</div>
</body>
</html>
