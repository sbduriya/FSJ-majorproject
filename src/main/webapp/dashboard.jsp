<%@ page import="model.User" %>

<%

User user = (User) session.getAttribute("user");

if(user == null){

response.sendRedirect("login.jsp");

return;
}

%>

<!DOCTYPE html>
<html>

<head>

<meta charset="UTF-8">

<title>Dashboard</title>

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

<div style="padding:80px;">

<h1>
Welcome,
<%= user.getName() %> 👋
</h1>

<br>

<div class="course-container">

<div class="feature-box">
<h2>📚 Enrolled Courses</h2>
<p>3 Courses</p>
</div>

<div class="feature-box">
<h2>⏳ Learning Progress</h2>
<p>70% Completed</p>
</div>

<div class="feature-box">
<h2>🏆 Certificates</h2>
<p>1 Earned</p>
</div>

</div>

<div class="feature-box">

<h2>Your Dashboard</h2>

<br>

<p>Email:
<%= user.getEmail() %>
</p>

<br>

<p>
You can continue learning your enrolled courses.
</p>

<br>

<a href="mycourses.jsp" class="btn">
Go To My Learning
</a>

</div>

</div>

</body>
</html>