<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html>
<head>
    <title>Login</title>
    <style>
        body { font-family: Arial; margin: 40px; }
        .box { width: 320px; margin: 0 auto; padding: 20px; border: 1px solid #ddd; border-radius: 6px; }
        label, input { display: block; width: 100%; margin-bottom: 10px; }
        input[type="submit"] { width: auto; padding: 6px 12px; }
        .error { color: red; margin-bottom: 10px; }
    </style>
</head>
<body>
<div class="box">
    <h2>Login</h2>
    <c:if test="${not empty error}">
        <div class="error">${error}</div>
    </c:if>

    <%-- If JSTL not available, fallback to scriptlet retrieval --%>
    <%
        String err = (String) request.getAttribute("error");
        if (err != null) {
    %>
        <div class="error"><%= err %></div>
    <%
        }
    %>

    <form method="post" action="LoginServlet">
        <label>Username</label>
        <input type="text" name="username" />
        <label>Password</label>
        <input type="password" name="password" />
        <input type="submit" value="Login" />
    </form>
</div>
</body>
</html>
