package dal;

import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.SQLException;

public class DBContext {
    protected Connection connection;

    public DBContext() {
        try {
            // Sửa user và pass cho đúng với SQL Server của bạn
            String user = "sa";
            String pass = "123456"; // Đổi thành mật khẩu của bạn
            String url = "jdbc:sqlserver://localhost:1433;databaseName=TrafficViolationDB;encrypt=false";
            
            Class.forName("com.microsoft.sqlserver.jdbc.SQLServerDriver");
            connection = DriverManager.getConnection(url, user, pass);
            System.out.println("Ket noi thanh cong");
        } catch (ClassNotFoundException | SQLException ex) {
            System.out.println("Lỗi kết nối Database: " + ex.getMessage());
        }
    }
    
    // Hàm main để chạy test nhanh xem kết nối ok chưa
    public static void main(String[] args) {
        new DBContext();
    }
}