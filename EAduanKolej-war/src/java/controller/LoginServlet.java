package controller;

import java.io.IOException;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;
import model.User;
import model.UserDAO;

@WebServlet(name = "LoginServlet", urlPatterns = {"/LoginServlet"})
public class LoginServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        response.sendRedirect("login.jsp");
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        request.setCharacterEncoding("UTF-8");

        String username = request.getParameter("username");
        String password = request.getParameter("password");

        if (username == null || username.trim().isEmpty() || password == null || password.isEmpty()) {
            request.setAttribute("error", "Please enter your ID and password.");
            request.getRequestDispatcher("login.jsp").forward(request, response);
            return;
        }

        User user;
        try {
            user = UserDAO.login(username.trim(), password);
        } catch (Exception e) {
            throw new ServletException(e);
        }

        if (user == null) {
            request.setAttribute("error", "Wrong ID or password.");
            request.getRequestDispatcher("login.jsp").forward(request, response);
            return;
        }

        HttpSession session = request.getSession();
        request.changeSessionId();
        session.setAttribute("user", user);

        if ("Admin".equals(user.getRole())) {
            response.sendRedirect("DashboardServlet");
        } else if ("Technician".equals(user.getRole())) {
            response.sendRedirect("TechnicianServlet");
        } else {
            response.sendRedirect("MyReportsServlet");
        }
    }
}
