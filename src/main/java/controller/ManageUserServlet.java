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
import java.util.List;

@WebServlet(name = "ManageUserServlet", urlPatterns = {"/admin-manage"})
public class ManageUserServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        
        // Code cũ: lấy danh sách user
        dal.UserDAO userDao = new dal.UserDAO();
        java.util.List<model.User> listUsers = userDao.getAllUsers();
        request.setAttribute("users", listUsers);
        
        // Code mới thêm vào: Lấy số liệu thống kê
        dal.ReportDAO reportDao = new dal.ReportDAO();
        request.setAttribute("totalReports", reportDao.getTotalReports());
        request.setAttribute("approvedReports", reportDao.getApprovedReports());
        
        dal.ViolationDAO violationDao = new dal.ViolationDAO();
        request.setAttribute("totalFines", violationDao.getTotalCollectedFines());
        
        request.getRequestDispatcher("admin-dashboard.jsp").forward(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        request.setCharacterEncoding("UTF-8");

        HttpSession session = request.getSession();
        User admin = (User) session.getAttribute("account");
        if (admin == null || !"Admin".equals(admin.getRole())) {
            response.sendRedirect("login.jsp");
            return;
        }

        UserDAO dao = new UserDAO();
        String action = request.getParameter("action");

        // Nếu không có action thì mặc định là add
        if (action == null) {
            action = "add";
        }

        if (action.equals("add")) {
            String fullName = request.getParameter("fullName");
            String email = request.getParameter("email");
            String password = request.getParameter("password");
            String role = request.getParameter("role");
            String phone = request.getParameter("phone");
            String address = request.getParameter("address");
            dao.addUserByAdmin(fullName, email, password, role, phone, address);

        } else if (action.equals("delete")) {
            int userId = Integer.parseInt(request.getParameter("userId"));
            dao.deleteUser(userId);

        } else if (action.equals("update")) {
            int userId = Integer.parseInt(request.getParameter("userId"));
            String fullName = request.getParameter("fullName");
            String email = request.getParameter("email");
            String role = request.getParameter("role");
            String phone = request.getParameter("phone");
            String address = request.getParameter("address");
            dao.updateUser(userId, fullName, email, role, phone, address);
        }

        // Hoàn tất thì tải lại trang
        response.sendRedirect("admin-manage");
    }
}
