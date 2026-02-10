<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!DOCTYPE html>
<html lang="vi">
<head>
    <title>Quản Lý Mặt Bằng</title>
    <meta charset="utf-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">

    <style>
        body { background-color: #f8f9fc; font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif; }
        .card { border: none; border-radius: 10px; box-shadow: 0 0.15rem 1.75rem 0 rgba(58, 59, 69, 0.15); }
        .card-header { background-color: #4e73df; color: white; border-radius: 10px 10px 0 0 !important; font-weight: bold; }
        .btn-primary { background-color: #4e73df; border-color: #4e73df; }
        .btn-primary:hover { background-color: #2e59d9; border-color: #2653d4; }
        .table-hover tbody tr:hover { background-color: #f1f1f1; transition: 0.3s; }
        .status-badge { font-size: 0.9em; padding: 5px 10px; border-radius: 20px; }
        .status-trong { background-color: #1cc88a; color: white; } /* Xanh lá */
        .status-ha-tang { background-color: #f6c23e; color: black; } /* Vàng */
        .status-day-du { background-color: #36b9cc; color: white; } /* Xanh dương */
    </style>
</head>
<body>

<nav class="navbar navbar-expand navbar-dark bg-dark topbar mb-4 static-top shadow px-4">
    <a class="navbar-brand" href="#"><i class="fa-solid fa-building me-2"></i> ADMIN</a>
</nav>

<div class="container-fluid px-4">

    <div class="card mb-4">
        <div class="card-header py-3 d-flex justify-content-between align-items-center">
            <span><i class="fas fa-filter me-2"></i> Bộ Lọc Tìm Kiếm</span>
        </div>
        <div class="card-body">
            <form action="${pageContext.request.contextPath}/matbang" method="get">
                <input type="hidden" name="action" value="search">
                <div class="row g-3">
                    <div class="col-md-3">
                        <label class="form-label fw-bold text-secondary">Loại mặt bằng</label>
                        <div class="input-group">
                            <span class="input-group-text"><i class="fas fa-layer-group"></i></span>
                            <select name="loaiMatBang" class="form-select">
                                <option value="">-- Tất cả --</option>
                                <option value="Văn phòng chia sẻ" ${param.loaiMatBang == 'Văn phòng chia sẻ' ? 'selected' : ''}>Văn phòng chia sẻ</option>
                                <option value="Văn phòng trọn gói" ${param.loaiMatBang == 'Văn phòng trọn gói' ? 'selected' : ''}>Văn phòng trọn gói</option>
                            </select>
                        </div>
                    </div>
                    <div class="col-md-3">
                        <label class="form-label fw-bold text-secondary">Giá thuê (Tối đa)</label>
                        <div class="input-group">
                            <span class="input-group-text"><i class="fas fa-tag"></i></span>
                            <input type="number" name="giaTien" class="form-control" value="${param.giaTien}" placeholder="Nhập giá...">
                        </div>
                    </div>
                    <div class="col-md-3">
                        <label class="form-label fw-bold text-secondary">Tầng</label>
                        <div class="input-group">
                            <span class="input-group-text"><i class="fas fa-elevator"></i></span>
                            <input type="number" name="tang" class="form-control" value="${param.tang}" placeholder="Nhập tầng...">
                        </div>
                    </div>
                    <div class="col-md-3 d-flex align-items-end">
                        <button class="btn btn-primary w-100 fw-bold"><i class="fas fa-search me-2"></i> Tìm kiếm</button>
                    </div>
                </div>
            </form>
        </div>
    </div>

    <div class="card shadow mb-4">
        <div class="card-header py-3 d-flex justify-content-between align-items-center">
            <span class="m-0 font-weight-bold">Danh Sách Mặt Bằng</span>
            <a href="${pageContext.request.contextPath}/matbang?action=create" class="btn btn-success btn-sm fw-bold shadow-sm">
                <i class="fas fa-plus me-1"></i> Thêm Mới
            </a>
        </div>
        <div class="card-body">
            <div class="table-responsive">
                <table class="table table-bordered table-hover align-middle" width="100%" cellspacing="0">
                    <thead class="table-dark text-center">
                    <tr>
                        <th>Mã MB</th>
                        <th>Diện tích</th>
                        <th>Trạng thái</th>
                        <th>Tầng</th>
                        <th>Loại VP</th>
                        <th>Giá thuê (VNĐ)</th>
                        <th>Ngày BĐ</th>
                        <th>Ngày KT</th>
                        <th>Hành động</th>
                    </tr>
                    </thead>
                    <tbody>
                    <c:forEach var="mb" items="${danhSach}">
                        <tr>
                            <td class="fw-bold text-primary text-center">${mb.maMatBang}</td>
                            <td class="text-end">${mb.dienTich} m²</td>
                            <td class="text-center">
                                <c:choose>
                                    <c:when test="${mb.trangThai == 'Trống'}">
                                        <span class="badge status-trong">Trống</span>
                                    </c:when>
                                    <c:when test="${mb.trangThai == 'Hạ tầng'}">
                                        <span class="badge status-ha-tang">Hạ tầng</span>
                                    </c:when>
                                    <c:otherwise>
                                        <span class="badge status-day-du">Đầy đủ</span>
                                    </c:otherwise>
                                </c:choose>
                            </td>
                            <td class="text-center">${mb.tang}</td>
                            <td>${mb.loaiMatBang}</td>
                            <td class="text-end fw-bold text-success">${mb.giaTien}</td>
                            <td class="text-center small">${mb.ngayBatDau}</td>
                            <td class="text-center small">${mb.ngayKetThuc}</td>
                            <td class="text-center">
                                <button type="button" class="btn btn-outline-danger btn-sm"
                                        onclick="confirmDelete('${mb.maMatBang}')" title="Xóa">
                                    <i class="fas fa-trash-alt"></i>
                                </button>
                            </td>
                        </tr>
                    </c:forEach>
                    <c:if test="${empty danhSach}">
                        <tr>
                            <td colspan="9" class="text-center text-muted py-5">
                                <i class="fas fa-folder-open fa-3x mb-3"></i><br>
                                Không tìm thấy dữ liệu nào.
                            </td>
                        </tr>
                    </c:if>
                    </tbody>
                </table>
            </div>
        </div>
    </div>
</div>

<form id="deleteForm" method="POST" action="">
    <input type="hidden" name="action" value="delete">
    <input type="hidden" name="id" id="deleteId">
</form>

<script>
    function confirmDelete(id) {
        if(confirm("Bạn có chắc chắn muốn xóa mặt bằng mã: " + id + " không?")) {
            let form = document.getElementById("deleteForm");
            form.action = "${pageContext.request.contextPath}/matbang?action=delete&id=" + id;
            form.submit();
        }
    }
</script>
<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
</html>