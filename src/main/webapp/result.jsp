<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!DOCTYPE html>
<html>
<head>
    <title>Registration Successful</title>
    <style>
        body { font-family: Arial, sans-serif; background: #f4f6f8; padding: 40px; }
        .card { max-width: 700px; margin: auto; background: #fff; padding: 24px; border-radius: 8px; box-shadow: 0 2px 8px rgba(0,0,0,0.1); }
        h2 { color: #2e7d32; margin-top: 0; }
        .details p { margin: 6px 0; }
        table { width: 100%; border-collapse: collapse; margin-top: 20px; }
        th, td { border: 1px solid #ddd; padding: 8px; text-align: left; font-size: 14px; }
        th { background: #0056b3; color: #fff; }
        a.btn { display: inline-block; margin-top: 18px; padding: 8px 16px; background: #0056b3; color: #fff; text-decoration: none; border-radius: 4px; }
    </style>
</head>
<body>
<div class="card">
    <h2>Registration Successful</h2>

    <div class="details">
        <p><strong>Name:</strong> ${student.name}</p>
        <p><strong>Roll No:</strong> ${student.rollNo}</p>
        <p><strong>Email:</strong> ${student.email}</p>
        <p><strong>Branch:</strong> ${student.branch}</p>
        <p><strong>Semester:</strong> ${student.semester}</p>
    </div>

    <h3>All Registered Students</h3>
    <table>
        <tr>
            <th>Roll No</th>
            <th>Name</th>
            <th>Email</th>
            <th>Branch</th>
            <th>Semester</th>
        </tr>
        <c:forEach var="s" items="${applicationScope.studentList}">
            <tr>
                <td>${s.rollNo}</td>
                <td>${s.name}</td>
                <td>${s.email}</td>
                <td>${s.branch}</td>
                <td>${s.semester}</td>
            </tr>
        </c:forEach>
    </table>

    <a class="btn" href="register.jsp">Register Another Student</a>
</div>
</body>
</html>