<%@ page import="java.util.*,model.User,model.FoodItem,dao.FoodDAO,dao.UserDAO" %>
<%
    response.setHeader("Cache-Control","no-cache, no-store, must-revalidate");
    response.setHeader("Pragma","no-cache");
    response.setDateHeader("Expires", 0);
    User u=(User)session.getAttribute("user");
    if(u==null || !"ADMIN".equals(u.getRole())){ response.sendRedirect("login.jsp"); return; }
    List<FoodItem> foods = (List<FoodItem>)request.getAttribute("foods");
    if(foods==null) foods = FoodDAO.getAll();
%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Admin Dashboard</title>
<style>
    body { font-family:'Poppins', sans-serif; background:#f4f4f4; margin:0; padding:0; }

    /* Navbar */
    .navbar {
        background:#ff6f61;
        padding:15px 30px;
        display:flex;
        gap:15px;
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
        opacity:0;
        transform: translateY(20px);
        animation: fadeSlideIn 1s forwards;
    }
    .card.form input, .card.form button {
        padding:10px 12px;
        margin:8px 0;
        border-radius:50px;
        border:1px solid #ddd;
        outline:none;
        width: calc(100% - 24px);
        transition: all 0.3s ease;
    }
    .card.form input:focus { border-color:#ff6f61; box-shadow:0 0 8px rgba(255,111,97,0.3); }
    .card.form button {
        background:#ff6f61;
        color:#fff;
        border:none;
        cursor:pointer;
        font-weight:600;
        width:100%;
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
    .btn.danger { background:#ff3b2f; }
    .btn.danger:hover { background:#ff1a1a; }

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
    }
</style>
</head>
<body>

<div class="navbar">
    <a href="adminHome.jsp">Home</a>
    <a href="#add">Add Food</a>
    <a class="danger" href="LogoutServlet">Logout</a>
</div>

<h2>Welcome, <%=u.getName()%> (Admin)</h2>
<div class="msg"><%= request.getParameter("msg")==null?"":request.getParameter("msg") %></div>

<section id="add" class="card form inline">
  <form action="AdminServlet" method="post">
    <input type="hidden" name="action" value="addFood">
    <input name="name" placeholder="Food name" required>
    <input name="category" placeholder="Category" required>
    <input name="price" placeholder="Price" required>
    <label><input type="checkbox" name="available" checked> Available</label>
    <button class="btn">Add Food</button>
  </form>
</section>

<table>
  <tr><th>ID</th><th>Name</th><th>Category</th><th>Price</th><th>Available</th><th>Actions</th></tr>
  <% for(FoodItem f:foods){ %>
    <tr>
      <td><%=f.getId()%></td>
      <td><%=f.getName()%></td>
      <td><%=f.getCategory()%></td>
      <td><%=f.getPrice()%></td>
      <td><%=f.isAvailable()%></td>
      <td>
        <form action="AdminServlet" method="post" onsubmit="return confirm('Delete food?')" style="display:inline;">
          <input type="hidden" name="action" value="deleteFood">
          <input type="hidden" name="id" value="<%=f.getId()%>">
          <button class="btn danger">Delete</button>
        </form>
      </td>
    </tr>
  <% } %>
</table>

</body>
</html>
