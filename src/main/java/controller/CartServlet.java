package controller;

import dao.CartDAO;
import dao.OrderDAO;
import model.CartItem;
import model.User;
import jakarta.servlet.*;
import jakarta.servlet.http.*;
import java.io.IOException;
import java.util.HashMap;
import java.util.List;
import java.util.Map;

import jakarta.servlet.annotation.WebServlet;
@WebServlet("/CartServlet")
public class CartServlet extends HttpServlet {

    protected void doGet(HttpServletRequest req, HttpServletResponse res) throws IOException, ServletException {
        String action = req.getParameter("action");
        if (action == null) action = "view";

        HttpSession s = req.getSession(false);
        if (s == null || s.getAttribute("user") == null) {
            res.sendRedirect("login.jsp?msg=Please%20login%20first");
            return;
        }
        User u = (User) s.getAttribute("user");
        int userId = u.getId();

        if ("view".equals(action)) {
            List<CartItem> cart = CartDAO.getCartByUser(userId);
            req.setAttribute("cart", cart);
            req.getRequestDispatcher("cart.jsp").forward(req, res);
            return;
        }

        // other operations handled in POST for safety
        res.sendRedirect("CartServlet?action=view");
    }

    protected void doPost(HttpServletRequest req, HttpServletResponse res) throws IOException, ServletException {
        String action = req.getParameter("action");
        if (action == null) action = "view";

        HttpSession s = req.getSession(false);
        if (s == null || s.getAttribute("user") == null) {
            res.sendRedirect("login.jsp?msg=Please%20login%20first");
            return;
        }
        User u = (User) s.getAttribute("user");
        int userId = u.getId();

        try {
            if ("add".equals(action)) {
                int foodId = Integer.parseInt(req.getParameter("foodId"));
                int qty = 1;
                try { qty = Integer.parseInt(req.getParameter("qty")); } catch(Exception ignore){}
                CartDAO.addItem(userId, foodId, qty);
                res.sendRedirect("viewMenu.jsp?msg=Added%20to%20cart");
                return;
            } else if ("update".equals(action)) {
                int foodId = Integer.parseInt(req.getParameter("foodId"));
                int qty = Integer.parseInt(req.getParameter("qty"));
                CartDAO.updateQty(userId, foodId, qty);
                res.sendRedirect("CartServlet?action=view&msg=Updated");
                return;
            } else if ("remove".equals(action)) {
                int foodId = Integer.parseInt(req.getParameter("foodId"));
                CartDAO.removeItem(userId, foodId);
                res.sendRedirect("CartServlet?action=view&msg=Removed");
                return;
            } else if ("clear".equals(action)) {
                CartDAO.clearCart(userId);
                res.sendRedirect("CartServlet?action=view&msg=Cleared");
                return;
            } else if ("checkout".equals(action)) {
                // convert cart to Map<foodId, qty> for OrderDAO
                List<CartItem> cart = CartDAO.getCartByUser(userId);
                if (cart.isEmpty()) {
                    res.sendRedirect("CartServlet?action=view&msg=Cart%20is%20empty");
                    return;
                }
                Map<Integer,Integer> items = new HashMap<>();
                for (CartItem ci : cart) items.put(ci.getFoodId(), ci.getQty());

                boolean ok = OrderDAO.placeOrder(userId, items);
                if (ok) {
                    CartDAO.clearCart(userId);
                    res.sendRedirect("CustomerServlet?q=orders&msg=Order%20placed");
                } else {
                    res.sendRedirect("CartServlet?action=view&msg=Order%20failed");
                }
                return;
            }
        } catch (Exception e) {
            e.printStackTrace();
        }

        res.sendRedirect("CartServlet?action=view");
    }
}
