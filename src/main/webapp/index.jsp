<%@ page import="model.User" %>
<%@ page language="java" contentType="text/html; charset=UTF-8"
pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html>
<head>

<meta charset="UTF-8">

<title>LearnHub</title>

<link rel="stylesheet" href="css/style.css">

<link href="https://fonts.googleapis.com/css2?family=Poppins:wght@300;400;500;700&display=swap" rel="stylesheet">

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

<%

String loginSuccess =
(String) session.getAttribute("loginSuccess");

if(loginSuccess != null){

%>

<div style="
background:#22c55e;
padding:15px;
margin:20px auto;
width:50%;
text-align:center;
border-radius:10px;
font-weight:bold;
">

<%= loginSuccess %>

</div>

<%

session.removeAttribute("loginSuccess");

}
%>

<!-- HERO -->

<section class="hero">

<div class="hero-text">

<h1>
Upgrade Your <span>Skills</span><br>
With Modern Online Learning
</h1>

<p>
Master Java Full Stack, Web Development, Python,
AI and more with industry level courses.
</p>

<a href="courses" class="btn">
Explore Courses
</a>

</div>

<div class="hero-image">

<img src="images/study.jpg">

</div>

</section>

<!-- FEATURES -->

<h1 class="section-title">
Why Choose LearnHub?
</h1>

<section class="features">

<div class="feature-box">
<h2>🚀 Industry Courses</h2>
<p>
Learn real-world technologies with practical projects.
</p>
</div>

<div class="feature-box">
<h2>🎯 Expert Mentors</h2>
<p>
Get guidance from experienced developers.
</p>
</div>

<div class="feature-box">
<h2>📜 Certifications</h2>
<p>
Earn certificates after course completion.
</p>
</div>

</section>

<footer>

<p>
© 2026 LearnHub. All Rights Reserved.
</p>

</footer>

</body>
</html>