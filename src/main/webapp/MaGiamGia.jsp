<%@ page contentType="text/html;charset=UTF-8" language="java" %> <%-- Khai báo encoding UTF-8 để hiển thị tiếng Việt chuẩn --%>
<%@ taglib prefix="c" uri="jakarta.tags.core" %> <%-- Thư viện JSTL Core cho rẽ nhánh, lặp dữ liệu --%>
<%@ taglib prefix="fn" uri="jakarta.tags.functions" %> <%-- Thư viện JSTL Functions cho xử lý chuỗi, escape XML --%>
<%@ include file="slidebar.jspf" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Quản Lý Mã Giảm Giá - AH9 Shoes</title>
    <style>
        *, *::before, *::after { box-sizing: border-box; } /* Tính cả padding và border vào width/height */
        body {
            font-family: Arial, sans-serif;
            margin: 0;
            background-color: #f4f8f7; /* Màu nền chính của hệ thống */
            color: #102a27; /* Màu chữ đậm chủ đạo */
            display: flex; /* Bố cục ngang gồm sidebar bên trái và nội dung bên phải */
            min-height: 100vh;
        }
        .main-wrapper {
            flex: 1;
            display: flex;
            flex-direction: column;
            min-width: 0;
        }
        .topbar {
            background-color: #ffffff;
            padding: 14px 28px;
            border-bottom: 1px solid #d5e5e2;
            display: flex;
            justify-content: space-between;
            align-items: center;
        }
        .topbar h2 {
            margin: 0;
            font-size: 18px;
            color: #115E59;
        }
        .container {
            max-width: 1240px;
            width: 100%;
            margin: 24px auto;
            padding: 0 24px;
        }
        .card-box {
            background: #ffffff;
            border-radius: 12px;
            padding: 20px;
            box-shadow: 0 4px 14px rgba(17, 94, 89, 0.06);
            border: 1px solid #dcebe8;
            margin-bottom: 20px;
        }
        .card-box h3 {
            margin: 0;
            font-size: 16px;
            color: #115E59;
        }
        .form-grid {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(210px, 1fr)); /* Chia lưới tự động theo chiều rộng */
            gap: 12px;
            margin-bottom: 16px;
        }
        .form-group label {
            display: block;
            font-size: 13px;
            font-weight: 600;
            margin-bottom: 6px;
            color: #264642;
        }
        .form-group input, .form-group select {
            width: 100%;
            padding: 9px 12px;
            border: 1px solid #b8d4cf;
            border-radius: 8px;
            font-size: 14px;
            color: #102a27;
            background: #ffffff;
        }
        .form-group input:focus, .form-group select:focus {
            outline: none;
            border-color: #0F766E;
        }
        .toolbar {
            display: flex;
            justify-content: space-between;
            align-items: center;
            gap: 12px;
            flex-wrap: wrap;
        }
        .toolbar input {
            padding: 9px 12px;
            border: 1px solid #b8d4cf;
            border-radius: 8px;
            font-size: 14px;
            min-width: 240px;
            color: #102a27;
            background: #ffffff;
        }
        .toolbar input:focus {
            outline: none;
            border-color: #0F766E;
        }
        .btn-primary {
            padding: 9px 16px;
            background-color: #0F766E; /* Nút hành động chính */
            color: #ffffff;
            border: none;
            border-radius: 8px;
            cursor: pointer;
            font-weight: bold;
            font-size: 14px;
            text-decoration: none;
            display: inline-block;
        }
        .btn-primary:hover {
            background-color: #115E59;
        }
        .btn-secondary {
            padding: 9px 14px;
            background-color: #e6f2ef;
            color: #115E59;
            border: 1px solid #b8d4cf;
            border-radius: 8px;
            cursor: pointer;
            font-weight: bold;
            font-size: 14px;
            text-decoration: none;
            display: inline-block;
        }
        .btn-secondary:hover {
            background-color: #d2eae4;
        }
        .btn-action {
            padding: 6px 10px;
            border-radius: 6px;
            font-size: 12px;
            font-weight: bold;
            text-decoration: none;
            display: inline-block;
            background-color: #ccfbf1;
            color: #115E59;
            border: none;
            cursor: pointer;
        }
        .btn-action:hover {
            background-color: #99f6e4;
        }
        .table-wrap {
            overflow-x: auto; /* Cuộn ngang bảng trên màn hình nhỏ */
        }
        table {
            width: 100%;
            border-collapse: collapse;
            font-size: 14px;
        }
        th, td {
            padding: 11px 12px;
            text-align: left;
            border-bottom: 1px solid #dcebe8;
            white-space: nowrap;
        }
        thead th {
            background-color: #115E59;
            color: #ffffff;
            font-weight: 600;
        }
        tbody tr:hover {
            background-color: #f4faf8;
        }
        .empty-row {
            text-align: center;
            color: #52736f;
            padding: 28px !important;
        }
        .modal-backdrop {
            display: none; /* Mặc định ẩn pop-up */
            position: fixed;
            inset: 0;
            background: rgba(16, 42, 39, 0.55); /* Nền mờ tối phủ toàn màn hình */
            z-index: 1000;
            align-items: center;
            justify-content: center;
            padding: 16px;
        }
        .modal-backdrop.is-open {
            display: flex; /* Hiện pop-up khi có class is-open */
        }
        .modal-dialog {
            background: #ffffff;
            border-radius: 12px;
            width: 100%;
            max-width: 760px;
            max-height: 90vh;
            overflow-y: auto;
            box-shadow: 0 20px 45px rgba(17, 94, 89, 0.25);
            border: 1px solid #dcebe8;
        }
        .modal-header {
            padding: 16px 20px;
            border-bottom: 1px solid #dcebe8;
            display: flex;
            justify-content: space-between;
            align-items: center;
        }
        .modal-header h3 {
            margin: 0;
            font-size: 16px;
            color: #115E59;
        }
        .modal-close {
            background: transparent;
            border: none;
            font-size: 22px;
            line-height: 1;
            color: #52736f;
            cursor: pointer;
            padding: 2px 6px;
        }
        .modal-close:hover {
            color: #102a27;
        }
        .modal-body {
            padding: 20px;
        }
        .modal-footer {
            display: flex;
            justify-content: flex-end;
            gap: 10px;
            padding-top: 10px;
            border-top: 1px solid #dcebe8;
        }
    </style>
</head>
<body>

<%-- Chuẩn hóa chữ thường chức vụ từ session để kiểm tra quyền Quản lý --%>
<c:set var="chucVu" value="${fn:toLowerCase(sessionScope.userLogin.tenChucVu)}" />
<c:set var="isQuanLy" value="${fn:contains(chucVu, 'quản lý') or fn:contains(chucVu, 'quan ly') or fn:contains(chucVu, 'admin')}" />
<div class="main-wrapper">
    <div class="topbar">
        <h2>Quản Lý Mã Giảm Giá</h2>
        <div><strong>Tổng mã giảm giá:</strong> ${not empty ListMaGiamGia ? ListMaGiamGia.size() : 0}</div> <%-- Đếm tổng số bản ghi trên danh sách --%>
    </div>

    <div class="container">
        <div class="card-box">
            <div class="toolbar" style="margin-bottom: 14px;">
                <h3>Danh Sách Mã Giảm Giá</h3>
                <div style="display:flex; gap:8px; flex-wrap:wrap; align-items:center;">
                    <%-- Form tìm kiếm gửi GET về MaGiamGiaServlet --%>
                    <form action="${pageContext.request.contextPath}/MaGiamGia" method="GET" style="display:flex; gap:8px; flex-wrap:wrap; margin:0;">
                        <input type="text" name="keyword" value="${param.keyword}" placeholder="Tìm mã code hoặc tên...">
                        <button type="submit" class="btn-primary">Tìm kiếm</button>
                    </form>
                    <%-- Nút mở pop-up ở chế độ Thêm mới --%>
                    <button type="button" class="btn-primary" onclick="openMaGiamGiaAddModal()">+ Thêm mã giảm giá</button>
                </div>
            </div>

            <div class="table-wrap">
                <table>
                    <thead>
                    <tr>
                        <th>Mã giảm giá</th>
                        <th>Mã code</th>
                        <th>Tên mã giảm giá</th>
                        <th>Phần trăm giảm</th>
                        <th>Ngày bắt đầu</th>
                        <th>Ngày kết thúc</th>
                        <th>Số lượng còn</th> <%-- Đổi tên cột thành Số lượng còn --%>
                        <th>Trạng thái</th>
                        <th>Điều kiện</th>
                        <th>Thao tác</th>
                    </tr>
                    </thead>
                    <tbody>
                    <c:choose>
                        <c:when test="${not empty ListMaGiamGia}"> <%-- Lặp qua danh sách mã giảm giá từ Servlet --%>
                            <c:forEach items="${ListMaGiamGia}" var="maGiamGia">
                                <tr>
                                    <td>${maGiamGia.maMGG}</td>
                                    <td>${maGiamGia.maCode}</td>
                                    <td>${maGiamGia.tenMGG}</td>
                                    <td>${maGiamGia.phanTramGiam}%</td>
                                    <td>${maGiamGia.ngayBatDau}</td>
                                    <td>${maGiamGia.ngayKetThuc}</td>
                                    <td>${maGiamGia.soLuongTon}</td>
                                    <td>${maGiamGia.trangThai}</td>
                                    <td>${maGiamGia.dieuKien}</td>
                                    <td>
                                            <%-- Truyền dữ liệu từng dòng qua data-* và escapeXml để tránh lỗi ký tự đặc biệt --%>
                                        <button type="button"
                                                class="btn-action"
                                                data-ma-mgg="${fn:escapeXml(maGiamGia.maMGG)}"
                                                data-ma-code="${fn:escapeXml(maGiamGia.maCode)}"
                                                data-ten-mgg="${fn:escapeXml(maGiamGia.tenMGG)}"
                                                data-phan-tram-giam="${fn:escapeXml(maGiamGia.phanTramGiam)}"
                                                data-ngay-bat-dau="${fn:escapeXml(maGiamGia.ngayBatDau)}"
                                                data-ngay-ket-thuc="${fn:escapeXml(maGiamGia.ngayKetThuc)}"
                                                data-so-luong-ton="${fn:escapeXml(maGiamGia.soLuongTon)}"
                                                data-trang-thai="${fn:escapeXml(maGiamGia.trangThai)}"
                                                data-dieu-kien="${fn:escapeXml(maGiamGia.dieuKien)}"
                                                onclick="openMaGiamGiaEditModal(this)">
                                            Sửa
                                        </button>
                                    </td>
                                </tr>
                            </c:forEach>
                        </c:when>
                        <c:otherwise>
                            <tr>
                                <td colspan="10" class="empty-row">Chưa có dữ liệu mã giảm giá.</td>
                            </tr>
                        </c:otherwise>
                    </c:choose>
                    </tbody>
                </table>
            </div>
        </div>
    </div>
</div>

<%-- Cửa sổ pop-up dùng chung cho Thêm mới và Cập nhật --%>
<div id="maGiamGiaModal" class="modal-backdrop ${not empty maGiamGiaEdit ? 'is-open' : ''}" onclick="handleBackdropClick(event, 'maGiamGiaModal')">
    <div class="modal-dialog">
        <div class="modal-header">
            <%-- Tiêu đề đổi động theo trạng thái Thêm hoặc Sửa --%>
            <h3 id="maGiamGiaModalTitle">${not empty maGiamGiaEdit ? 'Cập Nhật Mã Giảm Giá' : 'Thêm Mã Giảm Giá Mới'}</h3>
            <button type="button" class="modal-close" onclick="closeMaGiamGiaModal()" aria-label="Đóng">×</button>
        </div>
        <%-- Form POST gửi về MaGiamGiaServlet --%>
        <form id="maGiamGiaForm" action="${pageContext.request.contextPath}/MaGiamGia" method="POST">
            <div class="modal-body">
                <input type="hidden" id="mggAction" name="action" value="${not empty maGiamGiaEdit ? 'update' : 'add'}"> <%-- Xác định hành động add/update ở Servlet --%>
                <input type="hidden" id="mggMaMGG" name="maMGG" value="${maGiamGiaEdit.maMGG}"> <%-- Giữ khóa chính khi cập nhật --%>

                <div class="form-grid">
                    <div class="form-group">
                        <label>Mã code</label>
                        <input type="text" id="mggMaCode" name="maCode" value="${maGiamGiaEdit.maCode}" placeholder="VD: SALE10..." required>
                    </div>
                    <div class="form-group">
                        <label>Tên mã giảm giá</label>
                        <input type="text" id="mggTenMGG" name="tenMGG" value="${maGiamGiaEdit.tenMGG}" placeholder="VD: Giảm 10% khai trương..." required>
                    </div>
                    <div class="form-group">
                        <label>Phần trăm giảm (%)</label>
                        <input type="number" step="0.1" id="mggPhanTramGiam" name="phanTramGiam" value="${maGiamGiaEdit.phanTramGiam}" min="0" max="100" required> <%-- Cho phép nhập số thập phân --%>
                    </div>

                    <%-- Ẩn khi Thêm mới, hiện và cho phép chỉnh sửa khi Cập nhật --%>
                    <div id="mggNgayBatDauGroup" class="form-group" style="${not empty maGiamGiaEdit ? '' : 'display:none;'}">
                        <label>Ngày bắt đầu</label>
                        <input type="date" id="mggNgayBatDau" name="ngayBatDau" value="${maGiamGiaEdit.ngayBatDau}">
                    </div>
                    <div id="mggNgayKetThucGroup" class="form-group" style="${not empty maGiamGiaEdit ? '' : 'display:none;'}">
                        <label>Ngày kết thúc</label>
                        <input type="date" id="mggNgayKetThuc" name="ngayKetThuc" value="${maGiamGiaEdit.ngayKetThuc}">
                    </div>

                    <div class="form-group">
                        <label>Số lượng còn</label>
                        <input type="number" id="mggSoLuongTon" name="soLuongTon" value="${maGiamGiaEdit.soLuongTon}" min="0" required> <%-- Giữ name="soLuongTon" khớp model/Servlet --%>
                    </div>
                    <div class="form-group">
                        <label>Trạng thái</label>
                        <select id="mggTrangThai" name="trangThai">
                            <option value="Đang diễn ra" ${maGiamGiaEdit.trangThai == 'Đang diễn ra' ? 'selected' : ''}>Đang diễn ra</option>
                            <option value="Hết hạn" ${maGiamGiaEdit.trangThai == 'Hết hạn' ? 'selected' : ''}>Hết hạn</option>
                        </select>
                    </div>
                    <div class="form-group">
                        <label>Điều kiện</label>
                        <input type="text" id="mggDieuKien" name="dieuKien" value="${maGiamGiaEdit.dieuKien}" placeholder="VD: Đơn hàng từ 200k...">
                    </div>
                </div>

                <div class="modal-footer">
                    <button type="button" class="btn-secondary" onclick="closeMaGiamGiaModal()">Hủy</button>
                    <button type="submit" id="mggSubmitBtn" class="btn-primary">
                        ${not empty maGiamGiaEdit ? 'Lưu cập nhật' : 'Thêm mã giảm giá'}
                    </button>
                </div>
            </div>
        </form>
    </div>
</div>

<script>
    // Lấy tham chiếu các element cần thao tác trong modal
    const mggModal = document.getElementById("maGiamGiaModal");
    const mggModalTitle = document.getElementById("maGiamGiaModalTitle");
    const mggAction = document.getElementById("mggAction");
    const mggMaMGG = document.getElementById("mggMaMGG");
    const mggMaCode = document.getElementById("mggMaCode");
    const mggTenMGG = document.getElementById("mggTenMGG");
    const mggPhanTramGiam = document.getElementById("mggPhanTramGiam");
    const mggNgayBatDauGroup = document.getElementById("mggNgayBatDauGroup");
    const mggNgayKetThucGroup = document.getElementById("mggNgayKetThucGroup");
    const mggNgayBatDau = document.getElementById("mggNgayBatDau");
    const mggNgayKetThuc = document.getElementById("mggNgayKetThuc");
    const mggSoLuongTon = document.getElementById("mggSoLuongTon");
    const mggTrangThai = document.getElementById("mggTrangThai");
    const mggDieuKien = document.getElementById("mggDieuKien");
    const mggSubmitBtn = document.getElementById("mggSubmitBtn");

    // Mở modal chế độ THÊM MỚI: reset dữ liệu, ẩn 2 ô ngày, đặt action = "add"
    function openMaGiamGiaAddModal() {
        mggModalTitle.textContent = "Thêm Mã Giảm Giá Mới";
        mggAction.value = "add";
        mggMaMGG.value = "";
        mggMaCode.value = "";
        mggTenMGG.value = "";
        mggPhanTramGiam.value = "";

        mggNgayBatDauGroup.style.display = "none"; // Ẩn ô ngày bắt đầu khi thêm mới
        mggNgayKetThucGroup.style.display = "none"; // Ẩn ô ngày kết thúc khi thêm mới
        mggNgayBatDau.required = false; // Bỏ required khi ẩn để không chặn submit form
        mggNgayKetThuc.required = false;
        mggNgayBatDau.value = "";
        mggNgayKetThuc.value = "";

        mggSoLuongTon.value = "";
        mggTrangThai.value = "Đang diễn ra";
        mggDieuKien.value = "";
        mggSubmitBtn.textContent = "Thêm mã giảm giá";
        mggModal.classList.add("is-open");
        mggMaCode.focus();
    }

    // Mở modal chế độ SỬA: đổ dữ liệu cũ, hiện và cho phép sửa ngày, đặt action = "update"
    function openMaGiamGiaEditModal(btn) {
        mggModalTitle.textContent = "Cập Nhật Mã Giảm Giá";
        mggAction.value = "update";
        mggMaMGG.value = btn.dataset.maMgg || "";
        mggMaCode.value = btn.dataset.maCode || "";
        mggTenMGG.value = btn.dataset.tenMgg || "";
        mggPhanTramGiam.value = btn.dataset.phanTramGiam || "";

        mggNgayBatDauGroup.style.display = "block"; // Hiện ô ngày bắt đầu khi sửa
        mggNgayKetThucGroup.style.display = "block"; // Hiện ô ngày kết thúc khi sửa
        mggNgayBatDau.required = true; // Bắt buộc có ngày khi cập nhật
        mggNgayKetThuc.required = true;
        mggNgayBatDau.value = (btn.dataset.ngayBatDau || "").slice(0, 10); // Cắt yyyy-MM-dd cho input date
        mggNgayKetThuc.value = (btn.dataset.ngayKetThuc || "").slice(0, 10);

        mggSoLuongTon.value = btn.dataset.soLuongTon || "";
        mggTrangThai.value = btn.dataset.trangThai || "Đang diễn ra";
        mggDieuKien.value = btn.dataset.dieuKien || "";
        mggSubmitBtn.textContent = "Lưu cập nhật";
        mggModal.classList.add("is-open");
        mggMaCode.focus();
    }

    // Đóng modal bằng cách xóa class is-open
    function closeMaGiamGiaModal() {
        mggModal.classList.remove("is-open");
    }

    // Đóng modal khi click ra ngoài vùng nền tối
    function handleBackdropClick(event, modalId) {
        if (event.target && event.target.id === modalId) {
            closeMaGiamGiaModal();
        }
    }

    // Đóng modal khi nhấn phím Esc
    document.addEventListener("keydown", function (e) {
        if (e.key === "Escape") {
            closeMaGiamGiaModal();
        }
    });
</script>
</body>
</html>