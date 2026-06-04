<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="fmt" uri="jakarta.tags.fmt" %>
<%@ page contentType="text/html" pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="UTF-8">
    <title>Hệ Thống Quản Trị - Admin</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
    <style>
        body { background-color: #f4f7f6; font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif; }
        .glass-card { background: #ffffff; border-radius: 16px; border: none; box-shadow: 0 8px 30px rgba(0, 0, 0, 0.04); }
        .stat-card { border-radius: 16px; border: none; transition: transform 0.3s ease; }
        .stat-card:hover { transform: translateY(-3px); }
        .table thead th { background-color: #f8f9fa; color: #6c757d; font-weight: 600; font-size: 0.85rem; text-transform: uppercase; border-bottom: 2px solid #dee2e6; }
        .form-control-sm, .form-select-sm, .btn-sm { border-radius: 8px; }
        .filter-box { background-color: #f8f9fa; border-radius: 12px; padding: 12px; margin-bottom: 15px; border: 1px solid #e9ecef; }
    </style>
</head>
<body class="bg-light">

    <nav class="navbar navbar-expand-lg navbar-dark bg-dark mb-4 shadow-sm">
        <div class="container-fluid px-4">
            <a class="navbar-brand fw-bold" href="admin-manage"><i class="fa-solid fa-server me-2"></i>Bảng Điều Khiển</a>
            <div class="d-flex text-white align-items-center">
                <span class="me-4 opacity-75"><i class="fa-regular fa-user-circle me-1"></i>Admin: ${sessionScope.account.fullName}</span>
                <a href="logout" class="btn btn-outline-light btn-sm rounded-pill px-3"><i class="fa-solid fa-arrow-right-from-bracket me-1"></i>Đăng xuất</a>
            </div>
        </div>
    </nav>

    <div class="container-fluid px-4 pb-5">
        
        <div class="row mb-4">
            <div class="col-md-4 mb-3 mb-md-0">
                <div class="card stat-card shadow-sm bg-primary text-white h-100 p-2">
                    <div class="card-body d-flex align-items-center justify-content-between">
                        <div>
                            <h6 class="text-uppercase mb-1 opacity-75 small fw-bold">Tổng phản ánh</h6>
                            <h2 class="mb-0 fw-bold">${totalReports} <small class="fs-6 fw-normal opacity-75">đơn</small></h2>
                        </div>
                        <i class="fa-solid fa-file-lines fa-3x opacity-50"></i>
                    </div>
                </div>
            </div>
            <div class="col-md-4 mb-3 mb-md-0">
                <div class="card stat-card shadow-sm bg-success text-white h-100 p-2">
                    <div class="card-body d-flex align-items-center justify-content-between">
                        <div>
                            <h6 class="text-uppercase mb-1 opacity-75 small fw-bold">Đã xử lý (Duyệt)</h6>
                            <h2 class="mb-0 fw-bold">${approvedReports} <small class="fs-6 fw-normal opacity-75">đơn</small></h2>
                        </div>
                        <i class="fa-solid fa-check-double fa-3x opacity-50"></i>
                    </div>
                </div>
            </div>
            <div class="col-md-4">
                <div class="card stat-card shadow-sm bg-warning text-dark h-100 p-2">
                    <div class="card-body d-flex align-items-center justify-content-between">
                        <div>
                            <h6 class="text-uppercase mb-1 opacity-75 small fw-bold">Đã thu ngân sách</h6>
                            <h2 class="mb-0 fw-bold"><fmt:formatNumber value="${totalFines}" pattern="#,###"/> <small class="fs-6 fw-normal opacity-75">VNĐ</small></h2>
                        </div>
                        <i class="fa-solid fa-sack-dollar fa-3x opacity-50"></i>
                    </div>
                </div>
            </div>
        </div>

        <div class="row">
            <div class="col-md-3 mb-4">
                <div class="card glass-card">
                    <div class="card-header bg-white border-bottom-0 pt-4 pb-2">
                        <h6 class="fw-bold text-dark mb-0"><i class="fa-solid fa-user-plus text-primary me-2"></i>Cấp tài khoản mới</h6>
                    </div>
                    <div class="card-body">
                        <form action="admin-manage" method="post">
                            <input type="hidden" name="action" value="add">
                            <div class="mb-2">
                                <label class="form-label text-muted small fw-bold">Họ và tên</label>
                                <input type="text" name="fullName" class="form-control form-control-sm" required>
                            </div>
                            <div class="mb-2">
                                <label class="form-label text-muted small fw-bold">Email đăng nhập</label>
                                <input type="email" name="email" class="form-control form-control-sm" required>
                            </div>
                            <div class="mb-2">
                                <label class="form-label text-muted small fw-bold">Mật khẩu</label>
                                <input type="password" name="password" class="form-control form-control-sm" required>
                            </div>
                            <div class="mb-2">
                                <label class="form-label text-muted small fw-bold">Vai trò</label>
                                <select name="role" class="form-select form-select-sm" required>
                                    <option value="TrafficPolice">Cảnh sát giao thông</option>
                                    <option value="Admin">Quản trị viên</option>
                                    <option value="Citizen">Người dân</option>
                                </select>
                            </div>
                            <div class="mb-3">
                                <label class="form-label text-muted small fw-bold">Số điện thoại</label>
                                <input type="text" name="phone" class="form-control form-control-sm" required>
                            </div>
                            <button type="submit" class="btn btn-dark btn-sm w-100 fw-bold">Khởi tạo</button>
                        </form>
                    </div>
                </div>
            </div>

            <div class="col-md-9">
                <div class="card glass-card">
                    <div class="card-header bg-white border-bottom-0 pt-4 pb-2">
                        <h6 class="fw-bold text-dark mb-0"><i class="fa-solid fa-users text-success me-2"></i>Quản lý người dùng</h6>
                    </div>
                    <div class="card-body pt-0">
                        
                        <div class="filter-box shadow-sm">
                            <div class="row g-2">
                                <div class="col-md-5">
                                    <div class="input-group input-group-sm">
                                        <span class="input-group-text bg-white border-end-0"><i class="fa-solid fa-search text-muted"></i></span>
                                        <input type="text" id="filterUserName" class="form-control border-start-0" placeholder="Tìm tên hoặc email..." onkeyup="filterAdminTable()">
                                    </div>
                                </div>
                                <div class="col-md-4">
                                    <select id="filterRole" class="form-select form-select-sm text-muted" onchange="filterAdminTable()">
                                        <option value="">Tất cả vai trò</option>
                                        <option value="Admin">Quản trị viên</option>
                                        <option value="TrafficPolice">Cảnh sát giao thông</option>
                                        <option value="Citizen">Người dân</option>
                                    </select>
                                </div>
                            </div>
                        </div>

                        <div class="table-responsive">
                            <table class="table table-hover align-middle text-sm" id="adminTable">
                                <thead>
                                    <tr>
                                        <th>ID</th>
                                        <th>Họ Tên</th>
                                        <th>Email</th>
                                        <th>Vai trò</th>
                                        <th>SĐT</th>
                                        <th style="width: 120px;" class="text-center">Thao tác</th>
                                    </tr>
                                </thead>
                                <tbody>
                                    <c:forEach items="${users}" var="u">
                                        <tr>
                                            <td class="text-muted fw-bold">${u.userID}</td>
                                            <td class="fw-medium">${u.fullName}</td>
                                            <td class="text-muted small">${u.email}</td>
                                            <td>
                                                <span class="badge rounded-pill fw-normal px-2 py-1 ${u.role == 'Admin' ? 'bg-danger' : (u.role == 'TrafficPolice' ? 'bg-primary' : 'bg-success')}">
                                                    ${u.role}
                                                </span>
                                            </td>
                                            <td><small>${u.phone}</small></td>
                                            <td>
                                                <div class="d-flex justify-content-center gap-1">
                                                    <button type="button" class="btn btn-light border btn-sm" data-bs-toggle="modal" data-bs-target="#editModal${u.userID}" title="Sửa">
                                                        <i class="fa-solid fa-pen text-warning"></i>
                                                    </button>
                                                    <form action="admin-manage" method="post" onsubmit="return confirm('Bạn có chắc muốn xóa tài khoản này?');" class="m-0">
                                                        <input type="hidden" name="action" value="delete">
                                                        <input type="hidden" name="userId" value="${u.userID}">
                                                        <button type="submit" class="btn btn-light border btn-sm" title="Xóa">
                                                            <i class="fa-solid fa-trash text-danger"></i>
                                                        </button>
                                                    </form>
                                                </div>

                                                <div class="modal fade" id="editModal${u.userID}" tabindex="-1" aria-hidden="true">
                                                    <div class="modal-dialog">
                                                        <div class="modal-content" style="border-radius: 16px;">
                                                            <div class="modal-header border-bottom-0">
                                                                <h6 class="modal-title fw-bold">Cập nhật thông tin</h6>
                                                                <button type="button" class="btn-close text-sm" data-bs-dismiss="modal"></button>
                                                            </div>
                                                            <form action="admin-manage" method="post">
                                                                <div class="modal-body py-0">
                                                                    <input type="hidden" name="action" value="update">
                                                                    <input type="hidden" name="userId" value="${u.userID}">
                                                                    <div class="mb-2"><label class="form-label small fw-bold text-muted">Họ và tên</label><input type="text" name="fullName" value="${u.fullName}" class="form-control form-control-sm" required></div>
                                                                    <div class="mb-2"><label class="form-label small fw-bold text-muted">Email</label><input type="email" name="email" value="${u.email}" class="form-control form-control-sm" required></div>
                                                                    <div class="mb-2">
                                                                        <label class="form-label small fw-bold text-muted">Vai trò</label>
                                                                        <select name="role" class="form-select form-select-sm" required>
                                                                            <option value="Citizen" ${u.role == 'Citizen' ? 'selected' : ''}>Người dân</option>
                                                                            <option value="TrafficPolice" ${u.role == 'TrafficPolice' ? 'selected' : ''}>Cảnh sát giao thông</option>
                                                                            <option value="Admin" ${u.role == 'Admin' ? 'selected' : ''}>Quản trị viên</option>
                                                                        </select>
                                                                    </div>
                                                                    <div class="mb-2"><label class="form-label small fw-bold text-muted">Số điện thoại</label><input type="text" name="phone" value="${u.phone}" class="form-control form-control-sm" required></div>
                                                                    <div class="mb-2"><label class="form-label small fw-bold text-muted">Địa chỉ</label><input type="text" name="address" value="${u.address}" class="form-control form-control-sm"></div>
                                                                </div>
                                                                <div class="modal-footer border-top-0 pt-3">
                                                                    <button type="submit" class="btn btn-warning btn-sm w-100 fw-bold">Lưu thay đổi</button>
                                                                </div>
                                                            </form>
                                                        </div>
                                                    </div>
                                                </div>
                                            </td>
                                        </tr>
                                    </c:forEach>
                                </tbody>
                            </table>
                        </div>
                    </div>
                </div>
            </div>
        </div>
    </div>

    <script>
        function filterAdminTable() {
            let inputName = document.getElementById("filterUserName").value.toUpperCase();
            let inputRole = document.getElementById("filterRole").value.toUpperCase();
            let table = document.getElementById("adminTable");
            let tr = table.getElementsByTagName("tr");

            for (let i = 1; i < tr.length; i++) {
                let tdName = tr[i].getElementsByTagName("td")[1];
                let tdEmail = tr[i].getElementsByTagName("td")[2];
                let tdRole = tr[i].getElementsByTagName("td")[3];

                if (tdName && tdEmail && tdRole) {
                    let txtName = tdName.textContent || tdName.innerText;
                    let txtEmail = tdEmail.textContent || tdEmail.innerText;
                    let txtRole = tdRole.textContent || tdRole.innerText;

                    let matchName = txtName.toUpperCase().indexOf(inputName) > -1 || txtEmail.toUpperCase().indexOf(inputName) > -1;
                    let matchRole = inputRole === "TẤT CẢ VAI TRÒ" || inputRole === "" || txtRole.toUpperCase().indexOf(inputRole) > -1;

                    if (matchName && matchRole) {
                        tr[i].style.display = "";
                    } else {
                        tr[i].style.display = "none";
                    }
                }
            }
        }
    </script>
</body>
</html>