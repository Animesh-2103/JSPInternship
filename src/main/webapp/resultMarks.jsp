<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!DOCTYPE html>
<html>
<head>
    <title>Student Marksheet</title>
    <style>
        body { font-family: Arial, sans-serif; background: #f4f6f8; padding: 40px; }
        .card { max-width: 780px; margin: auto; background: #fff; padding: 24px; border-radius: 8px; box-shadow: 0 2px 8px rgba(0,0,0,0.1); }
        h2 { margin-top: 0; color: #222; }
        .pass { color: #2e7d32; font-weight: bold; }
        .fail { color: #c0392b; font-weight: bold; }
        table { width: 100%; border-collapse: collapse; margin-top: 16px; }
        th, td { border: 1px solid #ddd; padding: 8px; text-align: center; font-size: 14px; }
        th { background: #0056b3; color: #fff; }
        a.btn { display: inline-block; margin-top: 20px; padding: 8px 16px; background: #0056b3; color: #fff; text-decoration: none; border-radius: 4px; }
    </style>
</head>
<body>
<div class="card">
    <h2>Marksheet: ${record.name} (Roll No: ${record.rollNo})</h2>

    <p>
        <strong>Total:</strong> ${record.total} / 400 &nbsp;|&nbsp;
        <strong>Percentage:</strong> ${record.percentage}% &nbsp;|&nbsp;
        <strong>Grade:</strong> ${record.grade} &nbsp;|&nbsp;
        <strong>Status:</strong>
        <span class="${record.status == 'PASS' ? 'pass' : 'fail'}">${record.status}</span>
    </p>

    <h3>All Student Marks Records</h3>
    <table>
        <tr>
            <th>Roll No</th>
            <th>Name</th>
            <th>DSA</th>
            <th>DBMS</th>
            <th>Java</th>
            <th>Maths</th>
            <th>Total</th>
            <th>%</th>
            <th>Grade</th>
            <th>Status</th>
        </tr>
        <c:forEach var="m" items="${applicationScope.marksList}">
            <tr>
                <td>${m.rollNo}</td>
                <td>${m.name}</td>
                <td>${m.dsa}</td>
                <td>${m.dbms}</td>
                <td>${m.java}</td>
                <td>${m.maths}</td>
                <td>${m.total}</td>
                <td>${m.percentage}%</td>
                <td>${m.grade}</td>
                <td class="${m.status == 'PASS' ? 'pass' : 'fail'}">${m.status}</td>
            </tr>
        </c:forEach>
    </table>

    <a class="btn" href="marks.jsp">Add Another Student</a>
</div>
</body>
</html>