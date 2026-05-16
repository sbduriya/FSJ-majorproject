<%@ page import="model.User" %>
<!DOCTYPE html>
<html>

<head>

<meta charset="UTF-8">

<title>Login</title>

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

<a href="signup.jsp">Signup</a>

</div>

</div>

<div style="
width:400px;
margin:80px auto;
background:rgba(255,255,255,0.05);
border:1px solid rgba(255,255,255,0.1);
backdrop-filter:blur(15px);
padding:40px;
border-radius:20px;
box-shadow:0 0 30px rgba(0,0,0,0.3);
">

<h1 style="text-align:center;">
Login
</h1>

<%

String error =
(String) request.getAttribute("errorMessage");

if(error != null){

%>

<p style="
color:red;
text-align:center;
margin-top:20px;
">

<%= error %>

</p>

<%
}
%>

<%

String success =
(String) request.getAttribute("successMessage");

if(success != null){

%>

<div style="
background:#22c55e;
padding:15px;
border-radius:10px;
margin-top:20px;
text-align:center;
color:white;
font-weight:bold;
">

<%= success %>

</div>

<%
}
%>

<form action="login" method="post">

<input type="email"
name="email"
placeholder="Enter Email"
required
style="
width:100%;
padding:15px;
margin-top:20px;
border:none;
border-radius:10px;
background:#1e293b;
color:white;
outline:none;
font-size:16px;
">

<input type="password"
name="password"
placeholder="Enter Password"
required
style="
width:100%;
padding:15px;
margin-top:20px;
border:none;
border-radius:10px;
background:#1e293b;
color:white;
outline:none;
font-size:16px;
">

<button class="btn"
style="border:none;width:100%;">

Login

</button>

</form>

</div>

</body>
</html>