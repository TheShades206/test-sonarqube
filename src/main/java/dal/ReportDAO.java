package dal;

import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;

public class ReportDAO extends DBContext {

    // Hàm thêm phản ánh mới vào CSDL
    public boolean insertReport(int reporterId, String violationType, String description, 
                                String plateNumber, String imageUrl, String videoUrl, String location) {
        String sql = "INSERT INTO Reports (ReporterID, ViolationType, Description, PlateNumber, ImageURL, VideoURL, Location, Status) "
                   + "VALUES (?, ?, ?, ?, ?, ?, ?, 'Pending')";
        try {
            PreparedStatement st = connection.prepareStatement(sql);
            st.setInt(1, reporterId);
            st.setString(2, violationType);
            st.setString(3, description);
            st.setString(4, plateNumber);
            st.setString(5, imageUrl);
            st.setString(6, videoUrl);
            st.setString(7, location);
            
            int rowsAffected = st.executeUpdate();
            return rowsAffected > 0;
        } catch (SQLException e) {
            System.out.println("Lỗi insertReport: " + e.getMessage());
            return false;
        }
    }
    
    // Lấy danh sách các phản ánh đang chờ duyệt (Pending)
    public java.util.List<model.Report> getPendingReports() {
        java.util.List<model.Report> list = new java.util.ArrayList<>();
        String sql = "SELECT * FROM Reports WHERE Status = 'Pending' ORDER BY ReportDate DESC";
        try {
            PreparedStatement st = connection.prepareStatement(sql);
            ResultSet rs = st.executeQuery();
            while (rs.next()) {
                model.Report r = new model.Report();
                r.setReportID(rs.getInt("ReportID"));
                r.setReporterID(rs.getInt("ReporterID"));
                r.setViolationType(rs.getString("ViolationType"));
                r.setDescription(rs.getString("Description"));
                r.setPlateNumber(rs.getString("PlateNumber"));
                r.setImageUrl(rs.getString("ImageURL"));
                r.setVideoUrl(rs.getString("VideoURL"));
                r.setLocation(rs.getString("Location"));
                r.setReportDate(rs.getTimestamp("ReportDate"));
                r.setStatus(rs.getString("Status"));
                r.setProcessedBy(rs.getInt("ProcessedBy"));
                list.add(r);
            }
        } catch (SQLException e) {
            System.out.println("Lỗi getPendingReports: " + e.getMessage());
        }
        return list;
    }

    // Cập nhật trạng thái phản ánh (Approved hoặc Rejected)
    public boolean updateReportStatus(int reportId, String status, int processedBy) {
        String sql = "UPDATE Reports SET Status = ?, ProcessedBy = ? WHERE ReportID = ?";
        try {
            PreparedStatement st = connection.prepareStatement(sql);
            st.setString(1, status);
            st.setInt(2, processedBy);
            st.setInt(3, reportId);
            int rowsAffected = st.executeUpdate();
            return rowsAffected > 0;
        } catch (SQLException e) {
            System.out.println("Lỗi updateReportStatus: " + e.getMessage());
            return false;
        }
    }
    
    // Lấy lịch sử phản ánh của một người dân cụ thể
    public java.util.List<model.Report> getReportsByUser(int reporterId) {
        java.util.List<model.Report> list = new java.util.ArrayList<>();
        String sql = "SELECT * FROM Reports WHERE ReporterID = ? ORDER BY ReportDate DESC";
        try {
            java.sql.PreparedStatement st = connection.prepareStatement(sql);
            st.setInt(1, reporterId);
            java.sql.ResultSet rs = st.executeQuery();
            while (rs.next()) {
                model.Report r = new model.Report();
                r.setReportID(rs.getInt("ReportID"));
                r.setViolationType(rs.getString("ViolationType"));
                r.setPlateNumber(rs.getString("PlateNumber"));
                r.setLocation(rs.getString("Location"));
                r.setReportDate(rs.getTimestamp("ReportDate"));
                r.setStatus(rs.getString("Status"));
                list.add(r);
            }
        } catch (java.sql.SQLException e) {
            System.out.println("Lỗi getReportsByUser: " + e.getMessage());
        }
        return list;
    }
    
    // Đếm tổng số đơn phản ánh đã nhận
    public int getTotalReports() {
        String sql = "SELECT COUNT(*) FROM Reports";
        try {
            java.sql.PreparedStatement st = connection.prepareStatement(sql);
            java.sql.ResultSet rs = st.executeQuery();
            if (rs.next()) return rs.getInt(1);
        } catch (java.sql.SQLException e) {}
        return 0;
    }

    // Đếm số đơn đã duyệt
    public int getApprovedReports() {
        String sql = "SELECT COUNT(*) FROM Reports WHERE Status = 'Approved'";
        try {
            java.sql.PreparedStatement st = connection.prepareStatement(sql);
            java.sql.ResultSet rs = st.executeQuery();
            if (rs.next()) return rs.getInt(1);
        } catch (java.sql.SQLException e) {}
        return 0;
    }
    
    // Lấy danh sách các đơn đã được xử lý (Duyệt hoặc Từ chối)
    public java.util.List<model.Report> getProcessedReports() {
        java.util.List<model.Report> list = new java.util.ArrayList<>();
        String sql = "SELECT * FROM Reports WHERE Status != 'Pending' ORDER BY ReportDate DESC";
        try {
            java.sql.PreparedStatement st = connection.prepareStatement(sql);
            java.sql.ResultSet rs = st.executeQuery();
            while (rs.next()) {
                model.Report r = new model.Report();
                r.setReportID(rs.getInt("ReportID"));
                r.setViolationType(rs.getString("ViolationType"));
                r.setPlateNumber(rs.getString("PlateNumber"));
                r.setLocation(rs.getString("Location"));
                r.setReportDate(rs.getTimestamp("ReportDate"));
                r.setStatus(rs.getString("Status"));
                r.setImageUrl(rs.getString("ImageUrl"));
                list.add(r);
            }
        } catch (java.sql.SQLException e) {
            System.out.println("Lỗi getProcessedReports: " + e.getMessage());
        }
        return list;
    }
}