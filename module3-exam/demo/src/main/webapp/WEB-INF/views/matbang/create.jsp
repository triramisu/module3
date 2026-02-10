<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!DOCTYPE html>
<html lang="vi">
<head>
    <title>Thêm Mới Mặt Bằng</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
    <style>
        body { background-color: #f8f9fc; }
        .card { border: none; border-radius: 15px; box-shadow: 0 0.5rem 1rem rgba(0, 0, 0, 0.15); }
        .card-header { background: linear-gradient(45deg, #4e73df, #224abe); color: white; border-radius: 15px 15px 0 0 !important; }
        .form-label { font-weight: 600; color: #5a5c69; }
        .required::after { content: " *"; color: #e74a3b; }
        .text-error { color: #e74a3b; font-size: 0.85rem; margin-top: 5px; font-style: italic; }
        .input-group-text { background-color: #eaecf4; border: 1px solid #d1d3e2; }
        .form-control:focus { box-shadow: 0 0 0 0.2rem rgba(78, 115, 223, 0.25); border-color: #bac8f3; }
    </style>
</head>
<body>

<div class="container mt-5 mb-5">
    <div class="row justify-content-center">
        <div class="col-lg-8">
            <div class="card">
                <div class="card-header py-4 text-center">
                    <h4 class="m-0"><i class="fas fa-file-contract me-2"></i> THÊM MỚI MẶT BẰNG</h4>
                </div>
                <div class="card-body p-5">

                    <form action="${pageContext.request.contextPath}/matbang" method="post">
                        <input type="hidden" name="action" value="create">

                        <div class="mb-4">
                            <label class="form-label required">Mã mặt bằng (XXX-XX-XX)</label>
                            <div class="input-group">
                                <span class="input-group-text"><i class="fas fa-barcode"></i></span>
                                <input type="text" name="maMatBang" class="form-control ${not empty errors.maMatBang ? 'is-invalid' : ''}"
                                       value="${matBang.maMatBang}" placeholder="Ví dụ: MGL-01-23">
                            </div>
                            <c:if test="${not empty errors.maMatBang}">
                                <div class="text-error"><i class="fas fa-exclamation-circle"></i> ${errors.maMatBang}</div>
                            </c:if>
                        </div>

                        <div class="row">
                            <div class="col-md-6 mb-4">
                                <label class="form-label required">Diện tích (m²)</label>
                                <div class="input-group">
                                    <span class="input-group-text"><i class="fas fa-ruler-combined"></i></span>
                                    <input type="number" step="0.1" name="dienTich" class="form-control ${not empty errors.dienTich ? 'is-invalid' : ''}"
                                           value="${matBang.dienTich}">
                                </div>
                                <c:if test="${not empty errors.dienTich}">
                                    <div class="text-error">${errors.dienTich}</div>
                                </c:if>
                            </div>
                            <div class="col-md-6 mb-4">
                                <label class="form-label required">Giá thuê (VNĐ)</label>
                                <div class="input-group">
                                    <span class="input-group-text"><i class="fas fa-dollar-sign"></i></span>
                                    <input type="number" name="giaTien" class="form-control ${not empty errors.giaTien ? 'is-invalid' : ''}"
                                           value="${matBang.giaTien}">
                                </div>
                                <c:if test="${not empty errors.giaTien}">
                                    <div class="text-error">${errors.giaTien}</div>
                                </c:if>
                            </div>
                        </div>

                        <div class="row">
                            <div class="col-md-6 mb-4">
                                <label class="form-label required">Trạng thái</label>
                                <div class="input-group">
                                    <span class="input-group-text"><i class="fas fa-info-circle"></i></span>
                                    <select name="trangThai" class="form-select">
                                        <option value="Trống" ${matBang.trangThai == 'Trống' ? 'selected' : ''}>Trống</option>
                                        <option value="Hạ tầng" ${matBang.trangThai == 'Hạ tầng' ? 'selected' : ''}>Hạ tầng</option>
                                        <option value="Đầy đủ" ${matBang.trangThai == 'Đầy đủ' ? 'selected' : ''}>Đầy đủ</option>
                                    </select>
                                </div>
                            </div>
                            <div class="col-md-6 mb-4">
                                <label class="form-label required">Tầng (1-15)</label>
                                <div class="input-group">
                                    <span class="input-group-text"><i class="fas fa-layer-group"></i></span>
                                    <select name="tang" class="form-select">
                                        <c:forEach begin="1" end="15" var="i">
                                            <option value="${i}" ${matBang.tang == i ? 'selected' : ''}>Tầng ${i}</option>
                                        </c:forEach>
                                    </select>
                                </div>
                                <c:if test="${not empty errors.tang}"><div class="text-error">${errors.tang}</div></c:if>
                            </div>
                        </div>

                        <div class="mb-4">
                            <label class="form-label required d-block">Loại văn phòng</label>
                            <div class="d-flex gap-4 p-2 border rounded bg-white">
                                <div class="form-check">
                                    <input class="form-check-input" type="radio" name="loaiMatBang" id="loai1" value="Văn phòng trọn gói"
                                    ${empty matBang.loaiMatBang || matBang.loaiMatBang == 'Văn phòng trọn gói' ? 'checked' : ''}>
                                    <label class="form-check-label" for="loai1">Văn phòng trọn gói</label>
                                </div>
                                <div class="form-check">
                                    <input class="form-check-input" type="radio" name="loaiMatBang" id="loai2" value="Văn phòng chia sẻ"
                                    ${matBang.loaiMatBang == 'Văn phòng chia sẻ' ? 'checked' : ''}>
                                    <label class="form-check-label" for="loai2">Văn phòng chia sẻ</label>
                                </div>
                            </div>
                        </div>

                        <div class="mb-4">
                            <label class="form-label">Mô tả chi tiết</label>
                            <textarea name="moTa" class="form-control" rows="3" placeholder="Nhập mô tả thêm...">${matBang.moTa}</textarea>
                        </div>

                        <div class="row">
                            <div class="col-md-6 mb-4">
                                <label class="form-label required">Ngày bắt đầu</label>
                                <input type="date" name="ngayBatDau" class="form-control" value="${matBang.ngayBatDau}">
                            </div>
                            <div class="col-md-6 mb-4">
                                <label class="form-label required">Ngày kết thúc</label>
                                <input type="date" name="ngayKetThuc" class="form-control ${not empty errors.ngayKetThuc ? 'is-invalid' : ''}"
                                       value="${matBang.ngayKetThuc}">
                                <c:if test="${not empty errors.ngayKetThuc}">
                                    <div class="text-error">${errors.ngayKetThuc}</div>
                                </c:if>
                            </div>
                        </div>

                        <div class="d-grid gap-2 d-md-flex justify-content-md-center mt-4">
                            <button type="submit" class="btn btn-primary px-5 py-2 fw-bold shadow">
                                <i class="fas fa-save me-2"></i> LƯU THÔNG TIN
                            </button>
                            <a href="${pageContext.request.contextPath}/matbang" class="btn btn-secondary px-5 py-2 fw-bold shadow">
                                <i class="fas fa-times me-2"></i> HỦY BỎ
                            </a>
                        </div>
                    </form>

                </div>
            </div>
        </div>
    </div>
</div>

</body>
</html>