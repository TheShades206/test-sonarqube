package controller;

import dal.NotificationDAO;
import dal.ReportDAO;
import model.Notification;
import model.Report;
import model.User;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import java.io.IOException;
import java.util.List;

@WebServlet(name = "HomeServlet", urlPatterns = {"/home"})
public class HomeServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        
        HttpSession session = request.getSession();
        User account = (User) session.getAttribute("account");
        
        // Kiểm tra xem có đúng là Người dân đăng nhập không
        if (account == null || !"Citizen".equals(account.getRole())) {
            response.sendRedirect("login.jsp");
            return;
        }

        // Lấy dữ liệu
        ReportDAO reportDao = new ReportDAO();
        List<Report> myReports = reportDao.getReportsByUser(account.getUserID());
        
        NotificationDAO notifDao = new NotificationDAO();
        List<Notification> myNotifications = notifDao.getNotificationsByUser(account.getUserID());

        // Đẩy dữ liệu sang view
        request.setAttribute("myReports", myReports);
        request.setAttribute("myNotifications", myNotifications);
        
        request.getRequestDispatcher("home.jsp").forward(request, response);
    }
}