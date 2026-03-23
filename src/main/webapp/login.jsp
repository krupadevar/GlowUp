<%@ page language="java" contentType="text/html; charset=UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <title>GlowUp - Login</title>
    <style>
        body { font-family: Arial, sans-serif; background: #f0f0f0; display: flex; justify-content: center; padding: 80px; }
        .form-box { background: white; padding: 30px; border-radius: 15px; width: 380px; box-shadow: 0 4px 15px rgba(0,0,0,0.1); }
        h2 { color: #e91e8c; text-align: center; }
        input { width: 100%; padding: 10px; margin: 8px 0; border: 1px solid #ddd; border-radius: 8px; box-sizing: border-box; }
        .btn { background: #e91e8c; color: white; padding: 12px; width: 100%; border: none; border-radius: 25px; font-size: 16px; cursor: pointer; margin-top: 10px; }
        .btn:hover { background: #c2185b; }
        p { text-align: center; }
        a { color: #e91e8c; }
        .error { color: red; text-align: center; }
    </style>
</head>
<body>
<div class="form-box">
    <h2>💪 Login to GlowUp</h2>
    <% String error = request.getParameter("error");
        if (error != null) { %><p class="error"><%= error %></p><% } %>
    <form action="LoginServlet" method="post">
        <input type="email" name="email" placeholder="Email" required/>
        <input type="password" name="password" placeholder="Password" required/>
        <button type="submit" class="btn">Login</button>
    </form>
    <p>No account? <a href="register.jsp">Register here</a></p>
</div>
</body>
</html>