<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="fn" uri="jakarta.tags.functions" %>
<%@ page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="vi">
    <head>
        <meta charset="UTF-8">
        <title>Trạm Quản Lý Vi Phạm - CSGT</title>
        <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
        <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
        <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
        <style>
            body {
                background-color: #f4f7f6;
                font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
            }
            .glass-card {
                background: #ffffff;
                border-radius: 16px;
                border: none;
                box-shadow: 0 8px 30px rgba(0, 0, 0, 0.04);
                transition: all 0.3s ease;
            }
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

        <nav class="navbar navbar-expand-lg navbar-dark bg-primary mb-4 shadow-sm">
            <div class="container-fluid px-4">
                <a class="navbar-brand fw-bold" href="police-manage"><i class="fa-solid fa-building-shield me-2"></i>Trạm Quản Lý Vi Phạm</a>
                <div class="d-flex text-white align-items-center">
                    <span class="me-4 opacity-75"><i class="fa-solid fa-user-shield me-1"></i>Đồng chí: ${sessionScope.account.fullName}</span>
                    <a href="logout" class="btn btn-outline-light btn-sm rounded-pill px-3"><i class="fa-solid fa-arrow-right-from-bracket me-1"></i>Đăng xuất</a>
                </div>
            </div>
        </nav>

        <div class="container-fluid px-4 pb-5">

            <div class="d-flex justify-content-between align-items-center mb-3">
                <h5 class="fw-bold text-dark mb-0"><i class="fa-solid fa-list-check text-primary me-2"></i>Danh sách chờ duyệt</h5>
            </div>

            <div class="card glass-card mb-5">
                <div class="card-body">

                    <div class="filter-box shadow-sm mb-3">
                        <div class="row g-2 align-items-center">
                            <div class="col-md-5">
                                <div class="input-group input-group-sm">
                                    <span class="input-group-text bg-white text-muted border-end-0"><i class="fa-solid fa-magnifying-glass"></i></span>
                                    <input type="text" id="filterPolicePlate" class="form-control border-start-0" placeholder="Tìm theo biển số xe..." onkeyup="filterPoliceTable()">
                                </div>
                            </div>
                            <div class="col-md-4">
                                <select id="filterViolation" class="form-select form-select-sm text-muted" onchange="filterPoliceTable()">
                                    <option value="">Tất cả lỗi vi phạm</option>
                                    <option value="Vượt đèn đỏ">Vượt đèn đỏ</option>
                                    <option value="Đi sai làn đường">Đi sai làn đường</option>
                                    <option value="Không đội mũ bảo hiểm">Không đội mũ bảo hiểm</option>
                                </select>
                            </div>
                            <div class="col-md-3 text-end">
                                <button type="button" class="btn btn-outline-secondary btn-sm w-100" onclick="window.location.href = 'police-manage'">
                                    <i class="fa-solid fa-rotate-right me-1"></i>Làm mới
                                </button>
                            </div>
                        </div>
                    </div>

                    <div class="table-responsive">
                        <table class="table table-hover mb-0 align-middle text-center" id="policeTable">
                            <thead>
                                <tr>
                                    <th>Mã Đơn</th>
                                    <th>Biển số xe</th>
                                    <th>Loại vi phạm</th>
                                    <th>Địa điểm</th>
                                    <th>Minh chứng</th>
                                    <th>Ngày gửi</th>
                                    <th style="width: 250px;">Xử lý</th>
                                </tr>
                            </thead>
                            <tbody>
                                <c:forEach items="${reports}" var="r">
                                    <tr>
                                        <td class="text-muted fw-bold">#${r.reportID}</td>
                                        <td><span class="badge bg-dark fs-6 fw-normal">${r.plateNumber}</span></td>
                                        <td><span class="text-primary fw-medium">${r.violationType}</span></td>
                                        <td class="text-start"><small>${r.location}</small></td>
                                        <td>
                                            <c:choose>
                                                <c:when test="${not empty r.imageUrl}">
                                                    <c:set var="fileUrl" value="${fn:toLowerCase(r.imageUrl)}" />
                                                    <c:set var="isVideo" value="${fn:contains(fileUrl, '.mp4') || fn:contains(fileUrl, '.webm') || fn:contains(fileUrl, '.mov')}" />

                                                    <button type="button" class="btn btn-sm btn-outline-secondary rounded-pill" data-bs-toggle="modal" data-bs-target="#mediaModal${r.reportID}">
                                                        <c:choose>
                                                            <c:when test="${isVideo}"><i class="fa-solid fa-file-video text-danger me-1"></i>Xem Video</c:when>
                                                            <c:otherwise><i class="fa-solid fa-image text-primary me-1"></i>Xem Ảnh</c:otherwise>
                                                        </c:choose>
                                                    </button>

                                                    <div class="modal fade text-start" id="mediaModal${r.reportID}" tabindex="-1">
                                                        <div class="modal-dialog modal-dialog-centered modal-lg">
                                                            <div class="modal-content" style="border-radius: 16px;">
                                                                <div class="modal-header border-bottom-0">
                                                                    <h6 class="modal-title fw-bold text-dark">
                                                                        <i class="fa-solid fa-file-shield text-primary me-2"></i>Bằng chứng vi phạm #${r.reportID}
                                                                    </h6>
                                                                    <button type="button" class="btn-close" data-bs-dismiss="modal"></button>
                                                                </div>
                                                                <div class="modal-body text-center pt-0 pb-4">
                                                                    <div class="bg-dark rounded-3 shadow-sm d-flex align-items-center justify-content-center overflow-hidden" style="min-height: 300px;">
                                                                        <c:choose>
                                                                            <c:when test="${isVideo}">
                                                                                <video controls class="w-100" style="max-height: 500px;">
                                                                                    <source src="${r.imageUrl}" type="video/mp4">
                                                                                    Trình duyệt của bạn không hỗ trợ phát video.
                                                                                </video>
                                                                            </c:when>
                                                                            <c:otherwise>
                                                                                <img src="${r.imageUrl}" class="img-fluid" alt="Bằng chứng" style="max-height: 500px;">
                                                                            </c:otherwise>
                                                                        </c:choose>
                                                                    </div>
                                                                    <div class="mt-3 text-start bg-light p-3 rounded-3 border">
                                                                        <div class="row">
                                                                            <div class="col-6">
                                                                                <small class="text-muted d-block">Biển số phương tiện:</small>
                                                                                <strong class="text-dark fs-5">${r.plateNumber}</strong>
                                                                            </div>
                                                                            <div class="col-6">
                                                                                <small class="text-muted d-block">Lỗi báo cáo:</small>
                                                                                <strong class="text-danger">${r.violationType}</strong>
                                                                            </div>
                                                                        </div>
                                                                    </div>
                                                                </div>
                                                            </div>
                                                        </div>
                                                    </div>
                                                </c:when>
                                                <c:otherwise>
                                                    <span class="text-muted small"><i class="fa-solid fa-camera-slash me-1"></i>Không có</span>
                                                </c:otherwise>
                                            </c:choose>
                                        </td>
                                        <td><small class="text-muted">${r.reportDate}</small></td>
                                        <td>
                                            <form action="police-manage" method="post" class="mb-2">
                                                <input type="hidden" name="reportId" value="${r.reportID}">
                                                <input type="hidden" name="plateNumber" value="${r.plateNumber}">
                                                <input type="hidden" name="reporterId" value="${r.reporterID}">
                                                <div class="input-group input-group-sm">
                                                    <input type="number" name="fineAmount" class="form-control" placeholder="Mức phạt (VNĐ)" required>
                                                    <button type="submit" name="status" value="Approved" class="btn btn-success fw-bold"><i class="fa-solid fa-check"></i> Duyệt</button>
                                                </div>
                                            </form>
                                            <form action="police-manage" method="post">
                                                <input type="hidden" name="reportId" value="${r.reportID}">
                                                <input type="hidden" name="plateNumber" value="${r.plateNumber}">
                                                <input type="hidden" name="reporterId" value="${r.reporterID}">
                                                <button type="submit" name="status" value="Rejected" class="btn btn-outline-danger btn-sm w-100"><i class="fa-solid fa-xmark me-1"></i>Từ chối đơn</button>
                                            </form>
                                        </td>
                                    </tr>
                                </c:forEach>
                                <c:if test="${empty reports}">
                                    <tr id="emptyPoliceRow">
                                        <td colspan="7" class="py-4 text-center text-muted">Không có phản ánh nào đang chờ duyệt.</td>
                                    </tr>
                                </c:if>
                            </tbody>
                        </table>
                    </div>
                </div>
            </div>

            <h5 class="fw-bold text-dark mb-3"><i class="fa-solid fa-clock-rotate-left text-secondary me-2"></i>Lịch sử đơn đã xử lý</h5>
            <div class="card glass-card opacity-75">
                <div class="card-body p-0">
                    <div class="table-responsive">
                        <table class="table table-hover mb-0 align-middle text-center text-sm">
                            <thead>
                                <tr>
                                    <th>Mã Đơn</th>
                                    <th>Biển số xe</th>
                                    <th>Loại vi phạm</th>
                                    <th>Ngày xử lý</th>
                                    <th>Trạng thái</th>
                                </tr>
                            </thead>
                            <tbody>
                                <c:forEach items="${processedReports}" var="pr">
                                    <tr>
                                        <td class="text-muted fw-bold">#${pr.reportID}</td>
                                        <td><strong>${pr.plateNumber}</strong></td>
                                        <td>${pr.violationType}</td>
                                        <td><small class="text-muted">${pr.reportDate}</small></td>
                                        <td>
                                            <c:choose>
                                                <c:when test="${pr.status == 'Approved'}"><span class="badge bg-success rounded-pill fw-normal">Đã lập biên bản</span></c:when>
                                                <c:otherwise><span class="badge bg-danger rounded-pill fw-normal">Đã từ chối</span></c:otherwise>
                                            </c:choose>
                                        </td>
                                    </tr>
                                </c:forEach>
                            </tbody>
                        </table>
                    </div>
                </div>
            </div>

        </div>

        <script>
            function filterPoliceTable() {
                let inputPlate = document.getElementById("filterPolicePlate").value.toUpperCase();
                let inputViolation = document.getElementById("filterViolation").value.toUpperCase();
                let table = document.getElementById("policeTable");
                let tr = table.getElementsByTagName("tr");
                for (let i = 1; i < tr.length; i++) {
                    if (tr[i].id === "emptyPoliceRow")
                        continue;
                    let tdPlate = tr[i].getElementsByTagName("td")[1];
                    let tdViolation = tr[i].getElementsByTagName("td")[2];

                    if (tdPlate && tdViolation) {
                        let txtPlate = tdPlate.textContent || tdPlate.innerText;
                        let txtViolation = tdViolation.textContent || tdViolation.innerText;

                        if (txtPlate.toUpperCase().indexOf(inputPlate) > -1 &&
                                (inputViolation === "TẤT CẢ LỖI VI PHẠM" || inputViolation === "" || txtViolation.toUpperCase().indexOf(inputViolation) > -1)) {
                            tr[i].style.display = "";
                        } else {
                            tr[i].style.display = "none";
                        }
                    }
                }
            }
            function resetPoliceFilter() {
                document.getElementById("filterPolicePlate").value = "";
                document.getElementById("filterViolation").value = "";
                filterPoliceTable();
            }
        </script>
    </body>
</html>