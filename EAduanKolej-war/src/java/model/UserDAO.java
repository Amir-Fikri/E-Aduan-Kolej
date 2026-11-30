package model;

import java.security.MessageDigest;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.util.ArrayList;
import java.util.List;

public class UserDAO {

    public static String hashPassword(String password) throws Exception {
        MessageDigest md = MessageDigest.getInstance("SHA-256");
        byte[] bytes = md.digest(password.getBytes("UTF-8"));
        StringBuilder sb = new StringBuilder();
        for (byte b : bytes) {
            sb.append(String.format("%02x", b));
        }
        return sb.toString();
    }

    public static User login(String username, String password) throws Exception {
        String sql = "SELECT u.user_id, u.username, u.full_name, u.kolej, u.department, r.role_name "
                + "FROM users u JOIN roles r ON u.role_id = r.role_id "
                + "WHERE u.username = ? AND u.password = ?";

        try (Connection con = DBConnection.getConnection()) {
            PreparedStatement ps = con.prepareStatement(sql);
            ps.setString(1, username);
            ps.setString(2, hashPassword(password));
            ResultSet rs = ps.executeQuery();

            if (rs.next()) {
                User user = new User();
                user.setUserId(rs.getInt("user_id"));
                user.setUsername(rs.getString("username"));
                user.setFullName(rs.getString("full_name"));
                user.setKolej(rs.getString("kolej"));
                user.setDepartment(rs.getString("department"));
                user.setRole(rs.getString("role_name"));
                return user;
            }
        }
        return null;
    }

    public static boolean usernameExists(String username) throws Exception {
        try (Connection con = DBConnection.getConnection()) {
            PreparedStatement ps = con.prepareStatement("SELECT user_id FROM users WHERE username = ?");
            ps.setString(1, username);
            ResultSet rs = ps.executeQuery();
            return rs.next();
        }
    }

    public static void registerStudent(String studentId, String password, String fullName,
            String email, String phone, String kolej, String room) throws Exception {
        String sql = "INSERT INTO users (username, password, full_name, email, phone, kolej, room, role_id) "
                + "VALUES (?, ?, ?, ?, ?, ?, ?, 1)";

        try (Connection con = DBConnection.getConnection()) {
            PreparedStatement ps = con.prepareStatement(sql);
            ps.setString(1, studentId);
            ps.setString(2, hashPassword(password));
            ps.setString(3, fullName);
            ps.setString(4, email);
            ps.setString(5, phone);
            ps.setString(6, kolej);
            ps.setString(7, room);
            ps.executeUpdate();
        }
    }

    public static List<User> getTechnicians() throws Exception {
        List<User> list = new ArrayList<>();
        String sql = "SELECT u.user_id, u.full_name, u.department, "
                + "(SELECT COUNT(*) FROM reports r WHERE r.technician_id = u.user_id AND r.status = 'Resolved') AS resolved "
                + "FROM users u WHERE u.role_id = 2 ORDER BY u.full_name";

        try (Connection con = DBConnection.getConnection()) {
            PreparedStatement ps = con.prepareStatement(sql);
            ResultSet rs = ps.executeQuery();

            while (rs.next()) {
                User user = new User();
                user.setUserId(rs.getInt("user_id"));
                user.setFullName(rs.getString("full_name"));
                user.setDepartment(rs.getString("department"));
                user.setResolvedCount(rs.getInt("resolved"));
                list.add(user);
            }
        }
        return list;
    }

    public static int countByRole(int roleId) throws Exception {
        try (Connection con = DBConnection.getConnection()) {
            PreparedStatement ps = con.prepareStatement("SELECT COUNT(*) FROM users WHERE role_id = ?");
            ps.setInt(1, roleId);
            ResultSet rs = ps.executeQuery();
            rs.next();
            return rs.getInt(1);
        }
    }
}
