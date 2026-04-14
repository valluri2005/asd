<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Search Students</title>
    <style>
        body { font-family: Arial, sans-serif; margin: 40px; }
        input { width: 300px; padding: 8px; }
        button { padding: 8px 12px; }
        table { border-collapse: collapse; width: 100%; margin-top: 20px; }
        th, td { border: 1px solid #ccc; padding: 10px; text-align: left; }
        th { background: #f4f4f4; }
        .links { margin-top: 24px; }
    </style>
</head>
<body>
<h1>Search Students</h1>
<form method="get" action="${pageContext.request.contextPath}/search">
    <input type="text" name="query" placeholder="Search by name or email" value="<%= request.getAttribute("query") != null ? request.getAttribute("query") : "" %>">
    <button type="submit">Search</button>
</form>

<table>
    <thead>
    <tr>
        <th>ID</th>
        <th>Name</th>
        <th>Email</th>
        <th>Department</th>
        <th>Age</th>
    </tr>
    </thead>
    <tbody>
    <%
        java.util.List<com.example.student.model.Student> students = (java.util.List<com.example.student.model.Student>) request.getAttribute("students");
        if (students != null && !students.isEmpty()) {
            for (com.example.student.model.Student student : students) {
    %>
    <tr>
        <td><%= student.getId() %></td>
        <td><%= student.getName() %></td>
        <td><%= student.getEmail() %></td>
        <td><%= student.getDepartment() %></td>
        <td><%= student.getAge() %></td>
    </tr>
    <%
            }
        } else {
    %>
    <tr>
        <td colspan="5">No matching students found.</td>
    </tr>
    <%
        }
    %>
    </tbody>
</table>
<div class="links">
    <a href="${pageContext.request.contextPath}/index.jsp">Register New Student</a><br>
    <a href="${pageContext.request.contextPath}/students">View All Students</a>
</div>
</body>
</html>
