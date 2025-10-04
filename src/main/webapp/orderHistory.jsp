<%@ page import="java.util.*,model.Order" %>
<%
    List<Order> orders = (List<Order>) request.getAttribute("orders");
    if(orders == null) orders = new ArrayList<>();
%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Order History</title>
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
    overflow-x: hidden;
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

/* Container */
.history-container {
    max-width: 900px;
    width: 95%;
    margin: 30px auto;
    background: #fff;
    padding: 20px;
    border-radius: 15px;
    box-shadow: 0 12px 25px rgba(0,0,0,0.1);
    animation: fadeSlideIn 1s forwards 0.5s;
}

/* Table */
table {
    width: 100%;
    border-collapse: collapse;
}

th, td {
    padding: 12px;
    text-align: center;
    transition: background 0.3s ease;
}

th {
    background: #ff6f61;
    color: #fff;
}

tr:hover {
    background: #fff2f0;
}

/* Status shimmer */
td.status {
    font-weight: 600;
    position: relative;
    overflow: hidden;
}

td.status.delivered::before {
    content: '';
    position: absolute;
    top: 0;
    left: -75%;
    width: 50%;
    height: 100%;
    background: linear-gradient(120deg, rgba(255,255,255,0) 0%, rgba(255,255,255,0.5) 50%, rgba(255,255,255,0) 100%);
    transform: skewX(-20deg);
    animation: shimmer 2s infinite;
}

td.status.pending {
    color: orange;
}

td.status.cancelled {
    color: red;
}

/* Confetti */
.confetti-piece {
    position: absolute;
    width: 8px;
    height: 8px;
    background: red;
    top: -10px;
    animation: fall 3s linear infinite;
    opacity: 0.8;
    z-index: 10;
    border-radius: 2px;
}

@keyframes fall {
    0% { transform: translateY(0) rotate(0deg); opacity:1;}
    100% { transform: translateY(600px) rotate(360deg); opacity:0;}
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
    .history-container { padding: 15px; }
    table th, table td { font-size: 0.9em; padding: 8px; }
}
</style>
</head>
<body>

<h2>📖 My Order History</h2>

<div class="history-container">
    <% if(orders.isEmpty()){ %>
        <p style="color:#888; text-align:center;">No orders found.</p>
    <% } else { %>
        <table>
            <tr>
                <th>Order ID</th>
                <th>Items</th>
                <th>Total</th>
                <th>Date</th>
                <th>Status</th>
            </tr>
            <% for(Order o : orders){ %>
            <tr>
                <td><%= o.getId() %></td>
                <td><%= o.getStatus() %></td>
                <td style="color:#27ae60;">₹<%= o.getTotal() %></td>
                <td><%= o.getCreatedAt() %></td>
                <td class="status 
                    <% if("Delivered".equalsIgnoreCase(o.getStatus())) { %>delivered<% } 
                       else if("Pending".equalsIgnoreCase(o.getStatus())) { %>pending<% } 
                       else { %>cancelled<% } %>">
                    <% if("Delivered".equalsIgnoreCase(o.getStatus())) { %>
                        ✔ Delivered
                    <% } else if("Pending".equalsIgnoreCase(o.getStatus())) { %>
                        ⏳ Pending
                    <% } else { %>
                        ❌ Cancelled
                    <% } %>
                </td>
            </tr>
            <% } %>
        </table>
    <% } %>
</div>

<!-- Confetti container -->
<div id="confetti-container"></div>

<script>
// Generate confetti pieces for delivered orders
<% for(Order o : orders){ %>
    <% if("Delivered".equalsIgnoreCase(o.getStatus())){ %>
        for(let i=0;i<50;i++){
            let confetti = document.createElement('div');
            confetti.classList.add('confetti-piece');
            confetti.style.left = Math.random()*window.innerWidth+'px';
            confetti.style.background = ['#ff0','#ff6f61','#00f','#0f0','#f0f'][Math.floor(Math.random()*5)];
            confetti.style.animationDuration = (2+Math.random()*2)+'s';
            document.body.appendChild(confetti);
            setTimeout(()=>{ confetti.remove(); }, 3000);
        }
    <% } %>
<% } %>
</script>

</body>
</html>
