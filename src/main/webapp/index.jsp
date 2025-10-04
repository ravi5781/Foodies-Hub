<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>Food Ordering System</title>

<style>
    /* ===== Reset & Basics ===== */
    * {
        margin: 0;
        padding: 0;
        box-sizing: border-box;
        font-family: 'Poppins', sans-serif;
    }
    body {
        background: #fdf2e9;
        color: #333;
    }
    a {
        text-decoration: none;
        color: inherit;
    }

    /* ===== Header ===== */
    header {
        background: #ff6f61;
        padding: 20px 50px;
        display: flex;
        justify-content: space-between;
        align-items: center;
        position: sticky;
        top: 0;
        z-index: 1000;
        box-shadow: 0 4px 6px rgba(0,0,0,0.1);
        transition: background 0.3s ease;
    }
    header:hover {
        background: #ff3b2f;
    }
    header h1 {
        font-size: 2rem;
        color: #fff;
        letter-spacing: 2px;
    }
    nav a {
        margin-left: 20px;
        font-weight: 500;
        color: #fff;
        transition: color 0.3s;
    }
    nav a:hover {
        color: #ffd700;
    }

    /* ===== Hero Section ===== */
    .hero {
        display: flex;
        flex-direction: column;
        align-items: center;
        justify-content: center;
        height: 80vh;
        background: url('https://images.unsplash.com/photo-1604908177522-5c3a6cb88117?auto=format&fit=crop&w=1650&q=80') no-repeat center center/cover;
        text-align: center;
        position: relative;
        overflow: hidden;
    }
    .hero::after {
        content: '';
        position: absolute;
        top: 0; left: 0;
        width: 100%; height: 100%;
        background: rgba(0,0,0,0.4);
        z-index: 1;
    }
    .hero-content {
        position: relative;
        z-index: 2;
        color: #fff;
        animation: fadeIn 2s ease forwards;
    }
    .hero-content h2 {
        font-size: 3rem;
        margin-bottom: 20px;
        animation: slideIn 1.5s ease forwards;
    }
    .hero-content p {
        font-size: 1.2rem;
        margin-bottom: 30px;
    }
    .hero-content a {
        background: #ffd700;
        color: #333;
        padding: 15px 30px;
        border-radius: 50px;
        font-weight: 600;
        transition: all 0.3s ease;
    }
    .hero-content a:hover {
        background: #fff;
        transform: scale(1.1);
        box-shadow: 0 8px 15px rgba(0,0,0,0.2);
    }

    /* ===== Animations ===== */
    @keyframes fadeIn {
        0% { opacity: 0; }
        100% { opacity: 1; }
    }
    @keyframes slideIn {
        0% { transform: translateY(-50px); opacity: 0; }
        100% { transform: translateY(0); opacity: 1; }
    }

    /* ===== Footer ===== */
    footer {
        text-align: center;
        padding: 20px;
        background: #333;
        color: #fff;
    }

    /* ===== Responsive ===== */
    @media (max-width: 768px) {
        .hero-content h2 {
            font-size: 2rem;
        }
        .hero-content p {
            font-size: 1rem;
        }
    }
</style>
</head>
<body>

<header>
    <h1>Foodies Hub</h1>
    <nav>
        <a href="index.jsp">Home</a>
        <a href="menu.jsp">Menu</a>
        <a href="login.jsp">Login</a>
        <a href="register.jsp">Sign Up</a>
    </nav>
</header>

<section class="hero">
    <div class="hero-content">
        <h2>Delicious Food Delivered To You</h2>
        <p>Order your favorite meals from local restaurants with just a click!</p>
        <a href="menu.jsp">Order Now</a>
    </div>
</section>

<footer>
    &copy; 2025 Foodies Hub. All rights reserved.
</footer>

</body>
</html>
