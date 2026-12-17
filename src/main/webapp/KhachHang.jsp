<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="fn" uri="jakarta.tags.functions" %>
<%@ include file="slidebar.jspf" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Quản Lý Khách Hàng - AH9 Shoes</title>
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
            max-width: 1200px;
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
            grid-template-columns: repeat(auto-fit, minmax(210px, 1fr));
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
        .form-group input {
            width: 100%;
            padding: 9px 12px;
            border: 1px solid #b8d4cf;
            border-radius: 8px;
            font-size: 14px;
            color: #102a27;
            background: #ffffff;
        }
        .form-group input:focus {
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
            margin-right: 4px;
            display: inline-block;
            cursor: pointer;
            border: none;
        }
        .btn-edit {
            background-color: #ccfbf1;
            color: #115E59;
        }
        .btn-edit:hover {
            background-color: #99f6e4;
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
            border-bottom: 1px solid #dcebe8;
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

        /* Phân trang */
        .pagination-bar {
            display: flex;
            justify-content: space-between;
            align-items: center;
            flex-wrap: wrap;
            gap: 12px;
            margin-top: 16px;
            padding-top: 12px;
            border-top: 1px solid #dcebe8;
            font-size: 13px;
            color: #264642;
        }
        .pagination-controls {
            display: flex;
            align-items: center;
            gap: 6px;
            flex-wrap: wrap;
        }
        .page-btn {
            min-width: 34px;
            height: 34px;
            padding: 0 10px;
            border: 1px solid #b8d4cf;
            background-color: #ffffff;
            color: #115E59;
            border-radius: 7px;
            font-size: 13px;
            font-weight: 600;
            cursor: pointer;
        }
        .page-btn:hover:not(:disabled) {
            background-color: #e6f2ef;
        }
        .page-btn.active {
            background-color: #0F766E;
            color: #ffffff;
            border-color: #0F766E;
        }
        .page-btn:disabled {
            opacity: 0.45;
            cursor: not-allowed;
        }

        /* Pop-up Modal */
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

<c:set var="chucVu" value="${fn:toLowerCase(sessionScope.userLogin.tenChucVu)}" />
<c:set var="isQuanLy" value="${fn:contains(chucVu, 'quản lý') or fn:contains(chucVu, 'quan ly') or fn:contains(chucVu, 'admin')}" />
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
                        <input type="text" id="khSearchInput" name="keyword" value="${param.keyword}" placeholder="Tìm tên hoặc SĐT...">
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

            <div id="khPaginationBar" class="pagination-bar" style="display:none;">
                <div id="khPaginationInfo"></div>
                <div id="khPaginationControls" class="pagination-controls"></div>
            </div>
        </div>
    </div>
</div>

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

    function boDauTiengViet(str) {
        return (str || "")
            .toLowerCase()
            .normalize("NFD")
            .replace(/[\u0300-\u036f]/g, "")
            .replace(/đ/g, "d")
            .trim();
    }

    (function () {
        const PAGE_SIZE = 8; // Đổi số dòng mỗi trang tại đây nếu muốn (ví dụ 5, 8, 10)
        const searchInput = document.getElementById("khSearchInput");
        const tbody = document.querySelector("table tbody");
        const paginationBar = document.getElementById("khPaginationBar");
        const paginationInfo = document.getElementById("khPaginationInfo");
        const paginationControls = document.getElementById("khPaginationControls");
        if (!searchInput || !tbody) return;

        const rows = Array.from(tbody.querySelectorAll("tr")).filter(function (tr) {
            return !tr.classList.contains("empty-row");
        });
        const colCount = rows.length > 0 ? rows[0].children.length : 5;
        let currentPage = 1;
        let timer = null;

        const form = searchInput.closest("form");
        if (form) {
            form.addEventListener("submit", function (e) {
                e.preventDefault();
                currentPage = 1;
                capNhatBang();
            });
        }

        function createPageBtn(label, targetPage, isActive, isDisabled) {
            const btn = document.createElement("button");
            btn.type = "button";
            btn.className = "page-btn" + (isActive ? " active" : "");
            btn.textContent = label;
            btn.disabled = !!isDisabled;
            if (!isDisabled) {
                btn.addEventListener("click", function () {
                    currentPage = targetPage;
                    capNhatBang();
                });
            }
            return btn;
        }

        function capNhatBang() {
            const keywords = boDauTiengViet(searchInput.value).split(/\s+/).filter(Boolean);
            const oldEmpty = tbody.querySelector(".realtime-empty-row");
            if (oldEmpty) oldEmpty.remove();

            const matchedRows = rows.filter(function (tr) {
                const haystack = boDauTiengViet(tr.textContent || "");
                return keywords.every(function (kw) {
                    return haystack.includes(kw);
                });
            });

            const totalMatched = matchedRows.length;
            const totalPages = Math.max(1, Math.ceil(totalMatched / PAGE_SIZE));
            if (currentPage > totalPages) currentPage = totalPages;

            const startIdx = (currentPage - 1) * PAGE_SIZE;
            const endIdx = startIdx + PAGE_SIZE;

            rows.forEach(function (tr) {
                tr.style.display = "none";
            });

            matchedRows.forEach(function (tr, idx) {
                if (idx >= startIdx && idx < endIdx) {
                    tr.style.display = "";
                }
            });

            if (totalMatched === 0 && rows.length > 0) {
                const tr = document.createElement("tr");
                tr.className = "realtime-empty-row";
                tr.innerHTML = '<td colspan="' + colCount + '" class="empty-row">Không tìm thấy khách hàng phù hợp.</td>';
                tbody.appendChild(tr);
            }

            if (!paginationBar || !paginationInfo || !paginationControls) return;

            if (totalMatched === 0) {
                paginationBar.style.display = "none";
                paginationControls.innerHTML = "";
                return;
            }

            paginationBar.style.display = "flex";
            paginationInfo.textContent =
                "Hiển thị " + (startIdx + 1) + "–" + Math.min(endIdx, totalMatched) +
                " / " + totalMatched + " khách hàng (Trang " + currentPage + "/" + totalPages + ")";

            paginationControls.innerHTML = "";
            paginationControls.appendChild(createPageBtn("Trước", currentPage - 1, false, currentPage === 1));

            for (let p = 1; p <= totalPages; p++) {
                paginationControls.appendChild(createPageBtn(String(p), p, p === currentPage, false));
            }

            paginationControls.appendChild(createPageBtn("Sau", currentPage + 1, false, currentPage === totalPages));
        }

        searchInput.addEventListener("input", function () {
            clearTimeout(timer);
            timer = setTimeout(function () {
                currentPage = 1;
                capNhatBang();
            }, 100);
        });

        searchInput.addEventListener("keydown", function (e) {
            if (e.key === "Escape") {
                searchInput.value = "";
                currentPage = 1;
                capNhatBang();
            }
        });

        capNhatBang();
    })();
</script>
</body>
</html>