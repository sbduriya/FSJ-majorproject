package controller;

import java.io.IOException;
import java.util.ArrayList;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

import dao.CourseDAO;
import model.Course;

@WebServlet("/enroll")
public class EnrollServlet extends HttpServlet {

    protected void doGet(HttpServletRequest request,
                         HttpServletResponse response)
                         throws ServletException, IOException {

        int id = Integer.parseInt(request.getParameter("id"));

        CourseDAO dao = new CourseDAO();

        ArrayList<Course> allCourses = dao.getAllCourses();

        Course selectedCourse = null;

        for(Course c : allCourses){

            if(c.getId() == id){
                selectedCourse = c;
                break;
            }
        }

        HttpSession session = request.getSession();

        ArrayList<Course> enrolledCourses =
        (ArrayList<Course>) session.getAttribute("myCourses");

        if(enrolledCourses == null){
            enrolledCourses = new ArrayList<>();
        }

        enrolledCourses.add(selectedCourse);

        session.setAttribute("myCourses", enrolledCourses);

        response.sendRedirect("mycourses.jsp");
    }
}