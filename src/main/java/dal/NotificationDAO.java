package dal;

import java.sql.PreparedStatement;
import java.sql.SQLException;

public class NotificationDAO extends DBContext {

    // Hàm gửi thông báo
    public boolean insertNotification(int userId, String message, String plateNumber) {
        String sql = "INSERT INTO Notifications (UserID, Message, PlateNumber) VALUES (?, ?, ?)";
        try {
            PreparedStatement st = connection.prepareStatement(sql);
            st.setInt(1, userId);
            st.setString(2, message);
            st.setString(3, plateNumber);
            return st.executeUpdate() > 0;
        } catch (SQLException e) {
            System.out.println("Lỗi insertNotification: " + e.getMessage());
            return false;
        }
    }
    
    // Lấy danh sách thông báo của một người dùng
    public java.util.List<model.Notification> getNotificationsByUser(int userId) {
        java.util.List<model.Notification> list = new java.util.ArrayList<>();
        String sql = "SELECT * FROM Notifications WHERE UserID = ? ORDER BY SentDate DESC";
        try {
            java.sql.PreparedStatement st = connection.prepareStatement(sql);
            st.setInt(1, userId);
            java.sql.ResultSet rs = st.executeQuery();
            while (rs.next()) {
                model.Notification n = new model.Notification();
                n.setNotificationID(rs.getInt("NotificationID"));
                n.setUserID(rs.getInt("UserID"));
                n.setMessage(rs.getString("Message"));
                n.setPlateNumber(rs.getString("PlateNumber"));
                n.setSentDate(rs.getTimestamp("SentDate"));
                n.setRead(rs.getBoolean("IsRead"));
                list.add(n);
            }
        } catch (java.sql.SQLException e) {
            System.out.println("Lỗi getNotificationsByUser: " + e.getMessage());
        }
        return list;
    }
}