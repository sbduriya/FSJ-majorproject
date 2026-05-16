<%@ page import="model.User" %>
<%@ page language="java" contentType="text/html; charset=UTF-8"
pageEncoding="UTF-8"%>

<%@ page import="java.util.ArrayList" %>
<%@ page import="model.Course" %>

<!DOCTYPE html>
<html>

<head>

<meta charset="UTF-8">

<title>Courses</title>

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

<!-- TITLE -->

<h1 class="section-title">
Popular Courses
</h1>

<!-- COURSE CONTAINER -->

<div class="course-container">

<%

ArrayList<Course> list =
(ArrayList<Course>) request.getAttribute("courses");

if(list != null){

for(Course c : list){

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

<p style="margin-top:10px;color:#8b5cf6;">
⭐ 4.8 Rating
</p>

<p style="margin-top:5px;color:#cbd5e1;">
12,000+ Students
</p>

<br>

<p>
Duration:
<%= c.getDuration() %>
</p>

<a href="enroll?id=<%= c.getId() %>" class="btn">
Enroll Now
</a>

</div>

</div>

<%
}
}
%>

</div>

</body>
</html>