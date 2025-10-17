package com.demo.Employee;





import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import java.io.IOException;
import java.util.List;

@WebServlet("/EmployeeServlet")
public class EmployeeServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;
    private EmployeeDao dao = new EmployeeDao();

    protected void doGet(jakarta.servlet.http.HttpServletRequest request, jakarta.servlet.http.HttpServletResponse response)
            throws ServletException, IOException {
        HttpSession session = request.getSession(false);
        if (session == null || session.getAttribute("user") == null) {
            response.sendRedirect("login.jsp");
            return;
        }

        String action = request.getParameter("action");
        try {
            if ("edit".equals(action)) {
                String idStr = request.getParameter("empid");
                if (idStr != null) {
                    int empid = Integer.parseInt(idStr);
                    EmployeeClass emp = dao.findById(empid);
                    request.setAttribute("editEmployee", emp);
                }
            } else if ("delete".equals(action)) {
                String idStr = request.getParameter("empid");
                if (idStr != null) {
                    dao.delete(Integer.parseInt(idStr));
                }
                response.sendRedirect("EmployeeServlet");
                return;
            } else if ("logout".equals(action)) {
                session.invalidate();
                response.sendRedirect("login.jsp");
                return;
            }
            // default: list
            List<EmployeeClass> list = dao.findAll();
            request.setAttribute("employees", list);
            request.getRequestDispatcher("employee.jsp").forward(request, response);
        } catch (Exception e) {
            throw new ServletException(e);
        }
    }

    protected void doPost(jakarta.servlet.http.HttpServletRequest request, jakarta.servlet.http.HttpServletResponse response)
            throws ServletException, IOException {
        HttpSession session = request.getSession(false);
        if (session == null || session.getAttribute("user") == null) {
            response.sendRedirect("login.jsp");
            return;
        }

        // determine if save or update
        String action = request.getParameter("action");
        String empidStr = request.getParameter("empid");
        String empname = request.getParameter("empname");
        String department = request.getParameter("department");

        // basic validation
        if (empidStr == null || empidStr.isEmpty() || empname == null || empname.isEmpty() || department == null || department.isEmpty()) {
            request.setAttribute("error", "All fields are required.");
            doGet(request, response);
            return;
        }

        try {
            int empid = Integer.parseInt(empidStr);
            EmployeeClass emp = new EmployeeClass(empid, empname, department);

            if ("update".equals(action)) {
                dao.update(emp);
            } else {
                // default save
                dao.save(emp);
            }

            response.sendRedirect("EmployeeServlet"); // refresh list
        } catch (NumberFormatException nfe) {
            request.setAttribute("error", "Employee ID must be numeric.");
            doGet(request, response);
        } catch (Exception e) {
            throw new ServletException(e);
        }
    }
}

