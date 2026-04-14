<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Student Registration</title>
    <style>
        body { font-family: Arial, sans-serif; margin: 40px; }
        form { max-width: 420px; }
        label { display: block; margin-top: 12px; }
        input, select { width: 100%; padding: 8px; margin-top: 4px; }
        button { margin-top: 16px; padding: 10px 14px; }
        .error { color: darkred; margin-top: 12px; }
        .links { margin-top: 24px; }
    </style>
</head>
<body>
<h1>Register Student</h1>
<form action="${pageContext.request.contextPath}/register" method="post">
    <label for="name">Name</label>
    <input type="text" id="name" name="name" required>

    <label for="email">Email</label>
    <input type="email" id="email" name="email" required>

    <label for="department">Department</label>
    <input type="text" id="department" name="department" required>

    <label for="age">Age</label>
    <input type="number" id="age" name="age" min="1" max="120" required>

    <button type="submit">Save Student</button>
</form>

<% if (request.getAttribute("error") != null) { %>
    <div class="error"><%= request.getAttribute("error") %></div>
<% } %>

<div class="links">
    <a href="${pageContext.request.contextPath}/students">View All Students</a><br>
    <a href="${pageContext.request.contextPath}/search">Search Students</a>
</div>
</body>
</html>
