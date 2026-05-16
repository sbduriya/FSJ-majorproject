package controller;

import java.io.IOException;
import java.util.ArrayList;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

import dao.CourseDAO;
import model.Course;

@WebServlet("/courses")
public class CourseServlet extends HttpServlet {

    protected void doGet(HttpServletRequest request,
                         HttpServletResponse response)
                         throws ServletException, IOException {

        CourseDAO dao = new CourseDAO();

        ArrayList<Course> courseList = dao.getAllCourses();

        request.setAttribute("courses", courseList);

        request.getRequestDispatcher("courses.jsp")
               .forward(request, response);
    }
}
