package controller;

import dao.OrderDAO;
import dao.FoodDAO;
import model.Order;
import model.FoodItem;
import model.User;
import jakarta.servlet.*;
import jakarta.servlet.http.*;
import jakarta.servlet.annotation.WebServlet;
import java.io.IOException;
import java.util.Date;
import java.util.List;

@WebServlet("/OrderServlet")
public class OrderServlet extends HttpServlet {

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse res) throws IOException, ServletException {
        String action = req.getParameter("action");
        HttpSession session = req.getSession();
        User user = (User) session.getAttribute("user");

        if (user == null) {
            res.sendRedirect("login.jsp?msg=Please%20login%20first");
            return;
        }

        if ("placeOrder".equals(action)) {
            int foodId = Integer.parseInt(req.getParameter("foodId"));
            FoodItem food = FoodDAO.findById(foodId);

            if (food != null && food.isAvailable()) {
                Order order = new Order();
                order.setUserId(user.getId());
                order.setTotal(food.getPrice());
                order.setStatus("PENDING");
                order.setCreatedAt(new Date());

                boolean ok = OrderDAO.add(order);
                if (ok) {
                    res.sendRedirect("customerOrders.jsp?msg=Order%20placed%20successfully");
                } else {
                    res.sendRedirect("customerOrders.jsp?msg=Failed%20to%20place%20order");
                }
            } else {
                res.sendRedirect("customerHome.jsp?msg=Food%20item%20not%20available");
            }
        }
    }

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse res) throws IOException, ServletException {
        HttpSession session = req.getSession();
        User user = (User) session.getAttribute("user");

        if (user == null) {
            res.sendRedirect("login.jsp?msg=Please%20login%20first");
            return;
        }

        List<Order> orders = OrderDAO.findByUserId(user.getId());
        req.setAttribute("orders", orders);
        RequestDispatcher rd = req.getRequestDispatcher("customerOrders.jsp");
        rd.forward(req, res);
    }
}
