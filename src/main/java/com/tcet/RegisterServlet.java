package com.tcet;

import jakarta.servlet.RequestDispatcher;
import jakarta.servlet.ServletContext;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

import java.io.IOException;
import java.util.ArrayList;
import java.util.List;

@WebServlet("/register")
public class RegisterServlet extends HttpServlet {

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String name = request.getParameter("name");
        String rollNo = request.getParameter("rollNo");
        String email = request.getParameter("email");
        String branch = request.getParameter("branch");
        String semester = request.getParameter("semester");

        // Basic validation
        if (name == null || name.trim().isEmpty() || rollNo == null || rollNo.trim().isEmpty()) {
            request.setAttribute("error", "Name and Roll Number are required.");
            RequestDispatcher rd = request.getRequestDispatcher("register.jsp");
            rd.forward(request, response);
            return;
        }

        Student student = new Student(name.trim(), rollNo.trim(), email.trim(), branch, semester);

        // Save to shared ServletContext list so all registrations persist while server runs
        ServletContext context = getServletContext();
        @SuppressWarnings("unchecked")
        List<Student> studentList = (List<Student>) context.getAttribute("studentList");
        if (studentList == null) {
            studentList = new ArrayList<>();
            context.setAttribute("studentList", studentList);
        }
        studentList.add(student);

        // Pass the newly registered student to result.jsp
        request.setAttribute("student", student);
        RequestDispatcher rd = request.getRequestDispatcher("result.jsp");
        rd.forward(request, response);
    }

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        response.sendRedirect("register.jsp");
    }
}