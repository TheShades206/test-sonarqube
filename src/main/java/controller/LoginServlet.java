package controller;

import dal.UserDAO;
import model.User;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import java.io.IOException;

@WebServlet(name = "LoginServlet", urlPatterns = {"/login"})
public class LoginServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        // Chuyển hướng người dùng đến trang login.jsp khi vào URL /login
        request.getRequestDispatcher("login.jsp").forward(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        String email = request.getParameter("email");
        String password = request.getParameter("password");
        String expectedRole = request.getParameter("expectedRole"); // Lấy cái thẻ xác nhận cổng

        dal.UserDAO dao = new dal.UserDAO();
        model.User user = dao.checkLogin(email, password);

        if (user != null) {
            // Chặn ngay lập tức nếu chức vụ không khớp với cổng đăng nhập
            if (expectedRole != null && !user.getRole().equals(expectedRole)) {
                request.setAttribute("error", "Sai cổng đăng nhập! Vui lòng chọn đúng tab dành cho tài khoản của bạn.");
                request.getRequestDispatcher("login.jsp").forward(request, response);
                return;
            }

            // Nếu đúng cổng thì cho vào bình thường
            jakarta.servlet.http.HttpSession session = request.getSession();
            session.setAttribute("account", user);
            
            switch (user.getRole()) {
                case "Admin":
                    response.sendRedirect("admin-manage");
                    break;
                case "TrafficPolice":
                    response.sendRedirect("police-manage");
                    break;
                case "Citizen":
                    response.sendRedirect("home");
                    break;
            }
        } else {
            request.setAttribute("error", "Tài khoản hoặc mật khẩu không chính xác!");
            request.getRequestDispatcher("login.jsp").forward(request, response);
        }
    }
}
