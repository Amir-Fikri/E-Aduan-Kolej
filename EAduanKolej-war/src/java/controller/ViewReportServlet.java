package controller;

import java.io.IOException;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import model.Report;
import model.ReportDAO;
import model.User;

@WebServlet(name = "ViewReportServlet", urlPatterns = {"/ViewReportServlet"})
public class ViewReportServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        User user = (User) request.getSession().getAttribute("user");
        if (user == null || !"Student".equals(user.getRole())) {
            response.sendRedirect("login.jsp");
            return;
        }

        Report report;
        try {
            int id = Integer.parseInt(request.getParameter("id"));
            report = ReportDAO.getReportById(id);
        } catch (NumberFormatException e) {
            report = null;
        } catch (Exception e) {
            throw new ServletException(e);
        }

        if (report == null || report.getStudentId() != user.getUserId()) {
            response.sendRedirect("MyReportsServlet");
            return;
        }

        request.setAttribute("report", report);
        request.getRequestDispatcher("reportResult.jsp").forward(request, response);
    }
}
