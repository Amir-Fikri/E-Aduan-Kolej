package model;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.util.ArrayList;
import java.util.List;

public class ReportDAO {

    private static final String SELECT_REPORT = "SELECT r.*, s.full_name AS student_name, t.full_name AS technician_name "
            + "FROM reports r JOIN users s ON r.student_id = s.user_id "
            + "LEFT JOIN users t ON r.technician_id = t.user_id ";

    private static Report readReport(ResultSet rs) throws Exception {
        Report report = new Report();
        report.setReportId(rs.getInt("report_id"));
        report.setStudentId(rs.getInt("student_id"));
        report.setStudentName(rs.getString("student_name"));
        report.setTitle(rs.getString("title"));
        report.setBlock(rs.getString("block"));
        report.setRoom(rs.getString("room"));
        report.setCategory(rs.getString("category"));
        report.setDescription(rs.getString("description"));
        report.setPriority(rs.getString("priority"));
        report.setDepartment(rs.getString("department"));
        report.setStatus(rs.getString("status"));
        report.setTechnicianId(rs.getInt("technician_id"));
        report.setTechnicianName(rs.getString("technician_name"));
        report.setCreatedAt(rs.getTimestamp("created_at"));
        return report;
    }

    private static List<Report> readList(PreparedStatement ps) throws Exception {
        List<Report> list = new ArrayList<>();
        ResultSet rs = ps.executeQuery();
        while (rs.next()) {
            list.add(readReport(rs));
        }
        return list;
    }

    public static void addReport(Report report) throws Exception {
        String sql = "INSERT INTO reports (student_id, title, block, room, category, description, priority, department, status) "
                + "VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?)";

        try (Connection con = DBConnection.getConnection()) {
            PreparedStatement ps = con.prepareStatement(sql);
            ps.setInt(1, report.getStudentId());
            ps.setString(2, report.getTitle());
            ps.setString(3, report.getBlock());
            ps.setString(4, report.getRoom());
            ps.setString(5, report.getCategory());
            ps.setString(6, report.getDescription());
            ps.setString(7, report.getPriority());
            ps.setString(8, report.getDepartment());
            ps.setString(9, report.getStatus());
            ps.executeUpdate();
        }
    }

    public static List<Report> getReportsByStudent(int studentId) throws Exception {
        try (Connection con = DBConnection.getConnection()) {
            PreparedStatement ps = con.prepareStatement(SELECT_REPORT + "WHERE r.student_id = ? ORDER BY r.created_at DESC");
            ps.setInt(1, studentId);
            return readList(ps);
        }
    }

    public static List<Report> getReportsByTechnician(int technicianId) throws Exception {
        try (Connection con = DBConnection.getConnection()) {
            PreparedStatement ps = con.prepareStatement(SELECT_REPORT + "WHERE r.technician_id = ? ORDER BY r.created_at DESC");
            ps.setInt(1, technicianId);
            return readList(ps);
        }
    }

    public static List<Report> getAllReports() throws Exception {
        try (Connection con = DBConnection.getConnection()) {
            PreparedStatement ps = con.prepareStatement(SELECT_REPORT + "ORDER BY r.created_at");
            return readList(ps);
        }
    }

    public static Report getReportById(int reportId) throws Exception {
        try (Connection con = DBConnection.getConnection()) {
            PreparedStatement ps = con.prepareStatement(SELECT_REPORT + "WHERE r.report_id = ?");
            ps.setInt(1, reportId);
            List<Report> list = readList(ps);
            if (list.isEmpty()) {
                return null;
            }
            return list.get(0);
        }
    }

    public static void updateStatus(int reportId, int technicianId, String status) throws Exception {
        try (Connection con = DBConnection.getConnection()) {
            PreparedStatement ps = con.prepareStatement("UPDATE reports SET status = ? WHERE report_id = ? AND technician_id = ?");
            ps.setString(1, status);
            ps.setInt(2, reportId);
            ps.setInt(3, technicianId);
            ps.executeUpdate();
        }
    }

    public static void assignTechnician(int reportId, int technicianId) throws Exception {
        try (Connection con = DBConnection.getConnection()) {
            PreparedStatement ps = con.prepareStatement("UPDATE reports SET technician_id = ? WHERE report_id = ?");
            if (technicianId == 0) {
                ps.setNull(1, java.sql.Types.INTEGER);
            } else {
                ps.setInt(1, technicianId);
            }
            ps.setInt(2, reportId);
            ps.executeUpdate();
        }
    }

    public static void deleteReport(int reportId) throws Exception {
        try (Connection con = DBConnection.getConnection()) {
            PreparedStatement ps = con.prepareStatement("DELETE FROM reports WHERE report_id = ?");
            ps.setInt(1, reportId);
            ps.executeUpdate();
        }
    }

    public static int countAll() throws Exception {
        try (Connection con = DBConnection.getConnection()) {
            PreparedStatement ps = con.prepareStatement("SELECT COUNT(*) FROM reports");
            ResultSet rs = ps.executeQuery();
            rs.next();
            return rs.getInt(1);
        }
    }

    public static int countWhere(String column, String value) throws Exception {
        try (Connection con = DBConnection.getConnection()) {
            PreparedStatement ps = con.prepareStatement("SELECT COUNT(*) FROM reports WHERE " + column + " = ?");
            ps.setString(1, value);
            ResultSet rs = ps.executeQuery();
            rs.next();
            return rs.getInt(1);
        }
    }
}
