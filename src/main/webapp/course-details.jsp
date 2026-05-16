<%@ page import="java.util.ArrayList" %>
<%@ page import="model.Course" %>

<%

String idStr = request.getParameter("id");

int courseId = Integer.parseInt(idStr);

String title = "";
String description = "";

if(courseId == 1){

title = "Java Full Stack Development";

description =
"Master Java, JSP, Servlets, JDBC, Spring Boot and MySQL.";

}
else if(courseId == 2){

title = "Frontend Development";

description =
"Learn HTML, CSS, JavaScript and React development.";

}
else if(courseId == 3){

title = "Python Programming";

description =
"Master Python for backend, automation and AI.";

}

%>

<!DOCTYPE html>
<html>

<head>

<meta charset="UTF-8">

<title>Course Details</title>

<link rel="stylesheet" href="css/style.css">

</head>

<body>

<!-- NAVBAR -->

<div class="navbar">

<div class="logo">
LearnHub
</div>

<div class="nav-links">

<a href="index.jsp">Home</a>

<a href="courses">Courses</a>

<a href="mycourses.jsp">My Learning</a>

<a href="dashboard.jsp">Dashboard</a>

<a href="logout">Logout</a>

</div>

</div>

<!-- COURSE DETAILS -->

<div style="padding:80px;">

<h1>

<%= title %>

</h1>

<br>

<p style="
color:#cbd5e1;
font-size:18px;
line-height:1.8;
">

<%= description %>

</p>

<br><br>

<h2>
Course Lessons
</h2>

<br>

<%

if(courseId == 1){

%>

<div class="feature-box">
<h3><input type="checkbox"> Introduction to Java</h3>
</div>

<br>

<div class="feature-box">
<h3><input type="checkbox"> OOP Concepts</h3>
</div>

<br>

<div class="feature-box">
<h3><input type="checkbox"> JDBC Connectivity</h3>
</div>

<br>

<div class="feature-box">
<h3><input type="checkbox"> JSP and Servlets</h3>
</div>

<br>

<div class="feature-box">
<h3><input type="checkbox"> Spring Boot Basics</h3>
</div>

<%

}
else if(courseId == 2){

%>

<div class="feature-box">
<h3><input type="checkbox"> HTML Basics</h3>
</div>

<br>

<div class="feature-box">
<h3><input type="checkbox"> CSS Styling</h3>
</div>

<br>

<div class="feature-box">
<h3><input type="checkbox"> JavaScript Fundamentals</h3>
</div>

<br>

<div class="feature-box">
<h3><input type="checkbox"> Responsive Design</h3>
</div>

<br>

<div class="feature-box">
<h3><input type="checkbox"> React Introduction</h3>
</div>

<%

}
else if(courseId == 3){

%>

<div class="feature-box">
<h3><input type="checkbox"> Python Basics</h3>
</div>

<br>

<div class="feature-box">
<h3><input type="checkbox"> Functions and Loops</h3>
</div>

<br>

<div class="feature-box">
<h3><input type="checkbox"> File Handling</h3>
</div>

<br>

<div class="feature-box">
<h3><input type="checkbox"> Python OOP</h3>
</div>

<br>

<div class="feature-box">
<h3><input type="checkbox"> Introduction to AI</h3>
</div>

<%

}

%>

<br><br>

<div style="margin-top:20px;">

<div style="
background:#1e293b;
height:12px;
border-radius:10px;
overflow:hidden;
">

<div style="
width:70%;
background:#8b5cf6;
height:100%;
">

</div>

</div>

<p style="margin-top:10px;">
Progress: 70%
</p>

</div>

<br>

<a href="#" class="btn">
Mark Course Completed
</a>

</div>

</body>
</html>