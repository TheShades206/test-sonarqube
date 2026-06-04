<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="vi">
    <head>
        <meta charset="UTF-8">
        <title>Cổng phản ánh giao thông</title>
        <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
        <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
        <style>
            body {
                background-color: #f4f7f6;
                font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
            }

            /* Hiệu ứng thẻ nổi mềm mại */
            .glass-card {
                background: #ffffff;
                border-radius: 16px;
                border: none;
                box-shadow: 0 8px 30px rgba(0, 0, 0, 0.04);
                transition: all 0.3s ease;
            }

            /* Hiệu ứng cho 2 nút chức năng chính */
            .action-card:hover {
                transform: translateY(-5px);
                box-shadow: 0 10px 25px rgba(0,0,0,0.1);
            }

            /* Giao diện hộp thư thông báo */
            .notification-list {
                max-height: 300px;
                overflow-y: auto;
            }
            .notification-item {
                border-left: 4px solid #ffc107;
                background-color: #fffaf0;
                border-radius: 8px;
                margin-bottom: 10px;
                padding: 12px 16px;
                transition: background 0.2s;
            }
            .notification-item:hover {
                background-color: #fff3cd;
            }

            /* Custom scrollbar cho hộp thư */
            .notification-list::-webkit-scrollbar {
                width: 6px;
            }
            .notification-list::-webkit-scrollbar-thumb {
                background: #dee2e6;
                border-radius: 4px;
            }

            /* Bảng lịch sử và bộ lọc */
            .table thead th {
                background-color: #f8f9fa;
                color: #6c757d;
                font-weight: 600;
                font-size: 0.85rem;
                text-transform: uppercase;
                border-bottom: 2px solid #dee2e6;
            }
            .filter-box {
                background-color: #f8f9fa;
                border-radius: 12px;
                padding: 15px;
                margin-bottom: 20px;
                border: 1px solid #e9ecef;
            }
            .form-control-sm, .form-select-sm, .btn-sm {
                border-radius: 8px;
            }
        </style>
    </head>
    <body class="bg-light">

        <nav class="navbar navbar-dark bg-success mb-4 shadow-sm">
            <div class="container-fluid px-4">
                <a class="navbar-brand fw-bold" href="home"><i class="fa-solid fa-shield-halved me-2"></i>Cổng Thông Tin Người Dân</a>
                <div class="d-flex text-white align-items-center">
                    <a href="profile" class="text-white text-decoration-none me-4 hover-effect">
                        <i class="fa-regular fa-circle-user me-1"></i> ${sessionScope.account.fullName}
                    </a>
                    <a href="logout" class="btn btn-outline-light btn-sm rounded-pill px-3"><i class="fa-solid fa-arrow-right-from-bracket me-1"></i>Đăng xuất</a>
                </div>
            </div>
        </nav>

        <div class="container-fluid px-4 pb-5">
            <div class="row">
                <div class="col-md-4 mb-4">
                    <div class="row g-3">
                        <div class="col-12">
                            <a href="submit-report" class="text-decoration-none">
                                <div class="card glass-card action-card bg-success text-white h-100 p-4 text-center">
                                    <div class="card-body p-0">
                                        <i class="fa-solid fa-camera-retro display-4 mb-3 opacity-75"></i>
                                        <h5 class="fw-bold mb-1">Gửi Phản Ánh</h5>
                                        <small class="text-white-50">Báo cáo hành vi vi phạm giao thông</small>
                                    </div>
                                </div>
                            </a>
                        </div>
                        <div class="col-12">
                            <a href="violation-search" class="text-decoration-none">
                                <div class="card glass-card action-card bg-primary text-white h-100 p-4 text-center">
                                    <div class="card-body p-0">
                                        <i class="fa-solid fa-magnifying-glass-chart display-4 mb-3 opacity-75"></i>
                                        <h5 class="fw-bold mb-1">Tra Cứu & Nộp Phạt</h5>
                                        <small class="text-white-50">Kiểm tra lỗi vi phạm và thanh toán</small>
                                    </div>
                                </div>
                            </a>
                        </div>
                    </div>
                </div>

                <div class="col-md-8">

                    <div class="card glass-card mb-4">
                        <div class="card-header bg-white border-bottom-0 pt-4 pb-2">
                            <h5 class="fw-bold text-dark mb-0"><i class="fa-solid fa-bell text-warning me-2"></i>Hộp thư thông báo</h5>
                        </div>
                        <div class="card-body pt-0">
                            <div class="notification-list pe-2">
                                <c:forEach items="${myNotifications}" var="n">
                                    <div class="notification-item shadow-sm">
                                        <div class="d-flex justify-content-between align-items-center mb-1">
                                            <span class="badge bg-warning text-dark opacity-75"><i class="fa-solid fa-envelope-open-text me-1"></i>Hệ thống</span>
                                            <small class="text-muted"><i class="fa-regular fa-clock me-1"></i>${n.sentDate}</small>
                                        </div>
                                        <div class="text-dark small lh-base">${n.message}</div>
                                    </div>
                                </c:forEach>
                                <c:if test="${empty myNotifications}">
                                    <div class="text-center py-4 text-muted">
                                        <i class="fa-solid fa-inbox fa-2x mb-2 opacity-25"></i>
                                        <p class="mb-0 small">Bạn chưa có thông báo nào.</p>
                                    </div>
                                </c:if>
                            </div>
                        </div>
                    </div>

                    <div class="card glass-card">
                        <div class="card-header bg-white border-bottom-0 pt-4 pb-2">
                            <h5 class="fw-bold text-dark mb-0"><i class="fa-solid fa-clock-rotate-left text-secondary me-2"></i>Lịch sử gửi phản ánh</h5>
                        </div>
                        <div class="card-body">

                            <div class="filter-box shadow-sm">
                                <div class="row g-2 align-items-center">
                                    <div class="col-md-5">
                                        <div class="input-group input-group-sm">
                                            <span class="input-group-text bg-white text-muted border-end-0"><i class="fa-solid fa-magnifying-glass"></i></span>
                                            <input type="text" id="filterPlate" class="form-control border-start-0" placeholder="Tìm theo biển số xe..." onkeyup="filterTable()">
                                        </div>
                                    </div>
                                    <div class="col-md-4">
                                        <select id="filterStatus" class="form-select form-select-sm text-muted" onchange="filterTable()">
                                            <option value="">Tất cả trạng thái</option>
                                            <option value="Đang chờ duyệt">Đang chờ duyệt</option>
                                            <option value="Đã xử lý">Đã xử lý</option>
                                            <option value="Từ chối">Từ chối</option>
                                        </select>
                                    </div>
                                    <div class="col-md-3">
                                        <button type="button" class="btn btn-outline-secondary btn-sm w-100" onclick="window.location.href = 'home'">
                                            <i class="fa-solid fa-rotate-right me-1"></i> Làm mới
                                        </button>
                                    </div>
                                </div>
                            </div>

                            <div class="table-responsive">
                                <table class="table table-hover align-middle text-center mb-0" id="historyTable">
                                    <thead>
                                        <tr>
                                            <th>Mã đơn</th>
                                            <th>Ngày gửi</th>
                                            <th>Loại vi phạm</th>
                                            <th>Biển số</th>
                                            <th>Trạng thái</th>
                                        </tr>
                                    </thead>
                                    <tbody>
                                        <c:forEach items="${myReports}" var="r">
                                            <tr>
                                                <td class="text-muted fw-bold">#${r.reportID}</td>
                                                <td><small class="text-muted">${r.reportDate}</small></td>
                                                <td class="text-start">${r.violationType}</td>
                                                <td><span class="badge bg-light text-dark border">${r.plateNumber}</span></td>
                                                <td class="status-cell">
                                                    <c:choose>
                                                        <c:when test="${r.status == 'Pending'}">
                                                            <span class="badge bg-secondary rounded-pill px-3 fw-normal">Đang chờ duyệt</span>
                                                        </c:when>
                                                        <c:when test="${r.status == 'Approved'}">
                                                            <span class="badge bg-success rounded-pill px-3 fw-normal"><i class="fa-solid fa-check me-1"></i>Đã xử lý</span>
                                                        </c:when>
                                                        <c:otherwise>
                                                            <span class="badge bg-danger rounded-pill px-3 fw-normal">Từ chối</span>
                                                        </c:otherwise>
                                                    </c:choose>
                                                </td>
                                            </tr>
                                        </c:forEach>
                                        <c:if test="${empty myReports}">
                                            <tr id="emptyRow">
                                                <td colspan="5" class="py-4 text-center text-muted">
                                                    <i class="fa-regular fa-folder-open fa-2x mb-2 opacity-25"></i>
                                                    <p class="mb-0 small">Bạn chưa có đơn phản ánh nào.</p>
                                                </td>
                                            </tr>
                                        </c:if>
                                    </tbody>
                                </table>
                            </div>

                        </div>
                    </div>

                </div>
            </div>
        </div>
                    
        <script>
            function filterTable() {
                let inputPlate = document.getElementById("filterPlate").value.toUpperCase();
                let inputStatus = document.getElementById("filterStatus").value.toUpperCase();
                let table = document.getElementById("historyTable");
                let tr = table.getElementsByTagName("tr");
                let visibleCount = 0;

                for (let i = 1; i < tr.length; i++) {
                    // Bỏ qua dòng thông báo rỗng nếu có
                    if (tr[i].id === "emptyRow")
                        continue;

                    let tdPlate = tr[i].getElementsByTagName("td")[3];
                    let tdStatus = tr[i].getElementsByTagName("td")[4];

                    if (tdPlate && tdStatus) {
                        let txtPlate = tdPlate.textContent || tdPlate.innerText;
                        let txtStatus = tdStatus.textContent || tdStatus.innerText;

                        // Kiểm tra điều kiện lọc
                        if (txtPlate.toUpperCase().indexOf(inputPlate) > -1 &&
                                (inputStatus === "TẤT CẢ TRẠNG THÁI" || inputStatus === "" || txtStatus.toUpperCase().indexOf(inputStatus) > -1)) {
                            tr[i].style.display = "";
                            visibleCount++;
                        } else {
                            tr[i].style.display = "none";
                        }
                    }
                }
            }

            function resetFilter() {
                document.getElementById("filterPlate").value = "";
                document.getElementById("filterStatus").value = "";
                filterTable();
            }
        </script>
    </body>
</html>