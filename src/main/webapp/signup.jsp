<%@ page import="model.User" %>
<!DOCTYPE html>
<html>

<head>

<meta charset="UTF-8">

<title>Signup</title>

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

<a href="login.jsp">Login</a>

</div>

</div>

<div style="width:400px;
margin:80px auto;
background:rgba(255,255,255,0.05);
padding:40px;
border-radius:20px;">

<h1 style="text-align:center;">
Create Account
</h1>

<form action="signup" method="post">

<input type="text"
name="name"
placeholder="Enter Name"
required
style="width:100%;
padding:15px;
margin-top:20px;">

<input type="email"
name="email"
placeholder="Enter Email"
required
style="width:100%;
padding:15px;
margin-top:20px;">

<input type="password"
name="password"
placeholder="Enter Password"
required
style="width:100%;
padding:15px;
margin-top:20px;">

<button class="btn"
style="border:none;width:100%;">

Signup

</button>

</form>

</div>

</body>
</html>