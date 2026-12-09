<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="fn" uri="jakarta.tags.functions" %>
<%@ include file="slidebar.jspf" %>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Quản Lý Nhà Cung Cấp - AH9 Shoes</title>
    <style>
        *, *::before, *::after { box-sizing: border-box; }
        body {
            font-family: Arial, sans-serif;
            margin: 0;
            background-color: #f4f8f7;
            color: #102a27;
            display: flex;
            min-height: 100vh;
        }
        .main-wrapper { flex: 1; display: flex; flex-direction: column; min-width: 0; }
        .topbar {
            background-color: #ffffff;
            padding: 14px 28px;
            border-bottom: 1px solid #d5e5e2;
            display: flex;
            justify-content: space-between;
            align-items: center;
        }
        .topbar h2 { margin: 0; font-size: 18px; color: #115E59; }
        .container { max-width: 1260px; width: 100%; margin: 24px auto; padding: 0 24px; }
        .card-box {
            background: #ffffff;
            border-radius: 12px;
            padding: 20px;
            box-shadow: 0 4px 14px rgba(17, 94, 89, 0.06);
            border: 1px solid #dcebe8;
            margin-bottom: 20px;
        }
        .card-box h3 { margin: 0; font-size: 16px; color: #115E59; }
        .toolbar {
            display: flex;
            justify-content: space-between;
            align-items: center;
            gap: 12px;
            flex-wrap: wrap;
        }
        .toolbar-left { display: flex; align-items: center; gap: 10px; flex-wrap: wrap; }
        .toolbar input {
            padding: 9px 12px;
            border: 1px solid #b8d4cf;
            border-radius: 8px;
            font-size: 14px;
            min-width: 230px;
            color: #102a27;
            background-color: #ffffff;
        }
        .toolbar input:focus { outline: none; border-color: #0F766E; }
        .btn-primary {
            padding: 9px 16px;
            background-color: #0F766E;
            color: #ffffff;
            border: none;
            border-radius: 8px;
            cursor: pointer;
            font-weight: bold;
            font-size: 14px;
            text-decoration: none;
            display: inline-block;
        }
        .btn-primary:hover { background-color: #115E59; }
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
        .btn-secondary:hover { background-color: #d2eae4; }
        .btn-action {
            padding: 6px 10px;
            border-radius: 6px;
            font-size: 12px;
            font-weight: bold;
            text-decoration: none;
            margin-right: 4px;
            display: inline-block;
            white-space: nowrap;
            border: none;
            cursor: pointer;
        }
        .btn-edit { background-color: #ccfbf1; color: #115E59; }
        .btn-edit:hover { background-color: #99f6e4; }
        .table-wrap { overflow-x: auto; }
        table { width: 100%; border-collapse: collapse; font-size: 14px; }
        th, td { padding: 11px 12px; text-align: left; border-bottom: 1px solid #dcebe8; }
        thead th { background-color: #115E59; color: #ffffff; font-weight: 600; white-space: nowrap; }
        tbody tr:hover { background-color: #f4faf8; }
        .empty-row { text-align: center; color: #52736f; padding: 28px !important; }

        .modal-backdrop {
            display: none;
            position: fixed;
            inset: 0;
            background: rgba(16, 42, 39, 0.55);
            z-index: 1000;
            align-items: center;
            justify-content: center;
            padding: 16px;
        }
        .modal-backdrop.show { display: flex; }
        .modal-dialog {
            width: 100%;
            max-width: 540px;
            background: #ffffff;
            border-radius: 12px;
            box-shadow: 0 20px 45px rgba(17, 94, 89, 0.25);
            border: 1px solid #dcebe8;
            overflow: hidden;
            animation: modalFadeIn 0.16s ease-out;
        }
        @keyframes modalFadeIn {
            from { opacity: 0; transform: translateY(-8px) scale(0.98); }
            to { opacity: 1; transform: translateY(0) scale(1); }
        }
        .modal-header {
            padding: 14px 20px;
            border-bottom: 1px solid #dcebe8;
            display: flex;
            align-items: center;
            justify-content: space-between;
        }
        .modal-header h3 { margin: 0; font-size: 17px; color: #115E59; }
        .modal-close {
            background: transparent;
            border: none;
            font-size: 24px;
            line-height: 1;
            color: #52736f;
            cursor: pointer;
            padding: 2px 6px;
        }
        .modal-close:hover { color: #102a27; }
        .modal-body { padding: 18px 20px; }
        .form-group { margin-bottom: 14px; }
        .form-group:last-child { margin-bottom: 0; }
        .form-group label {
            display: block;
            font-size: 13px;
            font-weight: 600;
            margin-bottom: 6px;
            color: #264642;
        }
        .form-group input {
            width: 100%;
            padding: 9px 12px;
            border: 1px solid #b8d4cf;
            border-radius: 8px;
            font-size: 14px;
            color: #102a27;
            background-color: #ffffff;
        }
        .form-group input:focus { outline: none; border-color: #0F766E; }
        .modal-footer {
            padding: 12px 20px;
            border-top: 1px solid #dcebe8;
            display: flex;
            justify-content: flex-end;
            gap: 8px;
            background: #f4faf8;
        }
    </style>
</head>
<body>

<c:set var="chucVu" value="${fn:toLowerCase(sessionScope.userLogin.tenChucVu)}" />
<c:set var="isQuanLy" value="${fn:contains(chucVu, 'quản lý') or fn:contains(chucVu, 'quan ly') or fn:contains(chucVu, 'admin')}" />

<div class="main-wrapper">
    <div class="topbar">
        <h2>Quản Lý Nhà Cung Cấp</h2>
        <div><strong>Tổng nhà cung cấp:</strong> ${not empty listNhaCungCap ? listNhaCungCap.size() : 0}</div>
    </div>

    <div class="container">
        <div class="card-box">
            <div class="toolbar" style="margin-bottom: 14px;">
                <div class="toolbar-left">
                    <h3 style="margin: 0;">Danh Sách Nhà Cung Cấp</h3>
                    <button type="button" class="btn-primary" onclick="openAddNccModal()">+ Thêm nhà cung cấp</button>
                </div>
                <form action="${pageContext.request.contextPath}/NhaCungCap" method="GET" style="display:flex; gap:8px; flex-wrap:wrap; align-items:center;">
                    <input type="text" name="keyword" value="${param.keyword}" placeholder="Tìm tên, SĐT, email, địa chỉ...">
                    <button type="submit" class="btn-primary">Tìm kiếm</button>
                    <c:if test="${not empty param.keyword}">
                        <a href="${pageContext.request.contextPath}/NhaCungCap" class="btn-secondary">Đặt lại</a>
                    </c:if>
                </form>
            </div>

            <div class="table-wrap">
                <table>
                    <thead>
                    <tr>
                        <th>Mã Nhà Cung Cấp</th>
                        <th>Tên Nhà Cung Cấp</th>
                        <th>Số Điện Thoại</th>
                        <th>Email</th>
                        <th>Địa Chỉ</th>
                        <th>Thao Tác</th>
                    </tr>
                    </thead>
                    <tbody>
                    <c:choose>
                        <c:when test="${not empty listNhaCungCap}">
                            <c:forEach items="${listNhaCungCap}" var="nhaCungCap">
                                <tr>
                                    <td>${nhaCungCap.maNCC}</td>
                                    <td>${nhaCungCap.tenNCC}</td>
                                    <td>${nhaCungCap.sdt}</td>
                                    <td>${nhaCungCap.email}</td>
                                    <td>${nhaCungCap.diaChi}</td>
                                    <td>
                                        <button type="button"
                                                class="btn-action btn-edit"
                                                data-ma-ncc="${nhaCungCap.maNCC}"
                                                data-ten-ncc="${fn:escapeXml(nhaCungCap.tenNCC)}"
                                                data-sdt="${fn:escapeXml(nhaCungCap.sdt)}"
                                                data-email="${fn:escapeXml(nhaCungCap.email)}"
                                                data-dia-chi="${fn:escapeXml(nhaCungCap.diaChi)}"
                                                onclick="openEditNccModal(this)">Sửa</button>
                                    </td>
                                </tr>
                            </c:forEach>
                        </c:when>
                        <c:otherwise>
                            <tr>
                                <td colspan="6" class="empty-row">Chưa có dữ liệu nhà cung cấp.</td>
                            </tr>
                        </c:otherwise>
                    </c:choose>
                    </tbody>
                </table>
            </div>
        </div>
    </div>
</div>

<!-- POP-UP THÊM / SỬA NHÀ CUNG CẤP -->
<div id="nccModal" class="modal-backdrop" onclick="handleNccBackdropClick(event)">
    <div class="modal-dialog" onclick="event.stopPropagation()">
        <div class="modal-header">
            <h3 id="nccModalTitle">Thêm Nhà Cung Cấp Mới</h3>
            <button type="button" class="modal-close" onclick="closeNccModal()" aria-label="Đóng">&times;</button>
        </div>

        <form action="${pageContext.request.contextPath}/NhaCungCap" method="POST" id="nccForm">
            <input type="hidden" name="action" id="nccFormAction" value="add">
            <input type="hidden" name="maNCC" id="nccFormMa" value="">

            <div class="modal-body">
                <div class="form-group">
                    <label for="nccFormTen">Tên Nhà Cung Cấp</label>
                    <input type="text" id="nccFormTen" name="tenNCC" placeholder="Nhập tên nhà cung cấp..." required>
                </div>
                <div class="form-group">
                    <label for="nccFormSdt">Số Điện Thoại</label>
                    <input type="text" id="nccFormSdt" name="sdt" placeholder="Nhập số điện thoại...">
                </div>
                <div class="form-group">
                    <label for="nccFormEmail">Email</label>
                    <input type="text" id="nccFormEmail" name="email" placeholder="Nhập email...">
                </div>
                <div class="form-group">
                    <label for="nccFormDiaChi">Địa Chỉ</label>
                    <input type="text" id="nccFormDiaChi" name="diaChi" placeholder="Nhập địa chỉ...">
                </div>
            </div>

            <div class="modal-footer">
                <button type="button" class="btn-secondary" onclick="closeNccModal()">Hủy</button>
                <button type="submit" id="nccModalSubmitBtn" class="btn-primary">Thêm mới</button>
            </div>
        </form>
    </div>
</div>

<script>
    const nccModalEl = document.getElementById("nccModal");
    const nccModalTitleEl = document.getElementById("nccModalTitle");
    const nccFormActionEl = document.getElementById("nccFormAction");
    const nccFormMaEl = document.getElementById("nccFormMa");
    const nccFormTenEl = document.getElementById("nccFormTen");
    const nccFormSdtEl = document.getElementById("nccFormSdt");
    const nccFormEmailEl = document.getElementById("nccFormEmail");
    const nccFormDiaChiEl = document.getElementById("nccFormDiaChi");
    const nccModalSubmitBtnEl = document.getElementById("nccModalSubmitBtn");

    function openAddNccModal() {
        if (!nccModalEl) return;
        nccModalTitleEl.textContent = "Thêm Nhà Cung Cấp Mới";
        nccFormActionEl.value = "add";
        nccFormMaEl.value = "";
        nccFormTenEl.value = "";
        nccFormSdtEl.value = "";
        nccFormEmailEl.value = "";
        nccFormDiaChiEl.value = "";
        nccModalSubmitBtnEl.textContent = "Thêm mới";
        nccModalEl.classList.add("show");
        setTimeout(() => nccFormTenEl && nccFormTenEl.focus(), 50);
    }

    function openEditNccModal(btn) {
        if (!nccModalEl || !btn) return;
        const d = btn.dataset;
        nccModalTitleEl.textContent = "Cập Nhật Nhà Cung Cấp (#" + (d.maNcc || "") + ")";
        nccFormActionEl.value = "update";
        nccFormMaEl.value = d.maNcc || "";
        nccFormTenEl.value = d.tenNcc || "";
        nccFormSdtEl.value = d.sdt || "";
        nccFormEmailEl.value = d.email || "";
        nccFormDiaChiEl.value = d.diaChi || "";
        nccModalSubmitBtnEl.textContent = "Lưu cập nhật";
        nccModalEl.classList.add("show");
        setTimeout(() => nccFormTenEl && nccFormTenEl.focus(), 50);
    }

    function closeNccModal() {
        if (nccModalEl) nccModalEl.classList.remove("show");
    }

    function handleNccBackdropClick(e) {
        if (e.target === nccModalEl) closeNccModal();
    }

    document.addEventListener("keydown", function (e) {
        if (e.key === "Escape" && nccModalEl && nccModalEl.classList.contains("show")) {
            closeNccModal();
        }
    });
</script>
</body>
</html>