package controller;

import java.io.IOException;
import java.util.List;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import model.Report;
import model.ReportDAO;
import model.User;
import model.UserDAO;

@WebServlet(name = "AdminTicketServlet", urlPatterns = {"/AdminTicketServlet"})
public class AdminTicketServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        User user = (User) request.getSession().getAttribute("user");
        if (user == null || !"Admin".equals(user.getRole())) {
            response.sendRedirect("login.jsp");
            return;
        }

        List<Report> reports;
        List<User> technicians;
        try {
            reports = ReportDAO.getAllReports();
            technicians = UserDAO.getTechnicians();
        } catch (Exception e) {
            throw new ServletException(e);
        }

        long oneDay = 24L * 60 * 60 * 1000;
        for (int i = 0; i < reports.size(); i++) {
            Report current = reports.get(i);
            for (int j = 0; j < i; j++) {
                Report earlier = reports.get(j);
                long gap = current.getCreatedAt().getTime() - earlier.getCreatedAt().getTime();
                if (current.getBlock().equals(earlier.getBlock())
                        && current.getRoom().equalsIgnoreCase(earlier.getRoom())
                        && current.getCategory().equals(earlier.getCategory())
                        && gap < oneDay) {
                    current.setDuplicate(true);
                }
            }
        }

        request.setAttribute("reports", reports);
        request.setAttribute("technicians", technicians);
        request.getRequestDispatcher("admin-tickets.jsp").forward(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        User user = (User) request.getSession().getAttribute("user");
        if (user == null || !"Admin".equals(user.getRole())) {
            response.sendRedirect("login.jsp");
            return;
        }

        String action = request.getParameter("action");
        String techId = request.getParameter("techId");

        try {
            int ticketId = Integer.parseInt(request.getParameter("ticketId"));

            if ("DELETE".equals(action)) {
                ReportDAO.deleteReport(ticketId);
            } else if (techId == null || techId.isEmpty()) {
                ReportDAO.assignTechnician(ticketId, 0);
            } else {
                ReportDAO.assignTechnician(ticketId, Integer.parseInt(techId));
            }
        } catch (Exception e) {
            throw new ServletException(e);
        }

        response.sendRedirect("AdminTicketServlet");
    }
}
