<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="UTF-8">
    <title>Đăng ký tài khoản</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
    <style>
        body { 
            background-color: #f4f7f6; 
            overflow-x: hidden;
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
        }
        
        /* Cột ảnh nền bên trái */
        .bg-image {
            /* Dùng một ảnh đường phố/giao thông khác cho trang đăng ký */
            background-image: url('https://images.unsplash.com/photo-1449965408869-eaa3f722e40d?q=80&w=1920&auto=format&fit=crop'); 
            background-size: cover;
            background-position: center;
            height: 100vh;
            position: relative;
        }
        
        /* Lớp phủ đen mờ */
        .bg-overlay {
            position: absolute;
            top: 0; left: 0; right: 0; bottom: 0;
            background: rgba(0, 0, 0, 0.5);
        }

        /* Khu vực Form bên phải */
        .register-section {
            height: 100vh;
            display: flex;
            align-items: center;
            justify-content: center;
            background-color: #ffffff;
            overflow-y: auto; /* Thêm scroll nếu màn hình nhỏ */
        }
        
        .register-container {
            width: 100%;
            max-width: 450px;
            padding: 2rem;
            margin: auto;
        }

        .form-control { border-radius: 10px; padding: 12px 15px; background-color: #f8f9fa; border: 1px solid #e9ecef; }
        .form-control:focus { box-shadow: none; border-color: #0d6efd; background-color: #ffffff; }
        .input-group-text { border: 1px solid #e9ecef; background-color: #f8f9fa; }
        .btn-custom { border-radius: 10px; padding: 12px; font-weight: bold; }
    </style>
</head>
<body>
    <div class="container-fluid p-0">
        <div class="row g-0">
            
            <div class="col-lg-6 d-none d-lg-block bg-image">
                <div class="bg-overlay"></div>
                <div class="position-absolute bottom-0 start-0 p-5 text-white">
                    <h2 class="fw-bold mb-2"><i class="fa-solid fa-user-plus me-2"></i>Tham Gia Ngay</h2>
                    <p class="opacity-75 fs-5">Tạo tài khoản để cùng chúng tôi xây dựng mạng lưới giao thông an toàn.</p>
                </div>
            </div>

            <div class="col-lg-6 register-section">
                <div class="register-container">
                    
                    <div class="text-center mb-4">
                        <i class="fa-solid fa-address-card fa-3x text-primary mb-3"></i>
                        <h3 class="fw-bold text-dark">Tạo tài khoản</h3>
                        <p class="text-muted small">Điền thông tin của bạn vào biểu mẫu dưới đây</p>
                    </div>

                    <% if(request.getAttribute("error") != null) { %>
                        <div class="alert alert-danger text-center rounded-3 small py-2">
                            <i class="fa-solid fa-triangle-exclamation me-1"></i> <%= request.getAttribute("error") %>
                        </div>
                    <% } %>

                    <form action="register" method="post">
                        <div class="mb-3">
                            <label class="form-label text-muted small fw-bold">Họ và Tên</label>
                            <div class="input-group">
                                <span class="input-group-text text-primary"><i class="fa-solid fa-user"></i></span>
                                <input type="text" name="fullName" class="form-control" required placeholder="Nhập họ và tên...">
                            </div>
                        </div>
                        
                        <div class="mb-3">
                            <label class="form-label text-muted small fw-bold">Email</label>
                            <div class="input-group">
                                <span class="input-group-text text-primary"><i class="fa-solid fa-envelope"></i></span>
                                <input type="email" name="email" class="form-control" required placeholder="Nhập địa chỉ email...">
                            </div>
                        </div>
                        
                        <div class="mb-3">
                            <label class="form-label text-muted small fw-bold">Mật khẩu</label>
                            <div class="input-group">
                                <span class="input-group-text text-primary"><i class="fa-solid fa-lock"></i></span>
                                <input type="password" name="password" class="form-control" required placeholder="Tạo mật khẩu...">
                            </div>
                        </div>
                        
                        <div class="row mb-4">
                            <div class="col-sm-6 mb-3 mb-sm-0">
                                <label class="form-label text-muted small fw-bold">Số điện thoại</label>
                                <div class="input-group">
                                    <span class="input-group-text text-primary"><i class="fa-solid fa-phone"></i></span>
                                    <input type="text" name="phone" class="form-control" required placeholder="SĐT...">
                                </div>
                            </div>
                            <div class="col-sm-6">
                                <label class="form-label text-muted small fw-bold">Địa chỉ</label>
                                <div class="input-group">
                                    <span class="input-group-text text-primary"><i class="fa-solid fa-location-dot"></i></span>
                                    <input type="text" name="address" class="form-control" placeholder="Tỉnh/Thành...">
                                </div>
                            </div>
                        </div>
                        
                        <button type="submit" class="btn btn-primary btn-custom w-100 mb-3">Đăng Ký Ngay</button>
                    </form>

                    <div class="text-center mt-3 pt-3 border-top">
                        <span class="text-muted small">Đã có tài khoản?</span> 
                        <a href="login.jsp" class="text-primary fw-bold text-decoration-none small">Đăng nhập tại đây</a>
                    </div>

                </div>
            </div>
            
        </div>
    </div>
</body>
</html>