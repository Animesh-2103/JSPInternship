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

@WebServlet("/marks")
public class MarksServlet extends HttpServlet {

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String rollNo = request.getParameter("rollNo");
        String name = request.getParameter("name");

        try {
            int dsa = Integer.parseInt(request.getParameter("dsa"));
            int dbms = Integer.parseInt(request.getParameter("dbms"));
            int java = Integer.parseInt(request.getParameter("java"));
            int maths = Integer.parseInt(request.getParameter("maths"));

            if (isInvalid(dsa) || isInvalid(dbms) || isInvalid(java) || isInvalid(maths)) {
                request.setAttribute("error", "All marks must be between 0 and 100.");
                request.getRequestDispatcher("marks.jsp").forward(request, response);
                return;
            }

            StudentMarks record = new StudentMarks(rollNo.trim(), name.trim(), dsa, dbms, java, maths);

            ServletContext context = getServletContext();
            @SuppressWarnings("unchecked")
            List<StudentMarks> marksList = (List<StudentMarks>) context.getAttribute("marksList");
            if (marksList == null) {
                marksList = new ArrayList<>();
                context.setAttribute("marksList", marksList);
            }
            marksList.add(record);

            request.setAttribute("record", record);
            RequestDispatcher rd = request.getRequestDispatcher("resultMarks.jsp");
            rd.forward(request, response);

        } catch (NumberFormatException e) {
            request.setAttribute("error", "Please enter valid numeric marks.");
            request.getRequestDispatcher("marks.jsp").forward(request, response);
        }
    }

    private boolean isInvalid(int mark) {
        return mark < 0 || mark > 100;
    }

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        response.sendRedirect("marks.jsp");
    }
}