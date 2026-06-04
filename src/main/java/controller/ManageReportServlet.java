package controller;

import dal.ReportDAO;
import model.User;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import java.io.IOException;

@WebServlet(name = "ManageReportServlet", urlPatterns = {"/police-manage"})
public class ManageReportServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        
        dal.ReportDAO dao = new dal.ReportDAO();
        
        // 1. Lấy danh sách đang chờ duyệt
        java.util.List<model.Report> pendingList = dao.getPendingReports();
        request.setAttribute("reports", pendingList);
        
        // 2. Lấy danh sách đã xử lý (Lịch sử)
        java.util.List<model.Report> processedList = dao.getProcessedReports();
        request.setAttribute("processedReports", processedList);
        
        request.getRequestDispatcher("police-dashboard.jsp").forward(request, response);
    }

   @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        
        request.setCharacterEncoding("UTF-8");
        
        // Lấy dữ liệu từ form
        int reportId = Integer.parseInt(request.getParameter("reportId"));
        String status = request.getParameter("status"); 
        String plateNumber = request.getParameter("plateNumber");
        int reporterId = Integer.parseInt(request.getParameter("reporterId"));
        
        HttpSession session = request.getSession();
        User police = (User) session.getAttribute("account");

        if (police != null && "TrafficPolice".equals(police.getRole())) {
            // 1. Cập nhật trạng thái đơn
            ReportDAO reportDao = new ReportDAO();
            reportDao.updateReportStatus(reportId, status, police.getUserID());
            
            dal.NotificationDAO notifDao = new dal.NotificationDAO();

            // 2. Xử lý logic tùy theo trạng thái
            if ("Approved".equals(status)) {
                // Nếu duyệt, lấy mức phạt và tạo biên bản
                String fineStr = request.getParameter("fineAmount");
                double fineAmount = (fineStr != null && !fineStr.isEmpty()) ? Double.parseDouble(fineStr) : 0.0;
                
                dal.ViolationDAO violationDao = new dal.ViolationDAO();
                violationDao.createViolation(reportId, plateNumber, fineAmount);
                
                // Gửi thông báo cho người dân
                notifDao.insertNotification(reporterId, "Cảm ơn bạn. Phản ánh về xe " + plateNumber + " đã được CSGT xác minh và lập biên bản xử lý.", plateNumber);
            } else if ("Rejected".equals(status)) {
                // Nếu từ chối, chỉ gửi thông báo
                notifDao.insertNotification(reporterId, "Phản ánh về xe " + plateNumber + " đã bị từ chối do hình ảnh không rõ ràng hoặc không đủ căn cứ.", plateNumber);
            }
        }
        
        response.sendRedirect("police-manage");
    }
}
