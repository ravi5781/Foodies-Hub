<%@ page import="java.util.*,model.User,model.FoodItem,dao.FoodDAO" %>
<%
  response.setHeader("Cache-Control","no-cache, no-store, must-revalidate");
  response.setHeader("Pragma","no-cache"); response.setDateHeader("Expires", 0);
  User u=(User)session.getAttribute("user");
  if(u==null || !"CUSTOMER".equals(u.getRole())){ response.sendRedirect("login.jsp"); return; }
  List<FoodItem> foods = (List<FoodItem>)request.getAttribute("foods");
  if(foods==null) foods = FoodDAO.getAll();
%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Customer Dashboard</title>
<style>
    body { font-family:'Poppins', sans-serif; background:#fdf2e9; margin:0; padding:0; }

    /* Navbar */
    .navbar {
        background:#ff6f61;
        padding:15px 30px;
        display:flex;
        gap:15px;
        flex-wrap:wrap;
        align-items:center;
    }
    .navbar a {
        color:#fff;
        text-decoration:none;
        padding:8px 15px;
        border-radius:8px;
        transition: background 0.3s, transform 0.2s;
    }
    .navbar a:hover { background: rgba(255,255,255,0.3); transform:scale(1.05); }
    .navbar .danger { background:#ff3b2f; }
    .navbar .danger:hover { background:#ff1a1a; }

    h2 { text-align:center; margin:25px 0; color:#333; animation: fadeInDown 0.8s ease forwards; opacity:0; }
    .msg { text-align:center; color:green; margin-bottom:15px; font-weight:500; animation: fadeIn 1s ease forwards; opacity:0; }

    /* Form Styling */
    .card.form {
        background:#fff;
        padding:20px 25px;
        border-radius:15px;
        box-shadow:0 8px 20px rgba(0,0,0,0.1);
        max-width:600px;
        margin:20px auto;
        display:flex;
        gap:10px;
        flex-wrap:wrap;
        justify-content:center;
        opacity:0;
        transform: translateY(20px);
        animation: fadeSlideIn 1s forwards;
    }
    .card.form input, .card.form button {
        padding:10px 12px;
        margin:5px 0;
        border-radius:50px;
        border:1px solid #ddd;
        outline:none;
        transition: all 0.3s ease;
    }
    .card.form input:focus { border-color:#ff6f61; box-shadow:0 0 8px rgba(255,111,97,0.3); }
    .card.form button {
        background:#ff6f61;
        color:#fff;
        border:none;
        cursor:pointer;
        font-weight:600;
        transition: all 0.3s ease, transform 0.2s ease;
    }
    .card.form button:hover { background:#ff3b2f; transform:scale(1.05); }

    /* Table Styling */
    table {
        width:90%;
        margin:30px auto;
        border-collapse:collapse;
        background:#fff;
        border-radius:10px;
        overflow:hidden;
        box-shadow:0 8px 20px rgba(0,0,0,0.1);
        opacity:0;
        transform: translateY(20px);
        animation: fadeSlideIn 1s 0.5s forwards;
    }
    th, td {
        padding:12px 15px;
        text-align:center;
        border-bottom:1px solid #eee;
        transition: background 0.3s, transform 0.2s;
    }
    th { background:#ff6f61; color:#fff; }
    tr:hover { background:#f9f9f9; transform: scale(1.01); }
    input[type=number] { width:60px; border-radius:30px; padding:5px; text-align:center; }

    .btn {
        padding:6px 12px;
        border:none;
        border-radius:50px;
        background:#ff6f61;
        color:#fff;
        cursor:pointer;
        transition: all 0.3s ease, transform 0.2s ease;
    }
    .btn:hover { background:#ff3b2f; transform:scale(1.05); }

    /* Animations */
    @keyframes fadeSlideIn {
        0% { opacity:0; transform: translateY(20px); }
        100% { opacity:1; transform: translateY(0); }
    }
    @keyframes fadeInDown {
        0% { opacity:0; transform: translateY(-20px);}
        100% { opacity:1; transform: translateY(0);}
    }
    @keyframes fadeIn { 0%{opacity:0;} 100%{opacity:1;} }

    @media(max-width:600px) {
        .card.form, table { width:95%; }
        th, td { font-size:0.9rem; padding:8px; }
        .card.form { flex-direction:column; }
    }
</style>
</head>
<body>

<div class="navbar">
  <a href="customerHome.jsp">Home</a>
  <a href="CustomerServlet?q=menu">View Menu</a>
  <a href="CustomerServlet?q=orders">My Orders</a>
  <a href="editProfile.jsp">Edit Profile</a>
  <a class="danger" href="LogoutServlet">Logout</a>
</div>

<h2>Welcome, <%=u.getName()%> (Customer)</h2>
<div class="msg"><%= request.getParameter("msg")==null?"":request.getParameter("msg") %></div>

<section class="card form inline">
  <form action="CustomerServlet" method="post">
    <input type="hidden" name="action" value="search">
    <input name="name" placeholder="Food name">
    <input name="category" placeholder="Category">
    <button class="btn">Search</button>
  </form>
</section>

<table>
  <tr><th>ID</th><th>Name</th><th>Category</th><th>Price</th><th>Status</th><th>Order</th></tr>
  <% for(FoodItem f:foods){ %>
    <tr>
      <td><%=f.getId()%></td>
      <td><%=f.getName()%></td>
      <td><%=f.getCategory()%></td>
      <td><%=f.getPrice()%></td>
      <td><%=f.isAvailable()?"Available":"Unavailable"%></td>
      <td>
        <% if(f.isAvailable()){ %>
        <form action="CustomerServlet" method="post" style="display:inline;">
          <input type="hidden" name="action" value="placeOrder">
          <input type="number" name="qty_<%=f.getId()%>" min="0" placeholder="Qty">
          <button class="btn">Add</button>
        </form>
        <% } else { %> — <% } %>
      </td>
    </tr>
  <% } %>
</table>

</body>
</html>
