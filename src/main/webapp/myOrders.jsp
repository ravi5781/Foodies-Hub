<%@ page import="java.util.*,model.Order" %>
<%
  List<Order> orders = (List<Order>)request.getAttribute("orders");
  if(orders==null) orders = new ArrayList<>();
%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>My Orders</title>
<style>
/* ---------- Body & Animated Gradient ---------- */
body {
    font-family: 'Poppins', sans-serif;
    margin: 0;
    padding: 0;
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

/* Page heading */
h2 {
    text-align: center;
    margin: 30px 0;
    color: #ff6f61;
    font-size: 2em;
    letter-spacing: 1px;
    animation: fadeInDown 1s ease forwards;
    opacity: 0;
}

/* Message */
.msg {
    margin-bottom: 20px;
    font-weight: bold;
    color: green;
    text-align: center;
}

/* Table styling */
table {
    width: 90%;
    margin: 20px auto 40px;
    border-collapse: collapse;
    background: #fff;
    border-radius: 15px;
    overflow: hidden;
    box-shadow: 0 12px 25px rgba(0,0,0,0.1);
    transition: transform 0.3s ease;
}

table:hover {
    transform: translateY(-3px);
}

th, td {
    padding: 12px 15px;
    text-align: center;
    border-bottom: 1px solid #eee;
    transition: background 0.3s ease;
}

th {
    background: #ff6f61;
    color: #fff;
    font-size: 1em;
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

td.status::before {
    content: '';
    position: absolute;
    top: 0;
    left: -75%;
    width: 50%;
    height: 100%;
    background: linear-gradient(120deg, rgba(255,255,255,0) 0%, rgba(255,255,255,0.5) 50%, rgba(255,255,255,0) 100%);
    transform: skewX(-20deg);
}

td.status:hover::before {
    animation: shimmer 2s infinite;
}

/* Buttons */
.btn {
    padding: 8px 12px;
    border: none;
    border-radius: 8px;
    font-weight: 600;
    cursor: pointer;
    transition: transform 0.2s ease, background 0.3s ease;
}

.btn.danger {
    background: #ff5722;
    color: #fff;
}

.btn.danger:hover {
    background: #e64a19;
    transform: scale(1.05);
}

/* ---------- Animations ---------- */
@keyframes fadeInDown {
    0% { opacity: 0; transform: translateY(-20px);}
    100% { opacity: 1; transform: translateY(0);}
}

@keyframes shimmer {
    0% { left: -75%; }
    100% { left: 125%; }
}

@keyframes gradientMove {
    0% {background-position: 0% 50%;}
    50% {background-position: 100% 50%;}
    100% {background-position: 0% 50%;}
}

@keyframes floatCircles {
    0% {background-position: 0 0;}
    100% {background-position: 100px 100px;}
}

/* Responsive */
@media(max-width:768px){
    table { width: 95%; }
}
</style>
</head>
<body>

<h2>My Orders</h2>
<div class="msg"><%= request.getParameter("msg")==null?"":request.getParameter("msg") %></div>

<table>
  <tr>
    <th>ID</th>
    <th>Total</th>
    <th>Status</th>
    <th>Date</th>
    <th>Action</th>
  </tr>
  <% for(Order o:orders){ %>
    <tr>
      <td><%=o.getId()%></td>
      <td>₹<%=String.format("%.2f", o.getTotal()) %></td>
      <td class="status"><%=o.getStatus()%></td>
      <td><%=o.getCreatedAt()%></td>
      <td>
        <% if("PLACED".equals(o.getStatus())){ %>
          <form action="CustomerServlet" method="post" style="display:inline;">
            <input type="hidden" name="action" value="cancel" />
            <input type="hidden" name="orderId" value="<%=o.getId()%>" />
            <button class="btn danger">Cancel</button>
          </form>
        <% } else { %> — <% } %>
      </td>
    </tr>
  <% } %>
</table>

</body>
</html>
