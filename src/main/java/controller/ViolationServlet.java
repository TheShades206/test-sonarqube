package controller;

import dal.ViolationDAO;
import model.Violation;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.util.List;

@WebServlet(name = "ViolationServlet", urlPatterns = {"/violation-search"})
public class ViolationServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        String plateNumber = request.getParameter("plate");
        
        if (plateNumber != null && !plateNumber.trim().isEmpty()) {
            ViolationDAO dao = new ViolationDAO();
            List<Violation> violations = dao.getViolationsByPlate(plateNumber.trim());
            request.setAttribute("violations", violations);
            request.setAttribute("searchedPlate", plateNumber);
        }
        
        request.getRequestDispatcher("violation-search.jsp").forward(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        
        String action = request.getParameter("action");
        String violationIdStr = request.getParameter("violationId");
        String plateNumber = request.getParameter("plateNumber"); 
        
        if (violationIdStr != null && action != null) {
            int violationId = Integer.parseInt(violationIdStr);
            ViolationDAO dao = new ViolationDAO();

            switch (action) {
                case "pay":
                    // Chuyển hướng sang Cổng thanh toán giả lập
                    String fineAmount = request.getParameter("fineAmount");
                    request.setAttribute("violationId", violationId);
                    request.setAttribute("plateNumber", plateNumber);
                    request.setAttribute("fineAmount", fineAmount);
                    request.getRequestDispatcher("payment.jsp").forward(request, response);
                    return; // Dừng tại đây để render trang payment
                    
                case "confirmPay":
                    // Xử lý nộp phạt thật sự sau khi quét QR
                    dao.payFine(violationId);
                    break;
                    
                
            }
        }
        
        // Trở về trang tra cứu của xe đó để cập nhật lại trạng thái
        response.sendRedirect("violation-search?plate=" + plateNumber);
    }
}