package controller;

import java.io.IOException;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import model.ReportDAO;
import model.User;
import model.UserDAO;

@WebServlet(name = "DashboardServlet", urlPatterns = {"/DashboardServlet"})
public class DashboardServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        User user = (User) request.getSession().getAttribute("user");
        if (user == null || !"Admin".equals(user.getRole())) {
            response.sendRedirect("login.jsp");
            return;
        }

        try {
            request.setAttribute("totalReports", ReportDAO.countAll());
            request.setAttribute("pending", ReportDAO.countWhere("status", "Pending"));
            request.setAttribute("inProgress", ReportDAO.countWhere("status", "In Progress"));
            request.setAttribute("resolved", ReportDAO.countWhere("status", "Resolved"));

            int students = UserDAO.countByRole(1);
            int technicians = UserDAO.countByRole(2);
            int admins = UserDAO.countByRole(3);
            request.setAttribute("students", students);
            request.setAttribute("technicians", technicians);
            request.setAttribute("admins", admins);
            request.setAttribute("totalUsers", students + technicians + admins);

            request.setAttribute("blockA", ReportDAO.countWhere("block", "A"));
            request.setAttribute("blockB", ReportDAO.countWhere("block", "B"));
            request.setAttribute("blockC", ReportDAO.countWhere("block", "C"));

            request.setAttribute("electrical", ReportDAO.countWhere("category", "Electrical"));
            request.setAttribute("plumbing", ReportDAO.countWhere("category", "Plumbing"));
            request.setAttribute("furniture", ReportDAO.countWhere("category", "Furniture"));

            request.setAttribute("techList", UserDAO.getTechnicians());
        } catch (Exception e) {
            throw new ServletException(e);
        }

        request.getRequestDispatcher("dashboard.jsp").forward(request, response);
    }
}
