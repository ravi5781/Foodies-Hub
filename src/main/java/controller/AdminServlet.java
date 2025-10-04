package controller;

import dao.FoodDAO;
import dao.UserDAO;
import model.FoodItem;
import model.User;
import jakarta.servlet.*;
import jakarta.servlet.http.*;
import java.io.IOException;
import java.util.List;

public class AdminServlet extends HttpServlet {

    private boolean ensureAdmin(HttpServletRequest req, HttpServletResponse res) throws IOException {
        HttpSession s = req.getSession(false);
        if(s==null || s.getAttribute("user")==null){ res.sendRedirect("login.jsp?msg=Login%20first"); return false; }
        User u = (User)s.getAttribute("user");
        if(!"ADMIN".equals(u.getRole())){ res.sendRedirect("customerHome.jsp"); return false; }
        return true;
    }

    protected void doGet(HttpServletRequest req, HttpServletResponse res) throws IOException, ServletException {
        if(!ensureAdmin(req,res)) return;
        String q = req.getParameter("q");
        if("customers".equals(q)){
            req.setAttribute("customers", UserDAO.allCustomers());
            req.getRequestDispatcher("adminHome.jsp").forward(req,res);
        } else {
            req.setAttribute("foods", FoodDAO.getAll());
            req.getRequestDispatcher("adminHome.jsp").forward(req,res);
        }
    }

    protected void doPost(HttpServletRequest req, HttpServletResponse res) throws IOException, ServletException {
        if(!ensureAdmin(req,res)) return;
        String action = req.getParameter("action");
        if("addFood".equals(action)){
            FoodItem f = new FoodItem();
            f.setName(req.getParameter("name"));
            f.setCategory(req.getParameter("category"));
            f.setPrice(Double.parseDouble(req.getParameter("price")));
            f.setAvailable("on".equals(req.getParameter("available")));
            boolean ok = FoodDAO.add(f);
            res.sendRedirect("adminHome.jsp?msg=" + (ok? "Food%20added":"Add%20failed"));
        } else if("deleteFood".equals(action)){
            int id = Integer.parseInt(req.getParameter("id"));
            boolean ok = FoodDAO.delete(id);
            res.sendRedirect("adminHome.jsp?msg=" + (ok? "Deleted":"Delete%20failed"));
        } else if("updateFood".equals(action)){
            FoodItem f = new FoodItem();
            f.setId(Integer.parseInt(req.getParameter("id")));
            f.setName(req.getParameter("name"));
            f.setCategory(req.getParameter("category"));
            f.setPrice(Double.parseDouble(req.getParameter("price")));
            f.setAvailable("on".equals(req.getParameter("available")));
            boolean ok = FoodDAO.update(f);
            res.sendRedirect("adminHome.jsp?msg=" + (ok? "Updated":"Update%20failed"));
        }
    }
}