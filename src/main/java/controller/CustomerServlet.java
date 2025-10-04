package controller;

import dao.FoodDAO;
import dao.OrderDAO;
import model.FoodItem;
import model.Order;
import model.User;
import jakarta.servlet.*;
import jakarta.servlet.http.*;
import java.io.IOException;
import java.util.*;

public class CustomerServlet extends HttpServlet {

    private boolean ensureCustomer(HttpServletRequest req, HttpServletResponse res) throws IOException {
        HttpSession s = req.getSession(false);
        if(s==null || s.getAttribute("user")==null){ res.sendRedirect("login.jsp?msg=Login%20first"); return false; }
        User u = (User)s.getAttribute("user");
        if(!"CUSTOMER".equals(u.getRole())){ res.sendRedirect("adminHome.jsp"); return false; }
        return true;
    }

    protected void doGet(HttpServletRequest req, HttpServletResponse res) throws IOException, ServletException {
        if(!ensureCustomer(req,res)) return;
        String q = req.getParameter("q");
        if("menu".equals(q)){
            req.setAttribute("foods", FoodDAO.getAll());
            req.getRequestDispatcher("viewMenu.jsp").forward(req,res);
        } else if("orders".equals(q)){
            User u = (User)req.getSession(false).getAttribute("user");
            List<Order> orders = OrderDAO.getOrdersByUser(u.getId());
            req.setAttribute("orders", orders);
            req.getRequestDispatcher("myOrders.jsp").forward(req,res);
        } else {
            req.setAttribute("foods", FoodDAO.getAll());
            req.getRequestDispatcher("customerHome.jsp").forward(req,res);
        }
    }

    protected void doPost(HttpServletRequest req, HttpServletResponse res) throws IOException, ServletException {
        if(!ensureCustomer(req,res)) return;
        String action = req.getParameter("action");
        User u = (User)req.getSession(false).getAttribute("user");

        if("search".equals(action)){
            String name = req.getParameter("name");
            String cat = req.getParameter("category");
            req.setAttribute("foods", FoodDAO.search(name, cat));
            req.getRequestDispatcher("viewMenu.jsp").forward(req,res);
        } else if("placeOrder".equals(action)){
            // items come as foodId -> qty in parameters e.g. qty_3 = 2
            Map<Integer,Integer> items = new HashMap<>();
            Enumeration<String> params = req.getParameterNames();
            while(params.hasMoreElements()){
                String p = params.nextElement();
                if(p.startsWith("qty_")){
                    int foodId = Integer.parseInt(p.substring(4));
                    int qty = 0;
                    try{ qty = Integer.parseInt(req.getParameter(p)); }catch(Exception ex){}
                    if(qty > 0) items.put(foodId, qty);
                }
            }
            boolean ok = OrderDAO.placeOrder(u.getId(), items);
            res.sendRedirect("CustomerServlet?q=orders&msg=" + (ok? "Order%20placed":"Order%20failed"));
        } else if("cancel".equals(action)){
            int orderId = Integer.parseInt(req.getParameter("orderId"));
            boolean ok = OrderDAO.cancelOrder(u.getId(), orderId);
            res.sendRedirect("CustomerServlet?q=orders&msg=" + (ok? "Order%20cancelled":"Cancel%20failed"));
        } else if("updateProfile".equals(action)){
            u.setName(req.getParameter("name"));
            u.setEmail(req.getParameter("email"));
            u.setMobile(req.getParameter("mobile"));
            boolean ok = dao.UserDAO.updateProfile(u);
            if(ok) req.getSession().setAttribute("user", u);
            res.sendRedirect("editProfile.jsp?msg=" + (ok? "Profile%20updated":"Update%20failed"));
        }
    }
}