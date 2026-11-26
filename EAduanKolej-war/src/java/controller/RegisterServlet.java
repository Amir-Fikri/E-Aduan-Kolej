package controller;

import java.io.IOException;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import model.UserDAO;

@WebServlet(name = "RegisterServlet", urlPatterns = {"/RegisterServlet"})
public class RegisterServlet extends HttpServlet {

    private boolean isEmpty(String text) {
        return text == null || text.trim().isEmpty();
    }

    private void showError(HttpServletRequest request, HttpServletResponse response, String message)
            throws ServletException, IOException {
        request.setAttribute("error", message);
        request.getRequestDispatcher("register.jsp").forward(request, response);
    }

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        response.sendRedirect("register.jsp");
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        request.setCharacterEncoding("UTF-8");

        String fullName = request.getParameter("fullName");
        String studentId = request.getParameter("studentId");
        String phone = request.getParameter("phone");
        String email = request.getParameter("email");
        String kolej = request.getParameter("kolej");
        String room = request.getParameter("room");
        String password = request.getParameter("password");
        String confirmPassword = request.getParameter("confirmPassword");

        if (isEmpty(fullName) || isEmpty(studentId) || isEmpty(phone) || isEmpty(email)
                || isEmpty(kolej) || isEmpty(room) || isEmpty(password) || isEmpty(confirmPassword)) {
            showError(request, response, "Please fill in all fields.");
            return;
        }

        if (fullName.length() > 100 || email.length() > 100 || kolej.length() > 50 || room.length() > 20) {
            showError(request, response, "Some fields are too long.");
            return;
        }

        if (!studentId.matches("\\d{10}")) {
            showError(request, response, "Student ID must be 10 digits.");
            return;
        }

        if (!phone.matches("01\\d{8,9}")) {
            showError(request, response, "Phone number must start with 01, e.g. 0123456789.");
            return;
        }

        if (!email.contains("@")) {
            showError(request, response, "Please enter a valid email.");
            return;
        }

        if (password.length() < 6) {
            showError(request, response, "Password must be at least 6 characters.");
            return;
        }

        if (!password.equals(confirmPassword)) {
            showError(request, response, "Passwords do not match.");
            return;
        }

        try {
            if (UserDAO.usernameExists(studentId)) {
                showError(request, response, "This Student ID is already registered.");
                return;
            }
            UserDAO.registerStudent(studentId, password, fullName.trim(), email.trim(),
                    phone, kolej.trim(), room.trim());
        } catch (Exception e) {
            throw new ServletException(e);
        }

        response.sendRedirect("login.jsp?registered=1");
    }
}
