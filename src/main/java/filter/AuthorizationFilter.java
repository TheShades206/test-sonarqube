package filter;

import model.User;
import jakarta.servlet.Filter;
import jakarta.servlet.FilterChain;
import jakarta.servlet.FilterConfig;
import jakarta.servlet.ServletException;
import jakarta.servlet.ServletRequest;
import jakarta.servlet.ServletResponse;
import jakarta.servlet.annotation.WebFilter;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import java.io.IOException;

@WebFilter(filterName = "AuthorizationFilter", urlPatterns = {"/*"})
public class AuthorizationFilter implements Filter {

    @Override
    public void doFilter(ServletRequest request, ServletResponse response, FilterChain chain)
            throws IOException, ServletException {
        
        HttpServletRequest req = (HttpServletRequest) request;
        HttpServletResponse res = (HttpServletResponse) response;
        HttpSession session = req.getSession();

        String url = req.getRequestURI();
        
        // 1. Thả cửa cho các file tài nguyên tĩnh (CSS, JS, Hình ảnh)
        if (url.endsWith(".css") || url.endsWith(".js") || url.endsWith(".png") || url.endsWith(".jpg")) {
            chain.doFilter(request, response);
            return;
        }

        // 2. Các trang public không cần đăng nhập
        if (url.contains("/login") || url.contains("/register")) {
            chain.doFilter(request, response);
            return;
        }

        // 3. Chốt chặn 1: Bắt buộc đăng nhập cho mọi trang còn lại
        User account = (User) session.getAttribute("account");
        if (account == null) {
            res.sendRedirect(req.getContextPath() + "/login");
            return;
        }

        // 4. Chốt chặn 2: Phân quyền rạch ròi theo Role
        String role = account.getRole();
        
        // --- QUYỀN CỦA ADMIN ---
        // (Chỉ Admin mới được vào các link có chữ "admin")
        if (url.contains("admin") && !role.equals("Admin")) {
            res.sendRedirect(req.getContextPath() + "/login");
            return;
        }

        // --- QUYỀN CỦA CẢNH SÁT GIAO THÔNG ---
        // (Chỉ TrafficPolice mới được vào các link có chữ "police")
        if (url.contains("police") && !role.equals("TrafficPolice")) {
            res.sendRedirect(req.getContextPath() + "/login");
            return;
        }

        // --- QUYỀN CỦA NGƯỜI DÂN & NGƯỜI VI PHẠM ---
        // (Ngăn không cho Admin hoặc Cảnh sát dùng nhầm chức năng của người dân)
        if ((url.contains("citizen") || url.contains("home.jsp") || url.contains("report")) 
             && !role.equals("Citizen")) {
            
            // Nếu Cảnh sát hoặc Admin đi lạc vào trang người dân thì tự động điều hướng về đúng chỗ
            if (role.equals("Admin")) {
                res.sendRedirect(req.getContextPath() + "/admin-dashboard.jsp");
            } else if (role.equals("TrafficPolice")) {
                res.sendRedirect(req.getContextPath() + "/police-dashboard.jsp");
            }
            return;
        }

        // Lọt qua hết các chốt thì cho phép truy cập
        chain.doFilter(request, response);
    }

    @Override
    public void init(FilterConfig filterConfig) throws ServletException {}

    @Override
    public void destroy() {}
}