<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!DOCTYPE html>
<html>
<head>
    <title>Student Marks Management</title>
    <style>
        body { font-family: Arial, sans-serif; background: #f4f6f8; padding: 40px; }
        .card { max-width: 440px; margin: auto; background: #fff; padding: 24px; border-radius: 8px; box-shadow: 0 2px 8px rgba(0,0,0,0.1); }
        h2 { margin-top: 0; color: #222; }
        label { display: block; margin-top: 12px; font-weight: bold; font-size: 14px; }
        input { width: 100%; padding: 8px; margin-top: 4px; box-sizing: border-box; border: 1px solid #ccc; border-radius: 4px; }
        button { width: 100%; margin-top: 20px; padding: 10px; background: #0056b3; color: #fff; border: none; border-radius: 4px; font-size: 15px; cursor: pointer; }
        button:hover { background: #004494; }
        .error { color: #c0392b; font-size: 14px; margin-bottom: 10px; }
    </style>
</head>
<body>
<div class="card">
    <h2>Enter Student Marks</h2>

    <c:if test="${not empty error}">
        <p class="error">${error}</p>
    </c:if>

    <form action="marks" method="post">
        <label>Roll Number</label>
        <input type="text" name="rollNo" placeholder="e.g. 63" required>

        <label>Student Name</label>
        <input type="text" name="name" placeholder="e.g. Animesh Pal" required>

        <label>DSA Marks (0–100)</label>
        <input type="number" name="dsa" min="0" max="100" required>

        <label>DBMS Marks (0–100)</label>
        <input type="number" name="dbms" min="0" max="100" required>

        <label>Java Marks (0–100)</label>
        <input type="number" name="java" min="0" max="100" required>

        <label>Discrete Maths Marks (0–100)</label>
        <input type="number" name="maths" min="0" max="100" required>

        <button type="submit">Calculate &amp; Save Marks</button>
    </form>
</div>
</body>
</html>