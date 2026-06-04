package dal;

import java.sql.PreparedStatement;
import java.sql.SQLException;

public class ViolationDAO extends DBContext {

    // Hàm tạo biên bản vi phạm mới
    public boolean createViolation(int reportId, String plateNumber, double fineAmount) {
        //  subquery nhỏ để tự động lấy OwnerID từ bảng Vehicles
        String sql = "INSERT INTO Violations (ReportID, PlateNumber, ViolatorID, FineAmount) "
                + "VALUES (?, ?, (SELECT OwnerID FROM Vehicles WHERE PlateNumber = ?), ?)";
        try {
            PreparedStatement st = connection.prepareStatement(sql);
            st.setInt(1, reportId);
            st.setString(2, plateNumber);
            st.setString(3, plateNumber);
            st.setDouble(4, fineAmount);

            int rowsAffected = st.executeUpdate();
            return rowsAffected > 0;
        } catch (SQLException e) {
            System.out.println("Lỗi createViolation: " + e.getMessage());
            return false;
        }
    }

    // Lấy danh sách vi phạm dựa trên biển số xe
    // Lấy danh sách vi phạm (Đã nâng cấp JOIN với bảng Reports để lôi Địa điểm & Lỗi ra)
    public java.util.List<model.Violation> getViolationsByPlate(String plateNumber) {
        java.util.List<model.Violation> list = new java.util.ArrayList<>();

        // Bắt buộc phải JOIN 2 bảng mới lấy đủ dữ liệu
        String sql = "SELECT v.ViolationID, v.ReportID, v.PlateNumber, v.ViolatorID, "
                + "v.FineAmount, v.FineDate, v.PaidStatus, "
                + "r.ImageUrl, r.Location, r.ViolationType "
                + "FROM Violations v JOIN Reports r ON v.ReportID = r.ReportID "
                + "WHERE v.PlateNumber = ? ORDER BY v.FineDate DESC";
        try {
            java.sql.PreparedStatement st = connection.prepareStatement(sql);
            st.setString(1, plateNumber);
            java.sql.ResultSet rs = st.executeQuery();
            while (rs.next()) {
                model.Violation v = new model.Violation();
                v.setViolationID(rs.getInt("ViolationID"));
                v.setReportID(rs.getInt("ReportID"));
                v.setPlateNumber(rs.getString("PlateNumber"));
                v.setViolatorID(rs.getInt("ViolatorID"));
                v.setFineAmount(rs.getDouble("FineAmount"));
                v.setFineDate(rs.getTimestamp("FineDate"));
                v.setPaidStatus(rs.getBoolean("PaidStatus"));

                // Phải có 3 dòng này thì JSP mới có dữ liệu để hiển thị
                v.setImageUrl(rs.getString("ImageUrl"));
                v.setLocation(rs.getString("Location"));
                v.setViolationType(rs.getString("ViolationType"));

                list.add(v);
            }
        } catch (java.sql.SQLException e) {
            System.out.println("Lỗi getViolationsByPlate: " + e.getMessage());
        }
        return list;
    }

    // Cập nhật trạng thái đã nộp phạt
    public boolean payFine(int violationId) {
        String sql = "UPDATE Violations SET PaidStatus = 1 WHERE ViolationID = ?";
        try {
            java.sql.PreparedStatement st = connection.prepareStatement(sql);
            st.setInt(1, violationId);
            return st.executeUpdate() > 0;
        } catch (java.sql.SQLException e) {
            System.out.println("Lỗi payFine: " + e.getMessage());
            return false;
        }
    }

    // Tính tổng số tiền phạt đã thu được
    public double getTotalCollectedFines() {
        String sql = "SELECT SUM(FineAmount) FROM Violations WHERE PaidStatus = 1";
        try {
            java.sql.PreparedStatement st = connection.prepareStatement(sql);
            java.sql.ResultSet rs = st.executeQuery();
            if (rs.next()) {
                return rs.getDouble(1);
            }
        } catch (java.sql.SQLException e) {
        }
        return 0;
    }

}
