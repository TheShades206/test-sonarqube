package controller;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import java.io.IOException;

@WebServlet(name = "LogoutServlet", urlPatterns = {"/logout"})
public class LogoutServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        
        // Lấy session hiện tại (không tạo mới)
        HttpSession session = request.getSession(false);
        
        // Nếu session tồn tại thì hủy nó đi
        if (session != null) {
            session.invalidate();
        }
        
        // Chuyển hướng về trang đăng nhập
        response.sendRedirect("login.jsp");
    }
}