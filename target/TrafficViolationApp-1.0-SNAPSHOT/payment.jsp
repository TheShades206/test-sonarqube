<%@ page contentType="text/html" pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html lang="vi">
    <head>
        <meta charset="UTF-8">
        <title>Cổng Thanh Toán Trực Tuyến</title>
        <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
        <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
        <style>
            body {
                background-color: #f0f2f5;
                font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
            }
            .payment-card {
                border-radius: 20px;
                border: none;
                box-shadow: 0 10px 30px rgba(0,0,0,0.05);
            }
            .qr-box {
                background: #fff;
                padding: 20px;
                border-radius: 15px;
                border: 2px dashed #0d6efd;
                display: inline-block;
            }
        </style>
    </head>
    <body class="d-flex align-items-center min-vh-100">
        <div class="container">
            <div class="row justify-content-center">
                <div class="col-md-6 col-lg-5">
                    <div class="card payment-card overflow-hidden">
                        <div class="bg-primary text-white text-center p-4">
                            <i class="fa-solid fa-building-columns fa-3x mb-2"></i>
                            <h4 class="fw-bold mb-0">Thanh Toán Vi Phạm</h4>
                            <small class="opacity-75">Cổng thanh toán an toàn</small>
                        </div>

                        <div class="card-body p-4 text-center">
                            <h5 class="text-muted mb-3">Mã biên bản: <strong>#${violationId}</strong></h5>

                            <div class="qr-box mb-4">
                                <img src="https://api.qrserver.com/v1/create-qr-code/?size=150x150&data=ThanhToanPhatNguoi_${violationId}" alt="QR Code">
                                <p class="text-primary fw-bold mt-2 mb-0 small"><i class="fa-solid fa-qrcode me-1"></i>Quét để thanh toán</p>
                            </div>

                            <div class="bg-light p-3 rounded-3 mb-4 text-start">
                                <div class="d-flex justify-content-between mb-2 border-bottom pb-2">
                                    <span class="text-muted">Biển số xe:</span>
                                    <span class="fw-bold">${plateNumber}</span>
                                </div>
                                <div class="d-flex justify-content-between">
                                    <span class="text-muted">Số tiền cần nộp:</span>
                                    <span class="fw-bold text-danger fs-5">${fineAmount} VNĐ</span>
                                </div>
                            </div>

                            <form action="violation-search" method="post">
                                <input type="hidden" name="action" value="confirmPay">
                                <input type="hidden" name="violationId" value="${violationId}">
                                <input type="hidden" name="plateNumber" value="${plateNumber}">
                                <button type="submit" class="btn btn-primary w-100 py-3 fw-bold rounded-pill">
                                    Xác nhận đã chuyển khoản
                                </button>
                            </form>

                            <div class="mt-3">
                                <a href="violation-search?plate=${plateNumber}" class="text-decoration-none text-muted small">
                                    <i class="fa-solid fa-arrow-left me-1"></i>Quay lại, tôi chưa muốn nộp
                                </a>
                            </div>
                        </div>
                    </div>
                </div>
            </div>
        </div>
    </body>
</html>