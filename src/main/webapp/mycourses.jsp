<%@ page language="java" contentType="text/html; charset=UTF-8"
pageEncoding="UTF-8"%>
<%@ page import="model.User" %>
<%@ page import="java.util.ArrayList" %>
<%@ page import="model.Course" %>

<!DOCTYPE html>
<html>

<head>

<meta charset="UTF-8">

<title>My Learning</title>

<link rel="stylesheet" href="css/style.css">

</head>

<body>

<div class="navbar">

<div class="logo">
LearnHub
</div>

<div class="nav-links">

<a href="index.jsp">Home</a>

<a href="courses">Courses</a>

<a href="mycourses.jsp">My Learning</a>

<%

Object userObj = session.getAttribute("user");

if(userObj == null){

%>

<a href="login.jsp">Login</a>

<a href="signup.jsp">Signup</a>

<%
}
else{
%>

<a href="dashboard.jsp">

Welcome,
<%= ((model.User)userObj).getName() %>

</a>

<a href="logout">Logout</a>

<%
}
%>

</div>

</div>

<h1 class="section-title">
My Enrolled Courses
</h1>

<div class="course-container">

<%

ArrayList<Course> myCourses =
(ArrayList<Course>) session.getAttribute("myCourses");

if(myCourses != null){

for(Course c : myCourses){

%>

<div class="course-card">

<img src="images/<%= c.getImage() %>">

<div class="course-content">

<h2>
<%= c.getTitle() %>
</h2>

<p>
<%= c.getDescription() %>
</p>

<br>

<p>
Duration:
<%= c.getDuration() %>
</p>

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

<p style="margin-top:10px;background:linear-gradient(90deg,#8b5cf6,#06b6d4);">
Progress: 70%
</p>

</div>

<br>

<a href="course-details.jsp?id=<%= c.getId() %>"
class="btn">

Continue Learning

</a>

</div>

</div>

<%
}
}
else{
%>

<h2 style="text-align:center;">
No enrolled courses yet.
</h2>

<%
}
%>

</div>

</body>
</html>