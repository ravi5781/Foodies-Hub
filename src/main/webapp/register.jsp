<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>Register - Foodies Hub</title>

<style>
    * { margin:0; padding:0; box-sizing:border-box; font-family:'Poppins', sans-serif; }
    body {
        background: linear-gradient(135deg, #ffe6d1, #ffd1c1);
        display:flex;
        justify-content:center;
        align-items:center;
        min-height:100vh;
    }

    .register-wrapper {
        background: rgba(255,255,255,0.95);
        padding:40px 50px;
        border-radius:15px;
        box-shadow:0 12px 30px rgba(0,0,0,0.15);
        width:450px;
        max-width:90%;
        animation: fadeIn 1s ease forwards;
    }

    .register-wrapper h2 {
        text-align:center;
        color:#ff6f61;
        margin-bottom:25px;
        font-size:2rem;
    }

    form { display:flex; flex-direction:column; }

    input[type="text"], input[type="email"], input[type="password"], input[type="tel"] {
        padding:12px 15px;
        margin-bottom:10px;
        border-radius:50px;
        border:1px solid #ddd;
        outline:none;
        transition: all 0.3s ease;
    }

    input:focus {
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
        margin-top:10px;
    }

    button:hover {
        background:#ff3b2f;
        transform:scale(1.05);
        box-shadow:0 8px 15px rgba(0,0,0,0.2);
    }

    .links { text-align:center; margin-top:15px; font-size:0.95rem; }
    .links a { color:#ff6f61; font-weight:500; transition:color 0.3s; }
    .links a:hover { color:#ff3b2f; }

    .msg { text-align:center; color:green; margin-bottom:15px; font-weight:500; }
    .error-msg { text-align:center; color:red; margin-bottom:10px; font-weight:500; }

    /* Password strength bar */
    .strength-bar {
        height: 8px;
        width: 100%;
        background: #eee;
        border-radius: 4px;
        margin-bottom: 15px;
        overflow: hidden;
    }
    .strength-bar-fill {
        height: 100%;
        width: 0%;
        background: red;
        border-radius: 4px;
        transition: width 0.3s, background 0.3s;
    }

    @keyframes fadeIn { 0% { opacity:0; transform:translateY(-20px);} 100% { opacity:1; transform:translateY(0);} }

    @media (max-width:500px) { .register-wrapper { padding:30px 25px; } }
</style>

<script>
    function validatePassword() {
        const password = document.getElementById("password").value;
        const confirm = document.getElementById("confirm_password").value;
        const msg = document.getElementById("passMsg");

        const regex = /^(?=.*[a-z])(?=.*[A-Z])(?=.*\d)(?=.*[@$!%*?&]).{8,}$/;

        if(!regex.test(password)) {
            msg.textContent = "Password must be 8+ chars, include uppercase, lowercase, number & special char";
            return false;
        }

        if(password !== confirm) {
            msg.textContent = "Password and Confirm Password do not match";
            return false;
        }

        msg.textContent = "";
        return true;
    }

    function updateStrength() {
        const password = document.getElementById("password").value;
        const fill = document.getElementById("strengthFill");
        let strength = 0;

        if(password.length >= 8) strength += 1;
        if(password.match(/[A-Z]/)) strength += 1;
        if(password.match(/[a-z]/)) strength += 1;
        if(password.match(/\d/)) strength += 1;
        if(password.match(/[@$!%*?&]/)) strength += 1;

        let percent = (strength/5)*100;
        fill.style.width = percent + "%";

        if(percent <= 40) fill.style.background = "red";
        else if(percent <= 60) fill.style.background = "orange";
        else if(percent <= 80) fill.style.background = "yellowgreen";
        else fill.style.background = "green";
    }
</script>

</head>
<body>

<div class="register-wrapper">
    <h2>Register</h2>

    <% if(request.getParameter("msg") != null){ %>
        <div class="msg"><%= request.getParameter("msg") %></div>
    <% } %>

    <form action="AuthServlet" method="post" onsubmit="return validatePassword()">
        <input type="hidden" name="action" value="register">
        <input type="text" name="name" placeholder="Full Name" required>
        <input type="email" name="email" placeholder="Email" required>
        <input type="tel" name="mobile" placeholder="Mobile Number" required>

        <input type="password" name="password" id="password" placeholder="Password" required onkeyup="updateStrength()">
        <div class="strength-bar"><div class="strength-bar-fill" id="strengthFill"></div></div>

        <input type="password" name="confirm_password" id="confirm_password" placeholder="Confirm Password" required>
        <div id="passMsg" class="error-msg"></div>

        <button type="submit">Register</button>
    </form>

    <div class="links">
        <p>Already have an account? <a href="login.jsp">Login</a></p>
    </div>
</div>

</body>
</html>
