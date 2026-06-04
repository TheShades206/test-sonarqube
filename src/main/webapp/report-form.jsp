<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="UTF-8">
    <title>Gửi phản ánh vi phạm</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
    <style>
        body { background-color: #f4f7f6; }
        .glass-card {
            background: #ffffff;
            border-radius: 16px;
            border: none;
            box-shadow: 0 8px 30px rgba(0, 0, 0, 0.04);
        }
        .form-control, .form-select {
            border-radius: 10px;
            padding: 10px 15px;
            border: 1px solid #e0e0e0;
        }
        .form-control:focus, .form-select:focus {
            box-shadow: none;
            border-color: #198754;
        }
        .btn-custom { border-radius: 10px; padding: 10px 20px; font-weight: 500; }
        .icon-label { color: #198754; width: 20px; text-align: center; margin-right: 5px; }
    </style>
</head>
<body>
    <nav class="navbar navbar-expand-lg navbar-dark bg-success mb-4 shadow-sm">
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
            <div class="col-md-8">
                <a href="home" class="text-decoration-none text-muted mb-3 d-inline-block">
                    <i class="fa-solid fa-arrow-left me-1"></i> Quay lại
                </a>

                <div class="card glass-card p-4">
                    <div class="text-center mb-4">
                        <h4 class="fw-bold text-success"><i class="fa-solid fa-camera-retro me-2"></i>Gửi Phản Ánh Vi Phạm</h4>
                        <p class="text-muted small">Cung cấp thông tin và minh chứng để cơ quan chức năng xử lý</p>
                    </div>

                    <% if(request.getAttribute("message") != null) { %>
                        <div class="alert alert-success rounded-3"><i class="fa-solid fa-circle-check me-2"></i><%= request.getAttribute("message") %></div>
                    <% } %>
                    <% if(request.getAttribute("error") != null) { %>
                        <div class="alert alert-danger rounded-3"><i class="fa-solid fa-triangle-exclamation me-2"></i><%= request.getAttribute("error") %></div>
                    <% } %>

                    <form action="submit-report" method="post" enctype="multipart/form-data">
                        <div class="row mb-3">
                            <div class="col-md-6">
                                <label class="form-label text-muted small fw-bold"><i class="fa-solid fa-triangle-exclamation icon-label"></i>Loại vi phạm</label>
                                <select class="form-select" name="violationType" required>
                                    <option value="">-- Chọn loại vi phạm --</option>
                                    <option value="Vượt đèn đỏ">Vượt đèn đỏ</option>
                                    <option value="Đi sai làn đường">Đi sai làn đường</option>
                                    <option value="Chở quá số người quy định">Chở quá số người quy định</option>
                                    <option value="Không đội mũ bảo hiểm">Không đội mũ bảo hiểm</option>
                                    <option value="Khác">Khác</option>
                                </select>
                            </div>
                            <div class="col-md-6 mt-3 mt-md-0">
                                <label class="form-label text-muted small fw-bold"><i class="fa-solid fa-car-side icon-label"></i>Biển số xe vi phạm</label>
                                <input type="text" class="form-control" name="plateNumber" required placeholder="VD: 29A-123.45">
                            </div>
                        </div>
                        
                        <div class="mb-3">
                            <label class="form-label text-muted small fw-bold"><i class="fa-solid fa-map-location-dot icon-label"></i>Địa điểm vi phạm</label>
                            <input type="text" class="form-control" name="location" required placeholder="Ghi rõ tên đường, phường, quận...">
                        </div>

                        <div class="mb-3">
                            <label class="form-label text-muted small fw-bold"><i class="fa-solid fa-pen-to-square icon-label"></i>Mô tả chi tiết</label>
                            <textarea class="form-control" name="description" rows="3" required placeholder="Mô tả cụ thể hành vi vi phạm..."></textarea>
                        </div>

                        <div class="mb-4 bg-light p-3 rounded-3 border">
                            <label class="form-label text-muted small fw-bold"><i class="fa-regular fa-image icon-label"></i>Hình ảnh minh chứng</label>
                            <input type="file" class="form-control" name="evidenceFile" accept="image/*" required>
                        </div>

                        <div class="d-grid text-center">
                            <button type="submit" class="btn btn-success btn-custom w-100"><i class="fa-regular fa-paper-plane me-2"></i>Gửi Phản Ánh Ngay</button>
                        </div>
                    </form>
                </div>
            </div>
        </div>
    </div>
</body>
</html>