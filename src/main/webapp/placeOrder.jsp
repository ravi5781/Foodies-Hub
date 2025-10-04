<%@ page import="java.util.*,model.FoodItem" %>
<%
    List<FoodItem> cart = (List<FoodItem>) session.getAttribute("cart");
    if(cart == null) cart = new ArrayList<>();
    double total = 0;
    for(FoodItem f : cart){ total += f.getPrice(); }
%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Place Order</title>
<style>
/* ---------- Body & Animated Gradient ---------- */
body {
    margin: 0;
    font-family: 'Poppins', sans-serif;
    min-height: 100vh;
    display: flex;
    flex-direction: column;
    align-items: center;
    background: linear-gradient(135deg, #fff1e6, #ffe4d9);
    position: relative;
    overflow: hidden;
}

/* Animated gradient overlay */
body::before {
    content: "";
    position: absolute;
    top: -50%;
    left: -50%;
    width: 200%;
    height: 200%;
    background: linear-gradient(45deg, #ff9a9e, #fad0c4, #a18cd1, #fbc2eb);
    background-size: 400% 400%;
    animation: gradientMove 20s ease infinite;
    z-index: -2;
}

/* Floating particles */
body::after {
    content: "";
    position: absolute;
    width: 100%;
    height: 100%;
    background: radial-gradient(circle, rgba(255,255,255,0.06) 10%, transparent 10%) repeat;
    background-size: 50px 50px;
    animation: floatCircles 25s linear infinite;
    z-index: -1;
}

/* Heading */
h2 {
    margin: 30px 0 20px;
    color: #ff6f61;
    font-size: 2em;
    animation: fadeInDown 1s ease forwards;
    opacity: 0;
}

/* Cart container */
.cart-container {
    display: flex;
    justify-content: center;
    flex-wrap: wrap;
    gap: 20px;
    margin-top: 20px;
    opacity: 0;
    transform: translateY(20px);
    animation: fadeSlideIn 1s forwards 0.5s;
}

/* Cart item card */
.cart-card {
    background: #fff;
    width: 220px;
    border-radius: 15px;
    box-shadow: 0 12px 25px rgba(0,0,0,0.1);
    overflow: hidden;
    text-align: center;
    transition: transform 0.3s ease, box-shadow 0.3s ease;
    position: relative;
}

.cart-card:hover {
    transform: translateY(-8px) scale(1.05);
    box-shadow: 0 20px 40px rgba(0,0,0,0.2);
}

/* Food image */
.cart-card img {
    width: 100%;
    height: 150px;
    object-fit: cover;
}

/* Item name shimmer */
.cart-card h3 {
    margin: 10px 0;
    color: #ff5722;
    position: relative;
    overflow: hidden;
}

.cart-card h3::before {
    content: '';
    position: absolute;
    top: 0;
    left: -75%;
    width: 50%;
    height: 100%;
    background: linear-gradient(120deg, rgba(255,255,255,0) 0%, rgba(255,255,255,0.5) 50%, rgba(255,255,255,0) 100%);
    transform: skewX(-20deg);
}

.cart-card:hover h3::before {
    animation: shimmer 2s infinite;
}

/* Price styling */
.cart-card p {
    margin: 0 0 10px;
    color: #555;
    font-weight: 600;
}

/* Total */
.total {
    margin-top: 30px;
    font-size: 1.5em;
    font-weight: 700;
    color: #388e3c;
    position: relative;
    display: inline-block;
}

.total::after {
    content: '';
    position: absolute;
    width: 100%;
    height: 3px;
    background: #388e3c;
    left: 0;
    bottom: -5px;
    transform: scaleX(0);
    transition: transform 0.3s ease;
}

.total:hover::after {
    transform: scaleX(1);
}

/* Place Order button */
.place-btn {
    margin-top: 20px;
    background: #2980b9;
    color: #fff;
    padding: 12px 25px;
    border: none;
    border-radius: 10px;
    font-size: 16px;
    cursor: pointer;
    transition: transform 0.2s ease, background 0.3s ease;
}

.place-btn:hover {
    background: #21618c;
    transform: scale(1.05);
}

/* ---------- Animations ---------- */
@keyframes fadeSlideIn {
    0% { opacity:0; transform: translateY(20px);}
    100% { opacity:1; transform: translateY(0);}
}

@keyframes fadeInDown {
    0% { opacity:0; transform: translateY(-20px);}
    100% { opacity:1; transform: translateY(0);}
}

@keyframes shimmer {
    0% { left: -75%; }
    100% { left: 125%; }
}

@keyframes gradientMove {
    0% {background-position:0% 50%;}
    50% {background-position:100% 50%;}
    100% {background-position:0% 50%;}
}

@keyframes floatCircles {
    0% {background-position: 0 0;}
    100% {background-position: 100px 100px;}
}

/* Responsive */
@media(max-width:768px){
    .cart-container { flex-direction: column; align-items: center; }
}
</style>
</head>
<body>

<div style="padding:30px; text-align:center;">
    <h2>🛒 Your Cart</h2>

    <div class="cart-container">
        <% for(FoodItem f : cart){ %>
        <div class="cart-card">
            <img src="images/foods/<%= f.getCategory().toLowerCase() %>.jpg">
            <h3><%= f.getName() %></h3>
            <p>₹<%= f.getPrice() %></p>
        </div>
        <% } %>
    </div>

    <h3 class="total">💰 Total: ₹<%= total %></h3>

    <form action="OrderServlet" method="post">
        <input type="hidden" name="action" value="placeOrder">
        <button type="submit" class="place-btn">Place Order</button>
    </form>
</div>

</body>
</html>
