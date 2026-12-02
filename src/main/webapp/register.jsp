<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!DOCTYPE html>
<html>
<head>
    <title>Student Registration</title>
    <style>
        body { font-family: Arial, sans-serif; background: #f4f6f8; padding: 40px; }
        .card { max-width: 420px; margin: auto; background: #fff; padding: 24px; border-radius: 8px; box-shadow: 0 2px 8px rgba(0,0,0,0.1); }
        h2 { margin-top: 0; color: #222; }
        label { display: block; margin-top: 12px; font-weight: bold; font-size: 14px; }
        input, select { width: 100%; padding: 8px; margin-top: 4px; box-sizing: border-box; border: 1px solid #ccc; border-radius: 4px; }
        button { width: 100%; margin-top: 20px; padding: 10px; background: #0056b3; color: #fff; border: none; border-radius: 4px; font-size: 15px; cursor: pointer; }
        button:hover { background: #004494; }
        .error { color: #c0392b; font-size: 14px; margin-bottom: 10px; }
    </style>
</head>
<body>
<div class="card">
    <h2>Student Registration</h2>

    <c:if test="${not empty error}">
        <p class="error">${error}</p>
    </c:if>

    <form action="register" method="post">
        <label>Full Name</label>
        <input type="text" name="name" placeholder="e.g. Animesh Pal" required>

        <label>Roll Number</label>
        <input type="text" name="rollNo" placeholder="e.g. 63" required>

        <label>Email</label>
        <input type="email" name="email" placeholder="e.g. student@tcetmumbai.in" required>

        <label>Branch</label>
        <select name="branch">
            <option value="Computer Engineering">Computer Engineering</option>
            <option value="IT">Information Technology</option>
            <option value="AI & DS">AI &amp; Data Science</option>
            <option value="EXTC">EXTC</option>
        </select>

        <label>Semester</label>
        <select name="semester">
            <option value="Sem 1">Semester 1</option>
            <option value="Sem 2">Semester 2</option>
            <option value="Sem 3" selected>Semester 3</option>
            <option value="Sem 4">Semester 4</option>
            <option value="Sem 5">Semester 5</option>
            <option value="Sem 6">Semester 6</option>
            <option value="Sem 7">Semester 7</option>
            <option value="Sem 8">Semester 8</option>
        </select>

        <button type="submit">Register Student</button>
    </form>
</div>
</body>
</html>