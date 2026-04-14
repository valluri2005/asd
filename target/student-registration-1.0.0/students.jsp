<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>All Students</title>
    <style>
        body { font-family: Arial, sans-serif; margin: 40px; }
        table { border-collapse: collapse; width: 100%; margin-top: 20px; }
        th, td { padding: 10px; border: 1px solid #ccc; text-align: left; }
        th { background: #f4f4f4; }
        .links { margin-top: 24px; }
    </style>
</head>
<body>
<h1>All Students</h1>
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
        <td colspan="5">No students found.</td>
    </tr>
    <%
        }
    %>
    </tbody>
</table>
<div class="links">
    <a href="${pageContext.request.contextPath}/index.jsp">Register New Student</a><br>
    <a href="${pageContext.request.contextPath}/search">Search Students</a>
</div>
</body>
</html>
