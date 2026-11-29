<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <title>Login - Assignment 5</title>
    <style>
        body { font-family: Arial, sans-serif; background: #f2f5f9; margin: 0; }
        .card { max-width: 360px; margin: 9vh auto; padding: 30px; background: white;
                border-radius: 12px; box-shadow: 0 5px 22px #0001; }
        h2 { margin-top: 0; color: #243b53; }
        label { display: block; margin: 14px 0 6px; }
        input { width: 100%; box-sizing: border-box; padding: 11px; border: 1px solid #ccd4dd;
                border-radius: 6px; }
        button { width: 100%; margin-top: 20px; padding: 12px; border: 0; border-radius: 6px;
                 background: #1769aa; color: white; font-size: 16px; cursor: pointer; }
        .message { padding: 10px; border-radius: 6px; background: #eef8ee; color: #216b2a; }
        .error { background: #fff0f0; color: #a32121; }
        .hint { color: #667; font-size: 13px; margin-top: 18px; }
    </style>
</head>
<body>
<div class="card">
    <h2>Login Web Application</h2>
    <p>Assignment 5 - Maven WAR Deployment</p>
    <%
        String message = "";
        String cssClass = "message";
        if ("POST".equalsIgnoreCase(request.getMethod())) {
            String username = request.getParameter("username");
            String password = request.getParameter("password");
            if ("admin".equals(username) && "admin123".equals(password)) {
                message = "Login successful! Welcome, " + username + ".";
            } else {
                message = "Invalid username or password. Please try again.";
                cssClass = "message error";
            }
        }
    %>
    <% if (!message.isEmpty()) { %>
        <p class="<%= cssClass %>"><%= message %></p>
    <% } %>
    <form method="post" action="login.jsp">
        <label for="username">Username</label>
        <input id="username" name="username" type="text" required>
        <label for="password">Password</label>
        <input id="password" name="password" type="password" required>
        <button type="submit">Login</button>
    </form>
    <p class="hint">Demo credentials: username <b>admin</b>, password <b>admin123</b></p>
</div>
</body>
</html>
