package controller;

import dao.FavDAO;
import model.User;
import jakarta.servlet.*;
import jakarta.servlet.http.*;
import java.io.IOException;

public class FavServlet extends HttpServlet {
    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse res) throws IOException, ServletException {
        HttpSession s = req.getSession(false);
        if(s == null || s.getAttribute("user") == null){
            res.sendRedirect("login.jsp?msg=Please%20login%20first");
            return;
        }

        User u = (User) s.getAttribute("user");
        int foodId = Integer.parseInt(req.getParameter("foodId"));
        String action = req.getParameter("action");

        boolean ok = false;
        if("remove".equals(action)){
            ok = FavDAO.removeFavourite(u.getId(), foodId);
        } else {
            ok = FavDAO.addFavourite(u.getId(), foodId);
        }

        if(ok){
            res.sendRedirect("viewMenu.jsp?msg=Updated%20favourites");
        } else {
            res.sendRedirect("viewMenu.jsp?msg=Operation%20failed");
        }
    }
}
