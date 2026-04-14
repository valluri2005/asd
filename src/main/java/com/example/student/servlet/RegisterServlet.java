package com.example.student.servlet;

import com.example.student.dao.StudentDAO;
import com.example.student.model.Student;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

import java.io.IOException;

@WebServlet(name = "RegisterServlet", urlPatterns = "/register")
public class RegisterServlet extends HttpServlet {
    private final StudentDAO studentDAO = new StudentDAO();

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        request.setCharacterEncoding("UTF-8");
        String name = request.getParameter("name");
        String email = request.getParameter("email");
        String department = request.getParameter("department");
        String ageParam = request.getParameter("age");

        int age = 0;
        try {
            age = Integer.parseInt(ageParam);
        } catch (NumberFormatException e) {
            request.setAttribute("error", "Age must be a valid number.");
            request.getRequestDispatcher("/index.jsp").forward(request, response);
            return;
        }

        Student student = new Student(name, email, department, age);
        studentDAO.addStudent(student);
        response.sendRedirect(request.getContextPath() + "/students");
    }
}
