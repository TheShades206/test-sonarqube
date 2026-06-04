package dal;

import model.User;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;

public class UserDAO extends DBContext {

    // Hàm kiểm tra đăng nhập
    public User checkLogin(String email, String password) {
        String sql = "SELECT * FROM Users WHERE Email = ? AND Password = ?";
        try {
            PreparedStatement st = connection.prepareStatement(sql);
            st.setString(1, email);
            st.setString(2, password);
            ResultSet rs = st.executeQuery();
            if (rs.next()) {
                return new User(
                    rs.getInt("UserID"),
                    rs.getString("FullName"),
                    rs.getString("Email"),
                    rs.getString("Password"),
                    rs.getString("Role"),
                    rs.getString("Phone"),
                    rs.getString("Address")
                );
            }
        } catch (SQLException e) {
            System.out.println("Lỗi login: " + e.getMessage());
        }
        return null; // Trả về null nếu sai email hoặc mật khẩu
    }

    // Hàm đăng ký tài khoản mới (Mặc định role là 'Citizen')
    public boolean registerUser(String fullName, String email, String password, String phone, String address) {
        String sql = "INSERT INTO Users (FullName, Email, Password, Role, Phone, Address) VALUES (?, ?, ?, 'Citizen', ?, ?)";
        try {
            PreparedStatement st = connection.prepareStatement(sql);
            st.setString(1, fullName);
            st.setString(2, email);
            st.setString(3, password);
            st.setString(4, phone);
            st.setString(5, address);
            
            int rowsAffected = st.executeUpdate();
            return rowsAffected > 0;
        } catch (SQLException e) {
            System.out.println("Lỗi register: " + e.getMessage());
            return false;
        }
    }
    
    // Lấy danh sách tất cả người dùng
    public java.util.List<model.User> getAllUsers() {
        java.util.List<model.User> list = new java.util.ArrayList<>();
        String sql = "SELECT * FROM Users ORDER BY UserID DESC";
        try {
            java.sql.PreparedStatement st = connection.prepareStatement(sql);
            java.sql.ResultSet rs = st.executeQuery();
            while (rs.next()) {
                list.add(new model.User(
                    rs.getInt("UserID"),
                    rs.getString("FullName"),
                    rs.getString("Email"),
                    rs.getString("Password"),
                    rs.getString("Role"),
                    rs.getString("Phone"),
                    rs.getString("Address")
                ));
            }
        } catch (java.sql.SQLException e) {
            System.out.println("Lỗi getAllUsers: " + e.getMessage());
        }
        return list;
    }

    // Thêm người dùng với Role được chỉ định (Dành cho Admin)
    public boolean addUserByAdmin(String fullName, String email, String password, String role, String phone, String address) {
        String sql = "INSERT INTO Users (FullName, Email, Password, Role, Phone, Address) VALUES (?, ?, ?, ?, ?, ?)";
        try {
            java.sql.PreparedStatement st = connection.prepareStatement(sql);
            st.setString(1, fullName);
            st.setString(2, email);
            st.setString(3, password);
            st.setString(4, role);
            st.setString(5, phone);
            st.setString(6, address);
            return st.executeUpdate() > 0;
        } catch (java.sql.SQLException e) {
            System.out.println("Lỗi addUserByAdmin: " + e.getMessage());
            return false;
        }
    }
    
    // Cập nhật thông tin người dùng (Admin dùng)
    public boolean updateUser(int userId, String fullName, String email, String role, String phone, String address) {
        String sql = "UPDATE Users SET FullName = ?, Email = ?, Role = ?, Phone = ?, Address = ? WHERE UserID = ?";
        try {
            java.sql.PreparedStatement st = connection.prepareStatement(sql);
            st.setString(1, fullName);
            st.setString(2, email);
            st.setString(3, role);
            st.setString(4, phone);
            st.setString(5, address);
            st.setInt(6, userId);
            return st.executeUpdate() > 0;
        } catch (java.sql.SQLException e) {
            System.out.println("Lỗi updateUser: " + e.getMessage());
            return false;
        }
    }

    // Hàm xóa tài khoản (Xóa kèm toàn bộ dữ liệu liên quan để không dính lỗi Khóa ngoại)
    public boolean deleteUser(int userId) {
        try {
            // 1. Xóa tất cả Thông báo của user này
            String sql1 = "DELETE FROM Notifications WHERE UserID = ?";
            java.sql.PreparedStatement st1 = connection.prepareStatement(sql1);
            st1.setInt(1, userId);
            st1.executeUpdate();

            // 2. Xóa tất cả Biên bản phạt liên quan đến những đơn mà user này đã gửi
            String sql2 = "DELETE FROM Violations WHERE ReportID IN (SELECT ReportID FROM Reports WHERE ReporterID = ?)";
            java.sql.PreparedStatement st2 = connection.prepareStatement(sql2);
            st2.setInt(1, userId);
            st2.executeUpdate();

            // 3. Xóa tất cả Đơn phản ánh của user này
            String sql3 = "DELETE FROM Reports WHERE ReporterID = ?";
            java.sql.PreparedStatement st3 = connection.prepareStatement(sql3);
            st3.setInt(1, userId);
            st3.executeUpdate();

            // 4. Cuối cùng mới tiêu diệt User
            String sql4 = "DELETE FROM Users WHERE UserID = ?";
            java.sql.PreparedStatement st4 = connection.prepareStatement(sql4);
            st4.setInt(1, userId);
            return st4.executeUpdate() > 0;
            
        } catch (java.sql.SQLException e) {
            System.out.println("Lỗi deleteUser: " + e.getMessage());
            return false;
        }
    }
    
    // Người dùng tự cập nhật thông tin cá nhân
    public boolean updateProfile(int userId, String fullName, String phone, String address) {
        String sql = "UPDATE Users SET FullName = ?, Phone = ?, Address = ? WHERE UserID = ?";
        try {
            java.sql.PreparedStatement st = connection.prepareStatement(sql);
            st.setString(1, fullName);
            st.setString(2, phone);
            st.setString(3, address);
            st.setInt(4, userId);
            return st.executeUpdate() > 0;
        } catch (java.sql.SQLException e) {
            System.out.println("Lỗi updateProfile: " + e.getMessage());
            return false;
        }
    }
    
    // Hàm kiểm tra và đổi mật khẩu mới
    public boolean changePassword(int userId, String oldPassword, String newPassword) {
        String sqlCheck = "SELECT UserID FROM Users WHERE UserID = ? AND Password = ?";
        String sqlUpdate = "UPDATE Users SET Password = ? WHERE UserID = ?";
        try {
            java.sql.PreparedStatement stCheck = connection.prepareStatement(sqlCheck);
            stCheck.setInt(1, userId);
            stCheck.setString(2, oldPassword);
            java.sql.ResultSet rs = stCheck.executeQuery();
            
            // Nếu mật khẩu cũ khớp, tiến hành cập nhật mật khẩu mới
            if (rs.next()) {
                java.sql.PreparedStatement stUpdate = connection.prepareStatement(sqlUpdate);
                stUpdate.setString(1, newPassword);
                stUpdate.setInt(2, userId);
                return stUpdate.executeUpdate() > 0;
            }
        } catch (java.sql.SQLException e) {
            System.out.println("Lỗi changePassword: " + e.getMessage());
        }
        return false;
    }
}