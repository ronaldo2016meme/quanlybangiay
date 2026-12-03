<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="fn" uri="jakarta.tags.functions" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Quản Lý Khách Hàng - AH9 Shoes</title>
    <style>
        * { box-sizing: border-box; }
        body {
            font-family: Arial, sans-serif;
            margin: 0;
            background-color: #eef2f6;
            color: #132232;
            display: flex;
            min-height: 100vh;
        }
        .sidebar {
            width: 245px;
            background-color: #132232;
            color: #ffffff;
            display: flex;
            flex-direction: column;
            justify-content: space-between;
            flex-shrink: 0;
        }
        .sidebar-brand {
            padding: 20px;
            border-bottom: 1px solid rgba(255, 255, 255, 0.1);
            text-align: center;
        }
        .logo-box {
            background-color: #ffffff;
            border-radius: 12px;
            padding: 8px 12px;
            display: inline-flex;
            align-items: center;
            justify-content: center;
            margin-bottom: 10px;
            box-shadow: 0 4px 12px rgba(0, 0, 0, 0.2);
        }
        .logo-box img {
            height: 54px;
            width: auto;
            display: block;
            object-fit: contain;
        }
        .sidebar-brand .logo-text {
            font-size: 18px;
            font-weight: 800;
            letter-spacing: 1px;
        }
        .sidebar-brand .sub-text {
            font-size: 12px;
            color: #9fb3c8;
            margin-top: 3px;
        }
        .menu-list {
            list-style: none;
            padding: 12px 0;
            margin: 0;
            flex: 1;
        }
        .menu-list a {
            display: block;
            padding: 12px 22px;
            color: #cbd5e1;
            text-decoration: none;
            font-size: 14px;
            font-weight: 600;
            border-left: 3px solid transparent;
            transition: 0.2s;
        }
        .menu-list a:hover,
        .menu-list a.active {
            background-color: rgba(37, 99, 235, 0.22);
            color: #ffffff;
            border-left-color: #2563eb;
        }
        .sidebar-footer {
            padding: 16px 20px;
            border-top: 1px solid rgba(255, 255, 255, 0.1);
            font-size: 13px;
            line-height: 1.5;
        }
        .sidebar-footer .role-badge {
            color: #9fb3c8;
            font-size: 12px;
        }
        .sidebar-footer .logout-link {
            display: inline-block;
            margin-top: 8px;
            color: #60a5fa;
            text-decoration: none;
            font-weight: bold;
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
            border-bottom: 1px solid #dce3ec;
            display: flex;
            justify-content: space-between;
            align-items: center;
        }
        .topbar h2 {
            margin: 0;
            font-size: 18px;
            color: #132232;
        }
        .container {
            max-width: 1200px;
            width: 100%;
            margin: 24px auto;
            padding: 0 24px;
        }
        .card-box {
            background: #ffffff;
            border-radius: 12px;
            padding: 20px;
            box-shadow: 0 4px 14px rgba(19, 34, 50, 0.06);
            margin-bottom: 20px;
        }
        .card-box h3 {
            margin: 0;
            font-size: 16px;
            color: #132232;
        }
        .form-grid {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(210px, 1fr));
            gap: 12px;
            margin-bottom: 16px;
        }
        .form-group label {
            display: block;
            font-size: 13px;
            font-weight: 600;
            margin-bottom: 6px;
            color: #334155;
        }
        .form-group input {
            width: 100%;
            padding: 9px 12px;
            border: 1px solid #cbd5e1;
            border-radius: 8px;
            font-size: 14px;
            color: #132232;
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
            border: 1px solid #cbd5e1;
            border-radius: 8px;
            font-size: 14px;
            min-width: 240px;
        }
        .btn-primary {
            padding: 9px 16px;
            background-color: #2563eb;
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
            background-color: #1d4ed8;
        }
        .btn-secondary {
            padding: 9px 14px;
            background-color: #e2e8f0;
            color: #132232;
            border: none;
            border-radius: 8px;
            cursor: pointer;
            font-weight: bold;
            font-size: 14px;
            text-decoration: none;
            display: inline-block;
        }
        .btn-secondary:hover {
            background-color: #cbd5e1;
        }
        .btn-action {
            padding: 6px 10px;
            border-radius: 6px;
            font-size: 12px;
            font-weight: bold;
            text-decoration: none;
            margin-right: 4px;
            display: inline-block;
            cursor: pointer;
            border: none;
        }
        .btn-edit {
            background-color: #dbeafe;
            color: #1d4ed8;
        }
        .btn-edit:hover {
            background-color: #bfdbfe;
        }
        .table-wrap {
            overflow-x: auto;
        }
        table {
            width: 100%;
            border-collapse: collapse;
            font-size: 14px;
        }
        th, td {
            padding: 12px 14px;
            text-align: left;
            border-bottom: 1px solid #e2e8f0;
        }
        thead th {
            background-color: #132232;
            color: #ffffff;
            font-weight: 600;
        }
        tbody tr:hover {
            background-color: #f8fafc;
        }
        .empty-row {
            text-align: center;
            color: #64748b;
            padding: 28px !important;
        }

        /* Pop-up Modal */
        .modal-backdrop {
            display: none;
            position: fixed;
            inset: 0;
            background: rgba(19, 34, 50, 0.55);
            z-index: 1000;
            align-items: center;
            justify-content: center;
            padding: 16px;
        }
        .modal-backdrop.is-open {
            display: flex;
        }
        .modal-dialog {
            background: #ffffff;
            border-radius: 12px;
            width: 100%;
            max-width: 680px;
            max-height: 90vh;
            overflow-y: auto;
            box-shadow: 0 20px 45px rgba(19, 34, 50, 0.28);
            border: 1px solid #e2e8f0;
        }
        .modal-header {
            padding: 16px 20px;
            border-bottom: 1px solid #e2e8f0;
            display: flex;
            justify-content: space-between;
            align-items: center;
        }
        .modal-header h3 {
            margin: 0;
            font-size: 16px;
            color: #132232;
        }
        .modal-close {
            background: transparent;
            border: none;
            font-size: 22px;
            line-height: 1;
            color: #64748b;
            cursor: pointer;
            padding: 2px 6px;
        }
        .modal-close:hover {
            color: #132232;
        }
        .modal-body {
            padding: 20px;
        }
        .modal-footer {
            display: flex;
            justify-content: flex-end;
            gap: 10px;
            padding-top: 10px;
            border-top: 1px solid #e2e8f0;
        }
    </style>
</head>
<body>

<c:set var="chucVu" value="${fn:toLowerCase(sessionScope.userLogin.tenChucVu)}" />
<c:set var="isQuanLy" value="${fn:contains(chucVu, 'quản lý') or fn:contains(chucVu, 'quan ly') or fn:contains(chucVu, 'admin')}" />

<aside class="sidebar">
    <div>
        <div class="sidebar-brand">
            <div class="logo-box">
                <img src="${pageContext.request.contextPath}/img/AH9.png" alt="Logo AH9 Shoes">
            </div>
            <div class="logo-text">AH9 SHOES</div>
            <div class="sub-text">QUẢN LÝ BÁN GIÀY</div>
        </div>
        <ul class="menu-list">
            <c:choose>
                <c:when test="${isQuanLy}">
                    <li><a href="${pageContext.request.contextPath}/index.jsp?view=thongke">Thống kê doanh thu</a></li>
                    <li><a href="${pageContext.request.contextPath}/index.jsp?view=banhang">Trang bán hàng</a></li>
                    <li><a href="${pageContext.request.contextPath}/HoaDon">Hóa đơn</a></li>
                    <li><a href="${pageContext.request.contextPath}/KhachHang" class="active">Khách hàng</a></li>
                    <li><a href="${pageContext.request.contextPath}/SanPham">Sản phẩm</a></li>
                    <li><a href="${pageContext.request.contextPath}/NhanVien">Nhân viên</a></li>
                    <li><a href="${pageContext.request.contextPath}/MaGiamGia">Mã giảm giá</a></li>
                    <li><a href="${pageContext.request.contextPath}/DanhMucSanPham">Danh mục</a></li>
                </c:when>
                <c:otherwise>
                    <li><a href="${pageContext.request.contextPath}/index.jsp?view=banhang">Bán hàng</a></li>
                    <li><a href="${pageContext.request.contextPath}/KhachHang" class="active">Khách hàng</a></li>
                    <li><a href="${pageContext.request.contextPath}/HoaDon">Hóa đơn</a></li>
                    <li><a href="${pageContext.request.contextPath}/SanPham">Sản phẩm</a></li>
                    <li><a href="${pageContext.request.contextPath}/MaGiamGia">Mã giảm giá</a></li>
                </c:otherwise>
            </c:choose>
        </ul>
    </div>
    <div class="sidebar-footer">
        <c:choose>
            <c:when test="${not empty sessionScope.userLogin}">
                <div>Nhân viên: <strong>${sessionScope.userLogin.hoTen}</strong></div>
                <div class="role-badge">Chức vụ: ${sessionScope.userLogin.tenChucVu}</div>
                <a class="logout-link" href="${pageContext.request.contextPath}/logout">Đăng xuất →</a>
            </c:when>
            <c:otherwise>
                <div>Chưa đăng nhập</div>
                <a class="logout-link" href="${pageContext.request.contextPath}/login">Đăng nhập →</a>
            </c:otherwise>
        </c:choose>
    </div>
</aside>

<div class="main-wrapper">
    <div class="topbar">
        <h2>Quản Lý Khách Hàng</h2>
        <div><strong>Tổng khách hàng:</strong> ${not empty ListKhachHang ? ListKhachHang.size() : 0}</div>
    </div>

    <div class="container">
        <div class="card-box">
            <div class="toolbar" style="margin-bottom: 14px;">
                <h3>Danh Sách Khách Hàng</h3>
                <div style="display:flex; gap:8px; flex-wrap:wrap; align-items:center;">
                    <form action="${pageContext.request.contextPath}/KhachHang" method="GET" style="display:flex; gap:8px; flex-wrap:wrap; margin:0;">
                        <input type="text" name="keyword" value="${param.keyword}" placeholder="Tìm tên hoặc SĐT...">
                        <button type="submit" class="btn-primary">Tìm kiếm</button>
                    </form>
                    <button type="button" class="btn-primary" onclick="openKhachHangAddModal()">+ Thêm khách hàng</button>
                </div>
            </div>

            <div class="table-wrap">
                <table>
                    <thead>
                    <tr>
                        <th>Mã khách hàng</th>
                        <th>Họ tên</th>
                        <th>Số điện thoại</th>
                        <th>Địa chỉ</th>
                        <th>Thao tác</th>
                    </tr>
                    </thead>
                    <tbody>
                    <c:choose>
                        <c:when test="${not empty ListKhachHang}">
                            <c:forEach items="${ListKhachHang}" var="khachHang">
                                <tr>
                                    <td>${khachHang.maKH}</td>
                                    <td>${khachHang.hoTen}</td>
                                    <td>${khachHang.sdt}</td>
                                    <td>${khachHang.diaChi}</td>
                                    <td>
                                        <button type="button"
                                                class="btn-action btn-edit"
                                                data-ma-kh="${fn:escapeXml(khachHang.maKH)}"
                                                data-ho-ten="${fn:escapeXml(khachHang.hoTen)}"
                                                data-sdt="${fn:escapeXml(khachHang.sdt)}"
                                                data-dia-chi="${fn:escapeXml(khachHang.diaChi)}"
                                                onclick="openKhachHangEditModal(this)">
                                            Sửa
                                        </button>
                                    </td>
                                </tr>
                            </c:forEach>
                        </c:when>
                        <c:otherwise>
                            <tr>
                                <td colspan="5" class="empty-row">Chưa có dữ liệu khách hàng.</td>
                            </tr>
                        </c:otherwise>
                    </c:choose>
                    </tbody>
                </table>
            </div>
        </div>
    </div>
</div>

<!-- Pop-up Thêm / Cập Nhật Khách Hàng -->
<div id="khachHangModal" class="modal-backdrop ${not empty khachHangEdit ? 'is-open' : ''}" onclick="handleBackdropClick(event, 'khachHangModal')">
    <div class="modal-dialog">
        <div class="modal-header">
            <h3 id="khachHangModalTitle">${not empty khachHangEdit ? 'Cập Nhật Khách Hàng' : 'Thêm Khách Hàng Mới'}</h3>
            <button type="button" class="modal-close" onclick="closeKhachHangModal()" aria-label="Đóng">×</button>
        </div>
        <form id="khachHangForm" action="${pageContext.request.contextPath}/KhachHang" method="POST">
            <div class="modal-body">
                <input type="hidden" id="khAction" name="action" value="${not empty khachHangEdit ? 'update' : 'add'}">
                <input type="hidden" id="khMaKH" name="maKH" value="${khachHangEdit.maKH}">

                <div class="form-grid">
                    <div class="form-group">
                        <label>Họ tên</label>
                        <input type="text" id="khHoTen" name="hoTen" value="${khachHangEdit.hoTen}" placeholder="Nhập họ tên khách hàng..." required>
                    </div>
                    <div class="form-group">
                        <label>Số điện thoại</label>
                        <input type="text" id="khSdt" name="sdt" value="${khachHangEdit.sdt}" placeholder="Nhập số điện thoại..." required>
                    </div>
                    <div class="form-group">
                        <label>Địa chỉ</label>
                        <input type="text" id="khDiaChi" name="diaChi" value="${khachHangEdit.diaChi}" placeholder="Nhập địa chỉ...">
                    </div>
                </div>

                <div class="modal-footer">
                    <button type="button" class="btn-secondary" onclick="closeKhachHangModal()">Hủy</button>
                    <button type="submit" id="khSubmitBtn" class="btn-primary">
                        ${not empty khachHangEdit ? 'Lưu cập nhật' : 'Thêm khách hàng'}
                    </button>
                </div>
            </div>
        </form>
    </div>
</div>

<script>
    const khModal = document.getElementById("khachHangModal");
    const khModalTitle = document.getElementById("khachHangModalTitle");
    const khAction = document.getElementById("khAction");
    const khMaKH = document.getElementById("khMaKH");
    const khHoTen = document.getElementById("khHoTen");
    const khSdt = document.getElementById("khSdt");
    const khDiaChi = document.getElementById("khDiaChi");
    const khSubmitBtn = document.getElementById("khSubmitBtn");

    function openKhachHangAddModal() {
        khModalTitle.textContent = "Thêm Khách Hàng Mới";
        khAction.value = "add";
        khMaKH.value = "";
        khHoTen.value = "";
        khSdt.value = "";
        khDiaChi.value = "";
        khSubmitBtn.textContent = "Thêm khách hàng";
        khModal.classList.add("is-open");
        khHoTen.focus();
    }

    function openKhachHangEditModal(btn) {
        khModalTitle.textContent = "Cập Nhật Khách Hàng";
        khAction.value = "update";
        khMaKH.value = btn.dataset.maKh || "";
        khHoTen.value = btn.dataset.hoTen || "";
        khSdt.value = btn.dataset.sdt || "";
        khDiaChi.value = btn.dataset.diaChi || "";
        khSubmitBtn.textContent = "Lưu cập nhật";
        khModal.classList.add("is-open");
        khHoTen.focus();
    }

    function closeKhachHangModal() {
        khModal.classList.remove("is-open");
    }

    function handleBackdropClick(event, modalId) {
        if (event.target && event.target.id === modalId) {
            closeKhachHangModal();
        }
    }

    document.addEventListener("keydown", function (e) {
        if (e.key === "Escape") {
            closeKhachHangModal();
        }
    });
</script>
</body>
</html>