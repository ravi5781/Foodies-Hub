<%@ page import="model.User" %>
<%
  response.setHeader("Cache-Control","no-cache, no-store, must-revalidate");
  response.setHeader("Pragma","no-cache"); 
  response.setDateHeader("Expires", 0);
  User u=(User)session.getAttribute("user");
  if(u==null){ response.sendRedirect("login.jsp"); return; }
%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Edit Profile</title>
<link rel="stylesheet" href="css/style.css">
<style>
/* ---------- Animated Gradient Background ---------- */
body {
    font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
    margin: 0;
    min-height: 100vh;
    display: flex;
    justify-content: center;
    align-items: center;
    overflow: hidden;
    position: relative;
}

body::before {
    content: "";
    position: absolute;
    top: -50%;
    left: -50%;
    width: 200%;
    height: 200%;
    background: linear-gradient(45deg, #ff9a9e, #fad0c4, #a18cd1, #fbc2eb);
    background-size: 400% 400%;
    animation: gradientMove 15s ease infinite;
    z-index: -2;
}

@keyframes gradientMove {
    0% {background-position: 0% 50%;}
    50% {background-position: 100% 50%;}
    100% {background-position: 0% 50%;}
}

/* Floating circles animation */
body::after {
    content: "";
    position: absolute;
    width: 100%;
    height: 100%;
    background: radial-gradient(circle, rgba(255,255,255,0.08) 10%, transparent 10%) repeat;
    background-size: 50px 50px;
    animation: floatCircles 20s linear infinite;
    z-index: -1;
}

@keyframes floatCircles {
    0% {background-position: 0 0;}
    100% {background-position: 100px 100px;}
}

/* ---------- Card Form Styling ---------- */
.card {
    background: rgba(255, 255, 255, 0.95);
    padding: 30px 40px;
    border-radius: 15px;
    box-shadow: 0 10px 25px rgba(0,0,0,0.15);
    width: 400px;
    transition: transform 0.3s ease, box-shadow 0.3s ease;
    z-index: 1;
}

.card:hover {
    transform: translateY(-5px);
    box-shadow: 0 15px 35px rgba(0,0,0,0.25);
}

.form {
    display: flex;
    flex-direction: column;
}

.form label {
    margin: 10px 0 5px;
    font-weight: 600;
    color: #333;
}

.form input {
    padding: 10px;
    border-radius: 8px;
    border: 1px solid #ccc;
    transition: border 0.3s ease, box-shadow 0.3s ease;
}

.form input:focus {
    border: 1px solid #ff5722;
    box-shadow: 0 0 8px rgba(255, 87, 34, 0.3);
    outline: none;
}

.btn {
    margin-top: 20px;
    padding: 12px;
    background: #ff5722;
    color: #fff;
    border: none;
    border-radius: 10px;
    font-weight: 600;
    cursor: pointer;
    transition: background 0.3s ease, transform 0.2s ease;
}

.btn:hover {
    background: #e64a19;
    transform: scale(1.05);
}

.msg {
    margin-bottom: 15px;
    color: green;
    font-weight: bold;
    text-align: center;
}

h2 {
    text-align: center;
    margin-bottom: 20px;
    color: #ff5722;
}
</style>
</head>
<body>
<div class="card">
<h2>Edit Profile</h2>
<div class="msg"><%= request.getParameter("msg")==null?"":request.getParameter("msg") %></div>
<form class="form" action="CustomerServlet" method="post">
  <input type="hidden" name="action" value="updateProfile">
  <label>Name</label>
  <input name="name" value="<%=u.getName()%>">
  
  <label>Email</label>
  <input name="email" value="<%=u.getEmail()%>">
  
  <label>Mobile</label>
  <input name="mobile" value="<%=u.getMobile()%>">
  
  <button class="btn">Save</button>
</form>
</div>
</body>
</html>
