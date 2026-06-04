package controller;

import dal.ReportDAO;
import model.User;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.MultipartConfig;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import jakarta.servlet.http.Part;
import java.io.File;
import java.io.IOException;
import java.nio.file.Paths;

@WebServlet(name = "SubmitReportServlet", urlPatterns = {"/submit-report"})
@MultipartConfig(
    fileSizeThreshold = 1024 * 1024 * 2,  // 2MB
    maxFileSize = 1024 * 1024 * 50,       // 50MB (Cho phép upload ảnh chất lượng cao)
    maxRequestSize = 1024 * 1024 * 100    // 100MB (cho phep tối đa ảnh được upload)
)
public class SubmitReportServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        request.getRequestDispatcher("report-form.jsp").forward(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        
        request.setCharacterEncoding("UTF-8");
        
        // Kiểm tra đăng nhập
        HttpSession session = request.getSession();
        User account = (User) session.getAttribute("account");
        if (account == null) {
            response.sendRedirect("login.jsp");
            return;
        }

        // Lấy dữ liệu text từ form
        String violationType = request.getParameter("violationType");
        String plateNumber = request.getParameter("plateNumber");
        String location = request.getParameter("location");
        String description = request.getParameter("description");

        // Xử lý thư mục lưu file
        String uploadPath = getServletContext().getRealPath("") + File.separator + "uploads";
        File uploadDir = new File(uploadPath);
        if (!uploadDir.exists()) uploadDir.mkdir();

        String imageUrl = "";

        // Lấy file ảnh 
        Part imagePart = request.getPart("evidenceFile");
        if (imagePart != null && imagePart.getSize() > 0) {
            String fileName = Paths.get(imagePart.getSubmittedFileName()).getFileName().toString();
            
            // Chèn thêm thời gian để tên file không bị trùng
            String safeFileName = System.currentTimeMillis() + "_" + fileName;
            String savePath = uploadPath + File.separator + safeFileName;
            
            imagePart.write(savePath);
            imageUrl = "uploads/" + safeFileName; // Lưu đường dẫn tương đối vào database
        }

        // Gọi DAO để lưu vào DB (Truyền chuỗi rỗng "" vào chỗ videoUrl để DAO không bị lỗi)
        ReportDAO dao = new ReportDAO();
        boolean isSuccess = dao.insertReport(account.getUserID(), violationType, description, plateNumber, imageUrl, "", location);

        if (isSuccess) {
            request.setAttribute("message", "Gửi phản ánh thành công! Hệ thống sẽ chờ CSGT duyệt.");
        } else {
            request.setAttribute("error", "Có lỗi xảy ra, vui lòng thử lại.");
        }
        
        request.getRequestDispatcher("report-form.jsp").forward(request, response);
    }
}