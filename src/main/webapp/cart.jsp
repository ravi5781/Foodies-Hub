<%@ page import="java.util.*, model.CartItem" %>
<%
    List<CartItem> cart = (List<CartItem>) request.getAttribute("cart");
    if(cart == null) cart = new ArrayList<>();
%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Your Cart</title>
<style>
body { font-family:'Poppins', sans-serif; background: #fff7f3; margin:0; padding:20px; }
.container { max-width:900px; margin:20px auto; background:#fff; padding:20px; border-radius:12px; box-shadow:0 8px 24px rgba(0,0,0,0.08); }
table { width:100%; border-collapse:collapse; }
th, td { padding:12px; text-align:left; border-bottom:1px solid #eee; }
th { background:#ff6f61; color:#fff; }
.qty-input { width:60px; padding:6px; border-radius:6px; border:1px solid #ddd; text-align:center; }
.btn { padding:8px 12px; border:none; border-radius:8px; background:#ff6f61; color:#fff; cursor:pointer; }
.btn.secondary { background:#ccc; color:#333; }
.total { text-align:right; font-weight:700; font-size:1.2em; margin-top:10px; }
.actions { display:flex; gap:8px; justify-content:flex-end; margin-top:12px; }
</style>
</head>
<body>

<div class="container">
  <h2>Your Cart</h2>

  <% if(cart.isEmpty()){ %>
    <p>Your cart is empty. <a href="viewMenu.jsp">Browse menu</a></p>
  <% } else { %>

    <form method="post" action="CartServlet">
      <input type="hidden" name="action" value="batchUpdate" />
      <table>
        <tr><th>Item</th><th>Price</th><th>Qty</th><th>Subtotal</th><th>Action</th></tr>
        <%
           double total = 0;
           for(CartItem ci : cart){
               double price = ci.getFood().getPrice();
               int qty = ci.getQty();
               double sub = price * qty;
               total += sub;
        %>
          <tr>
            <td><%= ci.getFood().getName() %></td>
            <td>₹<%= String.format("%.2f", price) %></td>
            <td>
              <form method="post" action="CartServlet" style="display:inline;">
                <input type="hidden" name="action" value="update">
                <input type="hidden" name="foodId" value="<%= ci.getFoodId() %>">
                <input class="qty-input" type="number" name="qty" value="<%= qty %>" min="1">
                <button class="btn" type="submit">Update</button>
              </form>
            </td>
            <td>₹<%= String.format("%.2f", sub) %></td>
            <td>
              <form method="post" action="CartServlet" style="display:inline;">
                <input type="hidden" name="action" value="remove">
                <input type="hidden" name="foodId" value="<%= ci.getFoodId() %>">
                <button class="btn secondary" type="submit">Remove</button>
              </form>
            </td>
          </tr>
        <% } %>
      </table>
    </form>

    <div class="total">Total: ₹<%= String.format("%.2f", total) %></div>

    <div class="actions">
      <form method="post" action="CartServlet" style="display:inline;">
        <input type="hidden" name="action" value="clear">
        <button class="btn secondary" type="submit">Clear Cart</button>
      </form>

      <form method="post" action="CartServlet" style="display:inline;">
        <input type="hidden" name="action" value="checkout">
        <button class="btn" type="submit">Proceed to Checkout</button>
      </form>
    </div>

  <% } %>
</div>

</body>
</html>
