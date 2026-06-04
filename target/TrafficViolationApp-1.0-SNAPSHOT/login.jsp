<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="vi">
    <head>
        <meta charset="UTF-8">
        <title>Đăng nhập hệ thống</title>
        <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
        <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
        <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
        <style>
            body {
                background-color: #f4f7f6;
                overflow-x: hidden;
                font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
            }

            /* Cột ảnh nền bên trái */
            .bg-image {
                background-image: url('https://images.unsplash.com/photo-1449824913935-59a10b8d2000?q=80&w=1920&auto=format&fit=crop');
                background-size: cover;
                background-position: center;
                height: 100vh;
                position: relative;
            }

           
            .bg-overlay {
                position: absolute;
                top: 0;
                left: 0;
                right: 0;
                bottom: 0;
                background: rgba(0, 0, 0, 0.4);
            }

            
            .login-section {
                height: 100vh;
                display: flex;
                align-items: center;
                justify-content: center;
                background-color: #ffffff;
            }

            .login-container {
                width: 100%;
                max-width: 420px;
                padding: 2rem;
            }

            /* Tuỳ chỉnh các Tab */
            .nav-pills .nav-link {
                border-radius: 10px;
                color: #6c757d;
                font-weight: 600;
                padding: 10px 15px;
                transition: all 0.3s;
            }
            .nav-pills .nav-link.active {
                background-color: #198754;
                box-shadow: 0 4px 10px rgba(25, 135, 84, 0.3);
            }
            .nav-pills .nav-link:hover:not(.active) {
                background-color: #f8f9fa;
            }

            .form-control {
                border-radius: 10px;
                padding: 12px 15px;
                background-color: #f8f9fa;
                border: 1px solid #e9ecef;
            }
            .form-control:focus {
                box-shadow: none;
                border-color: #198754;
                background-color: #ffffff;
            }
            .input-group-text {
                border: 1px solid #e9ecef;
                background-color: #f8f9fa;
            }
            .btn-custom {
                border-radius: 10px;
                padding: 12px;
                font-weight: bold;
            }
        </style>
    </head>
    <body>
        <div class="container-fluid p-0">
            <div class="row g-0">

                <div class="col-lg-6 d-none d-lg-block bg-image">
                    <div class="bg-overlay"></div>
                    <div class="position-absolute bottom-0 start-0 p-5 text-white">
                        <h2 class="fw-bold mb-2"><i class="fa-solid fa-traffic-light me-2"></i>Hệ Thống Phản Ánh</h2>
                        <p class="opacity-75 fs-5">Chung tay xây dựng văn hóa giao thông thông minh và an toàn.</p>
                    </div>
                </div>

                <div class="col-lg-6 login-section">
                    <div class="login-container">

                        <div class="text-center mb-4">
                            <i class="fa-solid fa-shield-halved fa-3x text-success mb-3"></i>
                            <h3 class="fw-bold text-dark">Đăng nhập</h3>
                            <p class="text-muted small">Vui lòng chọn cổng đăng nhập phù hợp</p>
                        </div>

                        <% if(request.getAttribute("error") != null) { %>
                        <div class="alert alert-danger text-center rounded-3 small py-2">
                            <i class="fa-solid fa-triangle-exclamation me-1"></i> <%= request.getAttribute("error") %>
                        </div>
                        <% } %>

                        <ul class="nav nav-pills mb-4 d-flex justify-content-center gap-2" id="pills-tab" role="tablist">
                            <li class="nav-item" role="presentation">
                                <button class="nav-link active" id="pills-citizen-tab" data-bs-toggle="pill" data-bs-target="#pills-citizen" type="button" role="tab">
                                    <i class="fa-solid fa-user me-1"></i> Người dân
                                </button>
                            </li>
                            <li class="nav-item" role="presentation">
                                <button class="nav-link" id="pills-police-tab" data-bs-toggle="pill" data-bs-target="#pills-police" type="button" role="tab">
                                    <i class="fa-solid fa-user-shield me-1"></i> CSGT
                                </button>
                            </li>
                            <li class="nav-item" role="presentation">
                                <button class="nav-link" id="pills-admin-tab" data-bs-toggle="pill" data-bs-target="#pills-admin" type="button" role="tab">
                                    <i class="fa-solid fa-server me-1"></i> Admin
                                </button>
                            </li>
                        </ul>

                        <div class="tab-content" id="pills-tabContent">

                            <div class="tab-pane fade show active" id="pills-citizen" role="tabpanel" tabindex="0">
                                <form action="login" method="post">
                                    <input type="hidden" name="expectedRole" value="Citizen">

                                    <div class="mb-3">
                                        <label class="form-label text-muted small fw-bold">Email cá nhân</label>
                                        <div class="input-group">
                                            <span class="input-group-text text-success"><i class="fa-solid fa-envelope"></i></span>
                                            <input type="email" name="email" class="form-control" required placeholder="Nhập email...">
                                        </div>
                                    </div>
                                    <div class="mb-4">
                                        <label class="form-label text-muted small fw-bold">Mật khẩu</label>
                                        <div class="input-group">
                                            <span class="input-group-text text-success"><i class="fa-solid fa-lock"></i></span>
                                            <input type="password" name="password" class="form-control" required placeholder="Nhập mật khẩu...">
                                        </div>
                                    </div>
                                    <button type="submit" class="btn btn-success btn-custom w-100 mb-3">Vào Cổng Người Dân</button>
                                </form>
                            </div>

                            <div class="tab-pane fade" id="pills-police" role="tabpanel" tabindex="0">
                                <form action="login" method="post">
                                    <input type="hidden" name="expectedRole" value="TrafficPolice">

                                    <div class="mb-3">
                                        <label class="form-label text-muted small fw-bold">Email công vụ</label>
                                        <div class="input-group">
                                            <span class="input-group-text text-primary"><i class="fa-solid fa-id-badge"></i></span>
                                            <input type="email" name="email" class="form-control" required placeholder="Nhập email công vụ...">
                                        </div>
                                    </div>
                                    <div class="mb-4">
                                        <label class="form-label text-muted small fw-bold">Mật khẩu hệ thống</label>
                                        <div class="input-group">
                                            <span class="input-group-text text-primary"><i class="fa-solid fa-key"></i></span>
                                            <input type="password" name="password" class="form-control" required placeholder="Nhập mật khẩu...">
                                        </div>
                                    </div>
                                    <button type="submit" class="btn btn-primary btn-custom w-100 mb-3">Vào Trạm Quản Lý</button>
                                </form>
                            </div>

                            <div class="tab-pane fade" id="pills-admin" role="tabpanel" tabindex="0">
                                <form action="login" method="post">
                                    <input type="hidden" name="expectedRole" value="Admin">

                                    <div class="mb-3">
                                        <label class="form-label text-muted small fw-bold">Email quản trị viên</label>
                                        <div class="input-group">
                                            <span class="input-group-text text-dark"><i class="fa-solid fa-user-astronaut"></i></span>
                                            <input type="email" name="email" class="form-control" required placeholder="Nhập email quản trị...">
                                        </div>
                                    </div>
                                    <div class="mb-4">
                                        <label class="form-label text-muted small fw-bold">Mật khẩu cấp cao</label>
                                        <div class="input-group">
                                            <span class="input-group-text text-dark"><i class="fa-solid fa-shield"></i></span>
                                            <input type="password" name="password" class="form-control" required placeholder="Nhập mật khẩu...">
                                        </div>
                                    </div>
                                    <button type="submit" class="btn btn-dark btn-custom w-100 mb-3">Vào Bảng Điều Khiển</button>
                                </form>
                            </div>

                        </div>

                        <div class="text-center mt-3 pt-3 border-top">
                            <span class="text-muted small">Bạn chưa có tài khoản người dân?</span> 
                            <a href="register.jsp" class="text-success fw-bold text-decoration-none small">Tạo tài khoản</a>
                        </div>

                    </div>
                </div>
            </div>
        </div>
    </body>
</html>