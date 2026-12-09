<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="fn" uri="jakarta.tags.functions" %>
<%@ include file="slidebar.jspf" %>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Quản Lý Chất Liệu - AH9 Shoes</title>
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
        .container { max-width: 1200px; width: 100%; margin: 24px auto; padding: 0 24px; }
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
            min-width: 220px;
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
            max-width: 500px;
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
        <h2>Quản Lý Chất Liệu</h2>
        <div><strong>Tổng chất liệu:</strong> ${not empty listChatLieu ? listChatLieu.size() : 0}</div>
    </div>

    <div class="container">
        <div class="card-box">
            <div class="toolbar" style="margin-bottom: 14px;">
                <div class="toolbar-left">
                    <h3 style="margin: 0;">Danh Sách Chất Liệu</h3>
                    <button type="button" class="btn-primary" onclick="openAddChatLieuModal()">+ Thêm chất liệu</button>
                </div>
                <form action="${pageContext.request.contextPath}/ChatLieu" method="GET" style="display:flex; gap:8px; flex-wrap:wrap; align-items:center;">
                    <input type="text" name="keyword" value="${param.keyword}" placeholder="Tìm tên chất liệu...">
                    <button type="submit" class="btn-primary">Tìm kiếm</button>
                    <c:if test="${not empty param.keyword}">
                        <a href="${pageContext.request.contextPath}/ChatLieu" class="btn-secondary">Đặt lại</a>
                    </c:if>
                </form>
            </div>

            <div class="table-wrap">
                <table>
                    <thead>
                    <tr>
                        <th>Mã Chất Liệu</th>
                        <th>Tên Chất Liệu</th>
                        <th>Thao Tác</th>
                    </tr>
                    </thead>
                    <tbody>
                    <c:choose>
                        <c:when test="${not empty listChatLieu}">
                            <c:forEach items="${listChatLieu}" var="chatLieu">
                                <tr>
                                    <td>${chatLieu.maChatLieu}</td>
                                    <td>${chatLieu.tenChatLieu}</td>
                                    <td>
                                        <button type="button"
                                                class="btn-action btn-edit"
                                                data-ma-cl="${chatLieu.maChatLieu}"
                                                data-ten-cl="${fn:escapeXml(chatLieu.tenChatLieu)}"
                                                onclick="openEditChatLieuModal(this)">Sửa</button>
                                    </td>
                                </tr>
                            </c:forEach>
                        </c:when>
                        <c:otherwise>
                            <tr>
                                <td colspan="3" class="empty-row">Chưa có dữ liệu chất liệu.</td>
                            </tr>
                        </c:otherwise>
                    </c:choose>
                    </tbody>
                </table>
            </div>
        </div>
    </div>
</div>

<!-- POP-UP THÊM / SỬA CHẤT LIỆU -->
<div id="chatLieuModal" class="modal-backdrop" onclick="handleChatLieuBackdropClick(event)">
    <div class="modal-dialog" onclick="event.stopPropagation()">
        <div class="modal-header">
            <h3 id="clModalTitle">Thêm Chất Liệu Mới</h3>
            <button type="button" class="modal-close" onclick="closeChatLieuModal()" aria-label="Đóng">&times;</button>
        </div>

        <form action="${pageContext.request.contextPath}/ChatLieu" method="POST" id="chatLieuForm">
            <input type="hidden" name="action" id="clFormAction" value="add">
            <input type="hidden" name="maChatLieu" id="clFormMa" value="">

            <div class="modal-body">
                <div class="form-group">
                    <label for="clFormTen">Tên Chất Liệu</label>
                    <input type="text" id="clFormTen" name="tenChatLieu" placeholder="Nhập tên chất liệu..." required>
                </div>
            </div>

            <div class="modal-footer">
                <button type="button" class="btn-secondary" onclick="closeChatLieuModal()">Hủy</button>
                <button type="submit" id="clModalSubmitBtn" class="btn-primary">Thêm mới</button>
            </div>
        </form>
    </div>
</div>

<script>
    const clModalEl = document.getElementById("chatLieuModal");
    const clModalTitleEl = document.getElementById("clModalTitle");
    const clFormActionEl = document.getElementById("clFormAction");
    const clFormMaEl = document.getElementById("clFormMa");
    const clFormTenEl = document.getElementById("clFormTen");
    const clModalSubmitBtnEl = document.getElementById("clModalSubmitBtn");

    function openAddChatLieuModal() {
        if (!clModalEl) return;
        clModalTitleEl.textContent = "Thêm Chất Liệu Mới";
        clFormActionEl.value = "add";
        clFormMaEl.value = "";
        clFormTenEl.value = "";
        clModalSubmitBtnEl.textContent = "Thêm mới";
        clModalEl.classList.add("show");
        setTimeout(() => clFormTenEl && clFormTenEl.focus(), 50);
    }

    function openEditChatLieuModal(btn) {
        if (!clModalEl || !btn) return;
        const d = btn.dataset;
        clModalTitleEl.textContent = "Cập Nhật Chất Liệu (#" + (d.maCl || "") + ")";
        clFormActionEl.value = "update";
        clFormMaEl.value = d.maCl || "";
        clFormTenEl.value = d.tenCl || "";
        clModalSubmitBtnEl.textContent = "Lưu cập nhật";
        clModalEl.classList.add("show");
        setTimeout(() => clFormTenEl && clFormTenEl.focus(), 50);
    }

    function closeChatLieuModal() {
        if (clModalEl) clModalEl.classList.remove("show");
    }

    function handleChatLieuBackdropClick(e) {
        if (e.target === clModalEl) closeChatLieuModal();
    }

    document.addEventListener("keydown", function (e) {
        if (e.key === "Escape" && clModalEl && clModalEl.classList.contains("show")) {
            closeChatLieuModal();
        }
    });
</script>
</body>
</html>