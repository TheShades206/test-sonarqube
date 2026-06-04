<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="fmt" uri="jakarta.tags.fmt" %>
<%@ page contentType="text/html" pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="UTF-8">
    <title>Tra cứu vi phạm</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
    <style>
        body { background-color: #f4f7f6; }
        .glass-card {
            background: #ffffff;
            border-radius: 16px;
            border: none;
            box-shadow: 0 8px 30px rgba(0, 0, 0, 0.04);
        }
        .search-input { border-radius: 10px 0 0 10px; border: 1px solid #e0e0e0; border-right: none; }
        .search-btn { border-radius: 0 10px 10px 0; }
        .search-input:focus { box-shadow: none; border-color: #198754; }
    </style>
</head>
<body>
    <nav class="navbar navbar-expand-lg navbar-dark bg-success mb-5 shadow-sm">
        <div class="container-fluid px-4">
            <a class="navbar-brand fw-bold" href="home"><i class="fa-solid fa-shield-halved me-2"></i>Cổng Giao Thông</a>
            <a href="home" class="btn btn-outline-light btn-sm rounded-pill px-3"><i class="fa-solid fa-house me-1"></i>Trang chủ</a>
        </div>
    </nav>

    <div class="container pb-5">
        <div class="row justify-content-center">
            <div class="col-md-9">
                <div class="card glass-card mb-4 p-2">
                    <div class="card-body text-center">
                        <div class="mb-3 text-success" style="font-size: 2.5rem;"><i class="fa-solid fa-magnifying-glass-chart"></i></div>
                        <h4 class="mb-4 fw-bold text-dark">Tra cứu phạt nguội</h4>
                        <form action="violation-search" method="get" class="d-flex justify-content-center px-md-5">
                            <input type="text" name="plate" class="form-control search-input form-control-lg" value="${searchedPlate}" placeholder="Nhập biển số xe (VD: 30A-999.99)" required>
                            <button type="submit" class="btn btn-success search-btn px-4"><i class="fa-solid fa-magnifying-glass me-2"></i>Tra cứu</button>
                        </form>
                    </div>
                </div>

                <c:if test="${searchedPlate != null}">
                    <div class="card glass-card overflow-hidden">
                        <div class="card-header bg-white fw-bold py-3 border-bottom-0">
                            Kết quả cho phương tiện: <span class="text-danger fs-5 ms-1">${searchedPlate}</span>
                        </div>
                        <div class="card-body p-0">
                            <c:if test="${empty violations}">
                                <div class="p-5 text-center text-success">
                                    <i class="fa-regular fa-face-smile-wink fs-1 mb-3"></i>
                                    <h5 class="fw-bold">Tuyệt vời!</h5>
                                    <p class="mb-0 text-muted">Phương tiện này không có lỗi vi phạm nào chưa xử lý.</p>
                                </div>
                            </c:if>
                            
                            <c:if test="${not empty violations}">
                                <div class="table-responsive">
                                    <table class="table table-hover mb-0 align-middle text-center">
                                        <thead class="table-light text-muted small">
                                            <tr>
                                                <th>Mã biên bản</th>
                                                <th>Thông tin lỗi</th>
                                                <th>Tiền phạt</th>
                                                <th>Trạng thái</th>
                                                <th style="width: 200px;">Thao tác</th>
                                            </tr>
                                        </thead>
                                        <tbody>
                                            <c:forEach items="${violations}" var="v">
                                                <tr>
                                                    <td class="text-muted fw-bold">#${v.violationID}</td>
                                                    <td class="text-start">
                                                        <strong class="text-primary">${v.violationType}</strong><br>
                                                        <small class="text-muted"><i class="fa-solid fa-location-dot me-1"></i>${v.location}</small><br>
                                                        <small class="text-muted"><i class="fa-regular fa-clock me-1"></i>${v.fineDate}</small>
                                                    </td>
                                                    <td class="text-danger fw-bold fs-6"><fmt:formatNumber value="${v.fineAmount}" pattern="#,###"/> đ</td>
                                                    <td>
                                                        <c:choose>
                                                            <c:when test="${v.paidStatus}">
                                                                <span class="badge bg-success rounded-pill px-3 py-2"><i class="fa-solid fa-check me-1"></i>Đã nộp</span>
                                                            </c:when>
                                                            <c:otherwise>
                                                                <span class="badge bg-warning text-dark rounded-pill px-3 py-2"><i class="fa-solid fa-clock me-1"></i>Chưa nộp</span>
                                                            </c:otherwise>
                                                        </c:choose>
                                                    </td>
                                                    <td>
                                                        <div class="d-flex flex-column gap-2 justify-content-center">
                                                            <button type="button" class="btn btn-outline-secondary btn-sm rounded-pill" data-bs-toggle="modal" data-bs-target="#evidenceModal${v.violationID}">
                                                                <i class="fa-solid fa-eye me-1"></i>Bằng chứng
                                                            </button>

                                                            <c:if test="${not v.paidStatus}">
                                                                <form action="violation-search" method="post" class="m-0">
                                                                    <input type="hidden" name="action" value="pay">
                                                                    <input type="hidden" name="violationId" value="${v.violationID}">
                                                                    <input type="hidden" name="plateNumber" value="${v.plateNumber}">
                                                                    <input type="hidden" name="fineAmount" value="${v.fineAmount}">
                                                                    <button type="submit" class="btn btn-primary btn-sm rounded-pill w-100"><i class="fa-solid fa-wallet me-1"></i>Nộp phạt</button>
                                                                </form>
                                                            </c:if>

                                                            <c:if test="${v.paidStatus}">
                                                                <span class="text-muted small"><i class="fa-solid fa-file-invoice me-1"></i>Hoàn tất</span>
                                                            </c:if>
                                                        </div>

                                                        <div class="modal fade text-start" id="evidenceModal${v.violationID}" tabindex="-1">
                                                            <div class="modal-dialog modal-dialog-centered">
                                                                <div class="modal-content" style="border-radius: 16px;">
                                                                    <div class="modal-header border-bottom-0">
                                                                        <h6 class="modal-title fw-bold text-dark"><i class="fa-solid fa-image text-primary me-2"></i>Chi tiết vi phạm #${v.violationID}</h6>
                                                                        <button type="button" class="btn-close" data-bs-dismiss="modal"></button>
                                                                    </div>
                                                                    <div class="modal-body pt-0 text-center">
                                                                        <c:if test="${not empty v.imageUrl}">
                                                                            <img src="${v.imageUrl}" class="img-fluid rounded-3 mb-3 shadow-sm" alt="Bằng chứng vi phạm" style="max-height: 300px;">
                                                                        </c:if>
                                                                        <c:if test="${empty v.imageUrl}">
                                                                            <div class="p-4 bg-light rounded-3 text-muted mb-3"><i class="fa-solid fa-camera-slash fa-2x mb-2"></i><br>Không có hình ảnh</div>
                                                                        </c:if>
                                                                        <div class="text-start bg-light p-3 rounded-3">
                                                                            <p class="mb-1"><small class="text-muted">Biển số:</small> <strong>${v.plateNumber}</strong></p>
                                                                            <p class="mb-1"><small class="text-muted">Lỗi:</small> <strong>${v.violationType}</strong></p>
                                                                            <p class="mb-0"><small class="text-muted">Ghi nhận lúc:</small> <strong>${v.fineDate}</strong></p>
                                                                        </div>
                                                                    </div>
                                                                </div>
                                                            </div>
                                                        </div>

                                                    </td>
                                                </tr>
                                            </c:forEach>
                                        </tbody>
                                    </table>
                                </div>
                            </c:if>
                        </div>
                    </div>
                </c:if>
            </div>
        </div>
    </div>
</body>
</html>