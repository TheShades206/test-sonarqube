<%@ page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="vi">
    <head>
        <meta charset="UTF-8">
        <title>Hồ sơ cá nhân</title>
        <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
        <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
        <style>
            body {
                background-color: #f4f7f6;
            } /* Màu nền xám pastel nhẹ nhàng */
            .glass-card {
                background: #ffffff;
                border-radius: 16px;
                border: none;
                box-shadow: 0 8px 30px rgba(0, 0, 0, 0.04);
                transition: transform 0.3s ease;
            }
            .avatar-circle {
                width: 100px;
                height: 100px;
                background: linear-gradient(135deg, #198754 0%, #20c997 100%);
                color: white;
                display: flex;
                align-items: center;
                justify-content: center;
                font-size: 40px;
                border-radius: 50%;
                margin: 0 auto;
                box-shadow: 0 4px 15px rgba(25, 135, 84, 0.3);
            }
            .form-control {
                border-radius: 10px;
                padding: 10px 15px;
                border: 1px solid #e0e0e0;
            }
            .form-control:focus {
                box-shadow: none;
                border-color: #198754;
            }
            .btn-custom {
                border-radius: 10px;
                padding: 10px 20px;
                font-weight: 500;
            }
        </style>
    </head>
    <body>
        <nav class="navbar navbar-expand-lg navbar-dark bg-success mb-5 shadow-sm">
            <div class="container-fluid px-4">
                <a class="navbar-brand fw-bold" href="home"><i class="fa-solid fa-shield-halved me-2"></i>Cổng Giao Thông</a>
                <div class="d-flex text-white align-items-center">
                    <a href="profile" class="text-white text-decoration-none me-3">
                        <i class="fa-regular fa-circle-user me-1"></i> ${sessionScope.account.fullName}
                    </a>
                    <a href="logout" class="btn btn-outline-light btn-sm rounded-pill px-3"><i class="fa-solid fa-arrow-right-from-bracket me-1"></i>Đăng xuất</a>
                </div>
            </div>
        </nav>

        <div class="container pb-5">
            <div class="row justify-content-center">
                <div class="col-md-6">
                    <a href="home" class="text-decoration-none text-muted mb-3 d-inline-block">
                        <i class="fa-solid fa-arrow-left me-1"></i> Quay lại trang chủ
                    </a>

                    <div class="card glass-card p-4">
                        <div class="text-center mb-4">
                            <div class="avatar-circle mb-3">
                                <i class="fa-solid fa-user-astronaut"></i> </div>
                            <h4 class="fw-bold text-dark">Hồ sơ của tôi</h4>
                            <p class="text-muted small">${sessionScope.account.email}</p>
                        </div>

                        <% if(request.getAttribute("message") != null) { %>
                        <div class="alert alert-success rounded-3"><i class="fa-solid fa-check-circle me-2"></i><%= request.getAttribute("message") %></div>
                            <% } %>

                        <form action="profile" method="post">
                            <div class="mb-3">
                                <label class="form-label text-muted small fw-bold"><i class="fa-solid fa-signature me-1"></i> Họ và tên</label>
                                <input type="text" name="fullName" class="form-control" value="${sessionScope.account.fullName}" required>
                            </div>
                            <div class="mb-3">
                                <label class="form-label text-muted small fw-bold"><i class="fa-solid fa-phone me-1"></i> Số điện thoại</label>
                                <input type="text" name="phone" class="form-control" value="${sessionScope.account.phone}" required>
                            </div>
                            <div class="mb-4">
                                <label class="form-label text-muted small fw-bold"><i class="fa-solid fa-location-dot me-1"></i> Địa chỉ</label>
                                <input type="text" name="address" class="form-control" value="${sessionScope.account.address}">
                            </div>

                            <div class="d-grid gap-2">
                                <button type="submit" class="btn btn-success btn-custom"><i class="fa-solid fa-floppy-disk me-2"></i>Lưu thay đổi</button>
                            </div>

                            <div class="mt-4 pt-4 border-top">
                                <h5 class="fw-bold text-dark mb-3"><i class="fa-solid fa-lock me-2 text-warning"></i>Đổi mật khẩu</h5>
                                <form action="profile" method="post">
                                    <input type="hidden" name="action" value="changePassword">
                                    <div class="mb-3">
                                        <label class="form-label text-muted small fw-bold">Mật khẩu hiện tại</label>
                                        <input type="password" name="oldPassword" class="form-control" required placeholder="Nhập mật khẩu cũ">
                                    </div>
                                    <div class="mb-3">
                                        <label class="form-label text-muted small fw-bold">Mật khẩu mới</label>
                                        <input type="password" name="newPassword" class="form-control" required placeholder="Nhập mật khẩu mới">
                                    </div>
                                    <div class="d-grid">
                                        <button type="submit" class="btn btn-warning btn-custom text-dark fw-bold">
                                            <i class="fa-solid fa-key me-2"></i>Cập nhật mật khẩu
                                        </button>
                                    </div>
                                </form>
                            </div>
                        </form>
                    </div>
                </div>
            </div>
        </div>
    </body>
</html>