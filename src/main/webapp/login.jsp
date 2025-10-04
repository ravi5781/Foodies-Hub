<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>Login - Foodies Hub</title>

<style>
    /* ===== Reset & Basics ===== */
    * { margin:0; padding:0; box-sizing:border-box; font-family:'Poppins', sans-serif; }
    body {
        background: linear-gradient(135deg, #ffe6d1, #ffd1c1);
        display:flex;
        justify-content:center;
        align-items:center;
        min-height:100vh;
    }

    /* ===== Login Card ===== */
    .login-wrapper {
        background: rgba(255,255,255,0.95);
        padding:40px 50px;
        border-radius:15px;
        box-shadow:0 12px 30px rgba(0,0,0,0.15);
        width:400px;
        max-width:90%;
        animation: fadeIn 1s ease forwards;
    }

    .login-wrapper h2 {
        text-align:center;
        color:#ff6f61;
        margin-bottom:25px;
        font-size:2rem;
    }

    /* ===== Form Styling ===== */
    form { display:flex; flex-direction:column; }

    input[type="email"], input[type="password"] {
        padding:12px 15px;
        margin-bottom:20px;
        border-radius:50px;
        border:1px solid #ddd;
        outline:none;
        transition: all 0.3s ease;
    }

    input[type="email"]:focus, input[type="password"]:focus {
        border-color:#ff6f61;
        box-shadow:0 0 10px rgba(255,111,97,0.3);
    }

    button {
        padding:12px 15px;
        border:none;
        border-radius:50px;
        background:#ff6f61;
        color:#fff;
        font-size:1rem;
        font-weight:600;
        cursor:pointer;
        transition: all 0.3s ease;
    }

    button:hover {
        background:#ff3b2f;
        transform:scale(1.05);
        box-shadow:0 8px 15px rgba(0,0,0,0.2);
    }

    .links { text-align:center; margin-top:15px; font-size:0.95rem; }

    .links a { color:#ff6f61; font-weight:500; transition:color 0.3s; }

    .links a:hover { color:#ff3b2f; }

    .error-msg { text-align:center; color:red; margin-bottom:15px; }

    @keyframes fadeIn { 0% { opacity:0; transform:translateY(-20px);} 100% { opacity:1; transform:translateY(0);} }

    @media (max-width:500px) { .login-wrapper { padding:30px 25px; } }
</style>
</head>
<body>

<div class="login-wrapper">
    <h2>Login</h2>

    <!-- Display error message if redirected with ?msg -->
    <% if(request.getParameter("msg") != null){ %>
        <div class="error-msg"><%= request.getParameter("msg") %></div>
    <% } %>

    <!-- Form for AuthServlet with action=login -->
    <form action="AuthServlet" method="post">
        <input type="hidden" name="action" value="login">
        <input type="email" name="email" placeholder="Email" required>
        <input type="password" name="password" placeholder="Password" required>
        <button type="submit">Login</button>
    </form>

    <div class="links">
        <p>Don't have an account? <a href="register.jsp">Sign Up</a></p>
        <p><a href="forgotPassword.jsp">Forgot Password?</a></p>
    </div>
</div>

</body>
</html>
