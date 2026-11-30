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

@WebServlet(name = "TechnicianServlet", urlPatterns = {"/TechnicianServlet"})
public class TechnicianServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        User user = (User) request.getSession().getAttribute("user");
        if (user == null || !"Technician".equals(user.getRole())) {
            response.sendRedirect("login.jsp");
            return;
        }

        List<Report> reports;
        try {
            reports = ReportDAO.getReportsByTechnician(user.getUserId());
        } catch (Exception e) {
            throw new ServletException(e);
        }

        int pending = 0;
        int inProgress = 0;
        int resolved = 0;
        for (Report r : reports) {
            if ("Pending".equals(r.getStatus())) {
                pending++;
            } else if ("In Progress".equals(r.getStatus())) {
                inProgress++;
            } else if ("Resolved".equals(r.getStatus())) {
                resolved++;
            }
        }

        request.setAttribute("reports", reports);
        request.setAttribute("total", reports.size());
        request.setAttribute("pending", pending);
        request.setAttribute("inProgress", inProgress);
        request.setAttribute("resolved", resolved);
        request.getRequestDispatcher("tech-tickets.jsp").forward(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        User user = (User) request.getSession().getAttribute("user");
        if (user == null || !"Technician".equals(user.getRole())) {
            response.sendRedirect("login.jsp");
            return;
        }

        String status = request.getParameter("status");

        if ("Pending".equals(status) || "In Progress".equals(status) || "Resolved".equals(status)) {
            try {
                int reportId = Integer.parseInt(request.getParameter("reportId"));
                ReportDAO.updateStatus(reportId, user.getUserId(), status);
            } catch (Exception e) {
                throw new ServletException(e);
            }
        }

        response.sendRedirect("TechnicianServlet");
    }
}
