package controller;

import dao.UserDAO;
import model.User;
import jakarta.servlet.*;
import jakarta.servlet.http.*;
import java.io.IOException;

public class AuthServlet extends HttpServlet {
    protected void doPost(HttpServletRequest req, HttpServletResponse res) throws IOException, ServletException {
        String action = req.getParameter("action");
        if("login".equals(action)){
            String email = req.getParameter("email");
            String pass = req.getParameter("password");
            User u = UserDAO.findByEmailAndPassword(email, pass);
            if(u != null){
                HttpSession s = req.getSession();
                s.setAttribute("user", u);
                if("ADMIN".equals(u.getRole())) res.sendRedirect("adminHome.jsp");
                else res.sendRedirect("customerHome.jsp");
            } else {
                res.sendRedirect("login.jsp?msg=Invalid%20credentials");
            }
        } else if("register".equals(action)){
            User u = new User();
            u.setName(req.getParameter("name"));
            u.setEmail(req.getParameter("email"));
            u.setMobile(req.getParameter("mobile"));
            u.setPassword(req.getParameter("password"));
            boolean ok = UserDAO.register(u);
            if(ok) res.sendRedirect("login.jsp?msg=Registered%20Successfully!");
            else res.sendRedirect("register.jsp?msg=Registration%20failed");
        }
    }
}