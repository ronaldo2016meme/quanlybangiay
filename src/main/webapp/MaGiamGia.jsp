<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="fn" uri="jakarta.tags.functions" %>
<%@ include file="slidebar.jspf" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Quản Lý Mã Giảm Giá - AH9 Shoes</title>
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
        .btn-detail {
            padding: 6px 10px;
            border-radius: 6px;
            font-size: 12px;
            font-weight: bold;
            background-color: #e0f2fe;
            color: #0369a1;
            border: none;
            cursor: pointer;
            margin-right: 4px;
        }
        .btn-detail:hover {
            background-color: #bae6fd;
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
            overflow-x: auto;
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
            max-width: 780px;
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

        /* Lưới hiển thị chi tiết mã giảm giá */
        .detail-grid {
            display: grid;
            grid-template-columns: repeat(2, minmax(0, 1fr));
            gap: 12px;
            margin-bottom: 16px;
        }
        .detail-item {
            background: #f4faf8;
            border: 1px solid #dcebe8;
            border-radius: 8px;
            padding: 10px 12px;
        }
        .detail-item.full-width {
            grid-column: 1 / -1;
        }
        .detail-label {
            font-size: 12px;
            color: #52736f;
            margin-bottom: 4px;
        }
        .detail-value {
            font-size: 14px;
            font-weight: 600;
            color: #102a27;
            word-break: break-word;
        }
    </style>
</head>
<body>

<c:set var="chucVu" value="${fn:toLowerCase(sessionScope.userLogin.tenChucVu)}" />
<c:set var="isQuanLy" value="${fn:contains(chucVu, 'quản lý') or fn:contains(chucVu, 'quan ly') or fn:contains(chucVu, 'admin')}" />
<div class="main-wrapper">
    <div class="topbar">
        <h2>Quản Lý Mã Giảm Giá</h2>
        <div><strong>Tổng mã giảm giá:</strong> ${not empty ListMaGiamGia ? ListMaGiamGia.size() : 0}</div>
    </div>

    <div class="container">
        <div class="card-box">
            <div class="toolbar" style="margin-bottom: 14px;">
                <h3>Danh Sách Mã Giảm Giá</h3>
                <div style="display:flex; gap:8px; flex-wrap:wrap; align-items:center;">
                    <form action="${pageContext.request.contextPath}/MaGiamGia" method="GET" style="display:flex; gap:8px; flex-wrap:wrap; margin:0;">
                        <input type="text" id="mggSearchInput" name="keyword" value="${param.keyword}" placeholder="Tìm mã code hoặc tên...">
                        <button type="submit" class="btn-primary">Tìm kiếm</button>
                    </form>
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
                        <th>Trạng thái</th>
                        <th>Thao tác</th>
                    </tr>
                    </thead>
                    <tbody>
                    <c:choose>
                        <c:when test="${not empty ListMaGiamGia}">
                            <c:forEach items="${ListMaGiamGia}" var="maGiamGia">
                                <tr>
                                    <td>${maGiamGia.maMGG}</td>
                                    <td>${maGiamGia.maCode}</td>
                                    <td>${maGiamGia.tenMGG}</td>
                                    <td>${maGiamGia.phanTramGiam}%</td>
                                    <td>${maGiamGia.trangThai}</td>
                                    <td>
                                        <button type="button"
                                                class="btn-detail"
                                                data-ma-mgg="${fn:escapeXml(maGiamGia.maMGG)}"
                                                data-ma-code="${fn:escapeXml(maGiamGia.maCode)}"
                                                data-ten-mgg="${fn:escapeXml(maGiamGia.tenMGG)}"
                                                data-phan-tram-giam="${fn:escapeXml(maGiamGia.phanTramGiam)}"
                                                data-ngay-bat-dau="${fn:escapeXml(maGiamGia.ngayBatDau)}"
                                                data-ngay-ket-thuc="${fn:escapeXml(maGiamGia.ngayKetThuc)}"
                                                data-so-luong-ton="${fn:escapeXml(maGiamGia.soLuongTon)}"
                                                data-trang-thai="${fn:escapeXml(maGiamGia.trangThai)}"
                                                data-dieu-kien="${fn:escapeXml(maGiamGia.dieuKien)}"
                                                onclick="openMaGiamGiaDetailModal(this)">
                                            Chi tiết
                                        </button>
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
                                <td colspan="6" class="empty-row">Chưa có dữ liệu mã giảm giá.</td>
                            </tr>
                        </c:otherwise>
                    </c:choose>
                    </tbody>
                </table>
            </div>
        </div>
    </div>
</div>

<!-- Pop-up Chi Tiết Mã Giảm Giá -->
<div id="maGiamGiaDetailModal" class="modal-backdrop" onclick="handleBackdropClick(event, 'maGiamGiaDetailModal')">
    <div class="modal-dialog">
        <div class="modal-header">
            <h3>Chi Tiết Mã Giảm Giá</h3>
            <button type="button" class="modal-close" onclick="closeMaGiamGiaDetailModal()" aria-label="Đóng">×</button>
        </div>
        <div class="modal-body">
            <div class="detail-grid">
                <div class="detail-item">
                    <div class="detail-label">Tên mã giảm giá</div>
                    <div class="detail-value" id="dtTenMGG">—</div>
                </div>
                <div class="detail-item">
                    <div class="detail-label">Số lượng</div>
                    <div class="detail-value" id="dtSoLuongTon">—</div>
                </div>
                <div class="detail-item">
                    <div class="detail-label">Ngày bắt đầu</div>
                    <div class="detail-value" id="dtNgayBatDau">—</div>
                </div>
                <div class="detail-item">
                    <div class="detail-label">Ngày kết thúc</div>
                    <div class="detail-value" id="dtNgayKetThuc">—</div>
                </div>
                <div class="detail-item full-width">
                    <div class="detail-label">Điều kiện</div>
                    <div class="detail-value" id="dtDieuKien">—</div>
                </div>
            </div>

            <div class="modal-footer">
                <button type="button" class="btn-secondary" onclick="closeMaGiamGiaDetailModal()">Đóng</button>
                <button type="button" class="btn-primary" onclick="switchDetailToEdit()">Sửa mã giảm giá</button>
            </div>
        </div>
    </div>
</div>

<!-- Pop-up Thêm / Cập Nhật Mã Giảm Giá -->
<div id="maGiamGiaModal" class="modal-backdrop ${not empty maGiamGiaEdit ? 'is-open' : ''}" onclick="handleBackdropClick(event, 'maGiamGiaModal')">
    <div class="modal-dialog">
        <div class="modal-header">
            <h3 id="maGiamGiaModalTitle">${not empty maGiamGiaEdit ? 'Cập Nhật Mã Giảm Giá' : 'Thêm Mã Giảm Giá Mới'}</h3>
            <button type="button" class="modal-close" onclick="closeMaGiamGiaModal()" aria-label="Đóng">×</button>
        </div>
        <form id="maGiamGiaForm" action="${pageContext.request.contextPath}/MaGiamGia" method="POST">
            <div class="modal-body">
                <input type="hidden" id="mggAction" name="action" value="${not empty maGiamGiaEdit ? 'update' : 'add'}">
                <input type="hidden" id="mggMaMGG" name="maMGG" value="${maGiamGiaEdit.maMGG}">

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
                        <input type="number" step="0.1" id="mggPhanTramGiam" name="phanTramGiam" value="${maGiamGiaEdit.phanTramGiam}" min="0" max="100" required>
                    </div>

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
                        <input type="number" id="mggSoLuongTon" name="soLuongTon" value="${maGiamGiaEdit.soLuongTon}" min="0" required>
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
    const mggModal = document.getElementById("maGiamGiaModal");
    const mggDetailModal = document.getElementById("maGiamGiaDetailModal");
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

    let currentDetailBtn = null;

    function openMaGiamGiaDetailModal(btn) {
        currentDetailBtn = btn;
        document.getElementById("dtTenMGG").textContent = btn.dataset.tenMgg || "—";
        document.getElementById("dtSoLuongTon").textContent = btn.dataset.soLuongTon || "—";
        document.getElementById("dtNgayBatDau").textContent = (btn.dataset.ngayBatDau || "").slice(0, 10) || "—";
        document.getElementById("dtNgayKetThuc").textContent = (btn.dataset.ngayKetThuc || "").slice(0, 10) || "—";
        document.getElementById("dtDieuKien").textContent = btn.dataset.dieuKien || "—";
        mggDetailModal.classList.add("is-open");
    }

    function closeMaGiamGiaDetailModal() {
        mggDetailModal.classList.remove("is-open");
    }

    function switchDetailToEdit() {
        closeMaGiamGiaDetailModal();
        if (currentDetailBtn) {
            openMaGiamGiaEditModal(currentDetailBtn);
        }
    }

    function openMaGiamGiaAddModal() {
        mggModalTitle.textContent = "Thêm Mã Giảm Giá Mới";
        mggAction.value = "add";
        mggMaMGG.value = "";
        mggMaCode.value = "";
        mggTenMGG.value = "";
        mggPhanTramGiam.value = "";

        mggNgayBatDauGroup.style.display = "none";
        mggNgayKetThucGroup.style.display = "none";
        mggNgayBatDau.required = false;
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

    function openMaGiamGiaEditModal(btn) {
        mggModalTitle.textContent = "Cập Nhật Mã Giảm Giá";
        mggAction.value = "update";
        mggMaMGG.value = btn.dataset.maMgg || "";
        mggMaCode.value = btn.dataset.maCode || "";
        mggTenMGG.value = btn.dataset.tenMgg || "";
        mggPhanTramGiam.value = btn.dataset.phanTramGiam || "";

        mggNgayBatDauGroup.style.display = "block";
        mggNgayKetThucGroup.style.display = "block";
        mggNgayBatDau.required = true;
        mggNgayKetThuc.required = true;
        mggNgayBatDau.value = (btn.dataset.ngayBatDau || "").slice(0, 10);
        mggNgayKetThuc.value = (btn.dataset.ngayKetThuc || "").slice(0, 10);

        mggSoLuongTon.value = btn.dataset.soLuongTon || "";
        mggTrangThai.value = btn.dataset.trangThai || "Đang diễn ra";
        mggDieuKien.value = btn.dataset.dieuKien || "";
        mggSubmitBtn.textContent = "Lưu cập nhật";
        mggModal.classList.add("is-open");
        mggMaCode.focus();
    }

    function closeMaGiamGiaModal() {
        mggModal.classList.remove("is-open");
    }

    function handleBackdropClick(event, modalId) {
        if (event.target && event.target.id === modalId) {
            if (modalId === "maGiamGiaDetailModal") {
                closeMaGiamGiaDetailModal();
            } else {
                closeMaGiamGiaModal();
            }
        }
    }

    document.addEventListener("keydown", function (e) {
        if (e.key === "Escape") {
            closeMaGiamGiaModal();
            closeMaGiamGiaDetailModal();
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
        const searchInput = document.getElementById("mggSearchInput");
        const tbody = document.querySelector("table tbody");
        if (!searchInput || !tbody) return;

        const rows = Array.from(tbody.querySelectorAll("tr")).filter(function (tr) {
            return !tr.classList.contains("empty-row");
        });
        const colCount = rows.length > 0 ? rows[0].children.length : 6;
        let timer = null;

        const form = searchInput.closest("form");
        if (form) {
            form.addEventListener("submit", function (e) {
                e.preventDefault();
                locRealtime();
            });
        }

        function locRealtime() {
            const keywords = boDauTiengViet(searchInput.value).split(/\s+/).filter(Boolean);
            const oldEmpty = tbody.querySelector(".realtime-empty-row");
            if (oldEmpty) oldEmpty.remove();

            let hien = 0;
            rows.forEach(function (tr) {
                let raw = tr.textContent || "";
                tr.querySelectorAll("button").forEach(function (btn) {
                    raw += " " + Object.values(btn.dataset).join(" ");
                });
                const haystack = boDauTiengViet(raw);
                const khop = keywords.every(function (kw) {
                    return haystack.includes(kw);
                });
                tr.style.display = khop ? "" : "none";
                if (khop) hien++;
            });

            if (hien === 0 && rows.length > 0) {
                const tr = document.createElement("tr");
                tr.className = "realtime-empty-row";
                tr.innerHTML = '<td colspan="' + colCount + '" class="empty-row">Không tìm thấy mã giảm giá phù hợp.</td>';
                tbody.appendChild(tr);
            }
        }

        searchInput.addEventListener("input", function () {
            clearTimeout(timer);
            timer = setTimeout(locRealtime, 100);
        });

        searchInput.addEventListener("keydown", function (e) {
            if (e.key === "Escape") {
                searchInput.value = "";
                locRealtime();
            }
        });
    })();
</script>
</body>
</html>