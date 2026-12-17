<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="fn" uri="jakarta.tags.functions" %>
<%@ include file="slidebar.jspf" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Chi Tiết Sản Phẩm - AH9 Shoes</title>
    <style>
        *, *::before, *::after { box-sizing: border-box; }
        body {
            font-family: Arial, sans-serif;
            margin: 0;
            background-color: #f4f8f7;
            color: #102a27;
            display: flex;
            min-height: 100vh;
            overflow-x: hidden;
        }
        /* ================= NỘI DUNG CHÍNH BÊN PHẢI ================= */
        .main-wrapper {
            flex: 1;
            display: flex;
            flex-direction: column;
            min-width: 0;
            overflow-x: hidden;
        }
        .topbar {
            background-color: #ffffff;
            padding: 14px 28px;
            border-bottom: 1px solid #d5e5e2;
            display: flex;
            justify-content: space-between;
            align-items: center;
            gap: 12px;
        }
        .topbar h2 {
            margin: 0;
            font-size: 18px;
            color: #115E59;
        }
        .container {
            max-width: 1400px;
            width: 100%;
            margin: 24px auto;
            padding: 0 20px;
        }
        .card-box {
            background: #ffffff;
            border-radius: 12px;
            padding: 22px;
            box-shadow: 0 4px 14px rgba(17, 94, 89, 0.06);
            border: 1px solid #dcebe8;
            min-width: 0;
        }
        .alert-success {
            background-color: #dcfce7;
            border: 1px solid #86efac;
            color: #166534;
            padding: 10px 14px;
            border-radius: 8px;
            font-size: 13px;
            font-weight: 600;
            margin-bottom: 16px;
        }
        .alert-error {
            background-color: #fee2e2;
            border: 1px solid #fca5a5;
            color: #991b1b;
            padding: 10px 14px;
            border-radius: 8px;
            font-size: 13px;
            font-weight: 600;
            margin-bottom: 16px;
        }
        /* Lưới 2 cột: bên trái là ảnh giày, bên phải là thông tin & chọn size/màu */
        .detail-layout {
            display: grid;
            grid-template-columns: 340px minmax(0, 1fr);
            gap: 24px;
            align-items: start;
        }
        .detail-layout > div {
            min-width: 0;
        }
        .shoe-img-box {
            width: 100%;
            aspect-ratio: 1 / 1;
            background-color: #f6faf9;
            border: 1px solid #dcebe8;
            border-radius: 12px;
            display: flex;
            align-items: center;
            justify-content: center;
            padding: 16px;
            overflow: hidden;
        }
        .shoe-img-box img {
            max-width: 100%;
            max-height: 100%;
            object-fit: contain;
            display: block;
        }
        .product-name {
            margin: 0 0 8px;
            font-size: 22px;
            font-weight: 700;
            color: #102a27;
        }
        .product-sub {
            font-size: 14px;
            color: #52736f;
            margin-bottom: 12px;
        }
        .product-price {
            font-size: 20px;
            font-weight: 700;
            color: #0F766E;
            margin-bottom: 6px;
        }
        .sub-price {
            font-size: 13px;
            color: #52736f;
            margin-bottom: 14px;
        }
        .product-desc {
            font-size: 14px;
            line-height: 1.55;
            color: #264642;
            background-color: #f4faf8;
            border: 1px solid #dcebe8;
            border-radius: 8px;
            padding: 12px;
            margin-bottom: 18px;
        }
        /* Style các nút chọn Size và Màu sắc */
        .option-block {
            margin-bottom: 18px;
        }
        .option-label {
            display: block;
            font-size: 13px;
            font-weight: 700;
            color: #115E59;
            margin-bottom: 8px;
        }
        .option-list {
            display: flex;
            flex-wrap: wrap;
            gap: 8px;
        }
        .option-btn {
            padding: 8px 14px;
            border: 1px solid #b8d4cf;
            border-radius: 8px;
            background-color: #ffffff;
            color: #102a27;
            font-size: 13px;
            font-weight: 600;
            cursor: pointer;
            transition: 0.15s;
        }
        .option-btn:hover:not(:disabled) {
            border-color: #0F766E;
            color: #0F766E;
            background-color: #f4faf8;
        }
        .option-btn.active {
            background-color: #0F766E;
            border-color: #0F766E;
            color: #ffffff;
        }
        .option-btn:disabled {
            background-color: #eef3f2;
            border-color: #dce5e3;
            color: #94a3b8;
            cursor: not-allowed;
            text-decoration: line-through;
        }
        .option-btn.sold-out:not(:disabled) {
            background-color: #fef2f2;
            border-color: #fecaca;
            color: #b91c1c;
            text-decoration: line-through;
        }
        .option-btn.sold-out.active:not(:disabled) {
            background-color: #dc2626;
            border-color: #dc2626;
            color: #ffffff;
            text-decoration: line-through;
        }
        .stock-info {
            font-size: 13px;
            font-weight: 600;
            margin-bottom: 16px;
            line-height: 1.5;
        }
        .stock-ok { color: #0F766E; }
        .stock-out { color: #dc2626; }
        /* Khung form thêm & sửa biến thể cho Quản lý */
        .edit-variant-box {
            margin-top: 16px;
            padding-top: 16px;
            border-top: 1px solid #dcebe8;
            min-width: 0;
        }
        .edit-variant-title {
            font-size: 14px;
            font-weight: 700;
            color: #115E59;
            margin-bottom: 10px;
            display: flex;
            justify-content: space-between;
            align-items: center;
            flex-wrap: wrap;
            gap: 8px;
        }
        .multi-select-box {
            background-color: #f4faf8;
            border: 1px solid #dcebe8;
            border-radius: 10px;
            padding: 12px;
            margin-bottom: 12px;
        }
        .multi-select-header {
            display: flex;
            justify-content: space-between;
            align-items: center;
            flex-wrap: wrap;
            gap: 8px;
            margin-bottom: 10px;
        }
        .multi-select-header label {
            font-size: 12.5px;
            font-weight: 700;
            color: #115E59;
            margin: 0;
        }
        .quick-actions {
            display: flex;
            flex-wrap: wrap;
            gap: 6px;
        }
        .btn-mini {
            padding: 4px 9px;
            border-radius: 6px;
            border: 1px solid #b8d4cf;
            background-color: #ffffff;
            color: #115E59;
            font-size: 11.5px;
            font-weight: 700;
            cursor: pointer;
        }
        .btn-mini:hover {
            background-color: #ccfbf1;
            border-color: #0F766E;
        }
        .chip-checkbox-grid {
            display: flex;
            flex-wrap: wrap;
            gap: 8px;
        }
        .select-chip {
            display: inline-flex;
            align-items: center;
            gap: 6px;
            padding: 6px 11px;
            border: 1px solid #b8d4cf;
            border-radius: 8px;
            background-color: #ffffff;
            color: #102a27;
            font-size: 12.5px;
            font-weight: 600;
            cursor: pointer;
            user-select: none;
        }
        .select-chip:has(input:checked) {
            background-color: #ccfbf1;
            border-color: #0F766E;
            color: #115E59;
        }
        .select-chip input[type="checkbox"] {
            accent-color: #0F766E;
            margin: 0;
            cursor: pointer;
        }
        /* Bảng biến thể được chọn - vừa khít chiều ngang, không cuộn ngang */
        .variant-matrix-panel {
            display: none;
            margin-bottom: 14px;
            padding: 12px;
            background-color: #f9fcfe;
            border: 1px solid #cfe3df;
            border-radius: 10px;
            width: 100%;
            max-width: 100%;
        }
        .variant-matrix-panel.show {
            display: block;
        }
        .bulk-bar {
            display: grid;
            grid-template-columns: repeat(3, minmax(0, 1fr)) auto;
            gap: 10px;
            align-items: end;
            margin-bottom: 12px;
            padding: 10px;
            background-color: #ffffff;
            border: 1px solid #dcebe8;
            border-radius: 8px;
        }
        .bulk-bar label {
            display: block;
            font-size: 12px;
            font-weight: 600;
            color: #264642;
            margin-bottom: 4px;
        }
        .bulk-bar input,
        .vt-cell-input,
        .vt-cell-select {
            width: 100%;
            min-width: 0;
            padding: 6px 7px;
            border: 1px solid #b8d4cf;
            border-radius: 7px;
            font-size: 12px;
            color: #102a27;
            background-color: #ffffff;
        }
        .bulk-bar input:focus,
        .vt-cell-input:focus,
        .vt-cell-select:focus {
            outline: none;
            border-color: #0F766E;
        }
        .vt-table-wrap {
            width: 100%;
            overflow-x: visible;
            background-color: #ffffff;
            border: 1px solid #dcebe8;
            border-radius: 8px;
        }
        table.vt-matrix-table {
            width: 100%;
            table-layout: fixed;
            border-collapse: collapse;
            font-size: 12px;
            min-width: 0;
        }
        table.vt-matrix-table thead th {
            background-color: #115E59;
            color: #ffffff;
            padding: 8px 8px;
            text-align: left;
            font-weight: 600;
            word-wrap: break-word;
        }
        table.vt-matrix-table tbody td {
            padding: 8px 8px;
            border-bottom: 1px solid #e6f0ee;
            vertical-align: middle;
            word-wrap: break-word;
        }
        table.vt-matrix-table tbody tr.is-duplicate {
            background-color: #fffbeb;
        }
        table.vt-matrix-table tbody tr:last-child td {
            border-bottom: none;
        }
        .vt-row-name {
            display: block;
            font-weight: 700;
            color: #102a27;
            line-height: 1.35;
        }
        .vt-row-sub {
            display: block;
            font-size: 11px;
            color: #52736f;
            font-weight: 400;
            margin-top: 2px;
            line-height: 1.3;
            word-break: break-word;
        }
        .vt-row-dup {
            display: block;
            font-size: 11px;
            color: #b45309;
            font-weight: 600;
            margin-top: 3px;
            line-height: 1.3;
        }
        .vt-row-img-wrap {
            display: flex;
            align-items: center;
            gap: 6px;
            min-width: 0;
        }
        .vt-row-thumb {
            width: 36px;
            height: 36px;
            object-fit: contain;
            background-color: #f6faf9;
            border: 1px solid #b8d4cf;
            border-radius: 6px;
            padding: 2px;
            flex-shrink: 0;
        }
        .vt-row-file-box {
            display: flex;
            flex-direction: column;
            gap: 2px;
            min-width: 0;
            flex: 1;
        }
        .vt-row-file {
            width: 100%;
            max-width: 100%;
            font-size: 11px;
        }
        .edit-variant-grid {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(150px, 1fr));
            gap: 10px;
            margin-bottom: 12px;
        }
        .edit-field label {
            display: block;
            font-size: 12px;
            font-weight: 600;
            color: #264642;
            margin-bottom: 4px;
        }
        .edit-field input,
        .edit-field select {
            width: 100%;
            padding: 8px 10px;
            border: 1px solid #b8d4cf;
            border-radius: 8px;
            font-size: 13px;
            color: #102a27;
            background-color: #ffffff;
        }
        .edit-field input:focus,
        .edit-field select:focus {
            outline: none;
            border-color: #0F766E;
        }
        .color-img-row {
            display: flex;
            align-items: center;
            gap: 12px;
            margin-bottom: 12px;
            padding: 10px 12px;
            background-color: #f4faf8;
            border: 1px solid #dcebe8;
            border-radius: 8px;
        }
        .color-img-thumb {
            width: 56px;
            height: 56px;
            object-fit: contain;
            background-color: #ffffff;
            border: 1px solid #b8d4cf;
            border-radius: 8px;
            padding: 4px;
            flex-shrink: 0;
        }
        .btn-primary {
            padding: 9px 16px;
            background-color: #0F766E;
            color: #ffffff;
            border: none;
            border-radius: 8px;
            cursor: pointer;
            font-weight: bold;
            font-size: 13px;
        }
        .btn-primary:hover:not(:disabled) {
            background-color: #115E59;
        }
        .btn-primary:disabled {
            background-color: #94a3b8;
            cursor: not-allowed;
        }
        .btn-secondary {
            padding: 8px 14px;
            background-color: #e6f2ef;
            color: #115E59;
            border: 1px solid #b8d4cf;
            border-radius: 8px;
            cursor: pointer;
            font-weight: bold;
            font-size: 13px;
            text-decoration: none;
            display: inline-block;
        }
        .btn-secondary:hover {
            background-color: #d2eae4;
        }
        .empty-box {
            text-align: center;
            color: #52736f;
            padding: 28px;
        }
        @media (max-width: 960px) {
            .detail-layout {
                grid-template-columns: 1fr;
            }
            .bulk-bar {
                grid-template-columns: 1fr;
            }
        }
    </style>
</head>
<body>
<c:set var="chucVu" value="${fn:toLowerCase(sessionScope.userLogin.tenChucVu)}" />
<c:set var="isQuanLy" value="${fn:contains(chucVu, 'quản lý') or fn:contains(chucVu, 'quan ly') or fn:contains(chucVu, 'admin')}" />
<div class="main-wrapper">
    <div class="topbar">
        <h2>Chi Tiết Sản Phẩm</h2>
        <a href="${pageContext.request.contextPath}/SanPham" class="btn-secondary">← Quay lại danh sách sản phẩm</a>
    </div>
    <div class="container">
        <div class="card-box">
            <c:if test="${param.added == '1'}">
                <div class="alert-success">
                    Thêm biến thể sản phẩm chi tiết thành công!
                    <c:if test="${not empty param.addedCount and param.addedCount != '0'}">
                        (Đã tạo ${param.addedCount} biến thể)
                    </c:if>
                </div>
            </c:if>
            <c:if test="${param.updated == '1'}">
                <div class="alert-success">Cập nhật biến thể sản phẩm thành công!</div>
            </c:if>
            <c:if test="${param.error == '1'}">
                <div class="alert-error">
                    Lưu biến thể thất bại! Vui lòng kiểm tra dữ liệu nhập hoặc log console trên server.
                </div>
            </c:if>
            <c:set var="targetMaSP" value="${not empty maSP ? fn:trim(maSP) : fn:trim(param.maSP)}" />
            <c:set var="sanPhamChon" value="${sanPham}" />
            <c:if test="${empty sanPhamChon}">
                <c:forEach items="${listSanPhamChiTiet}" var="item">
                    <c:if test="${empty sanPhamChon and not empty item.sanPham and fn:trim(item.sanPham.maSP) == targetMaSP}">
                        <c:set var="sanPhamChon" value="${item.sanPham}" />
                    </c:if>
                </c:forEach>
            </c:if>
            <c:choose>
                <c:when test="${not empty sanPhamChon}">
                    <div class="detail-layout">
                        <div class="shoe-img-box">
                            <img id="shoeImage"
                                 src="${pageContext.request.contextPath}/img/${sanPhamChon.anh}"
                                 alt="${sanPhamChon.tenSP}"
                                 onerror="this.onerror=null;this.src='${pageContext.request.contextPath}/img/AH9.png';">
                        </div>
                        <div>
                            <h1 class="product-name">${sanPhamChon.tenSP}</h1>
                            <div class="product-sub">
                                Mã SP: <strong>${sanPhamChon.maSP}</strong> |
                                Danh mục: <strong>${sanPhamChon.danhMucSanPham.tenDanhMuc}</strong> |
                                Chất liệu: <strong>${sanPhamChon.chatLieu.tenChatLieu}</strong>
                            </div>
                            <div class="product-price" id="priceDisplay">Liên hệ</div>
                            <div class="sub-price" id="importPriceDisplay"></div>
                            <div class="product-desc">${sanPhamChon.moTa}</div>
                            <div class="option-block">
                                <span class="option-label">Chọn Size:</span>
                                <div class="option-list" id="sizeList"></div>
                            </div>
                            <div class="option-block">
                                <span class="option-label">Chọn Màu:</span>
                                <div class="option-list" id="colorList"></div>
                            </div>
                            <div class="stock-info" id="stockStatus"></div>
                            <c:if test="${isQuanLy}">
                                <form action="${pageContext.request.contextPath}/SanPhamChiTiet" method="POST" enctype="multipart/form-data" id="addVariantForm" class="edit-variant-box" onsubmit="return validateMultiAddForm();">
                                    <input type="hidden" name="action" value="add">
                                    <input type="hidden" name="maSP" value="${sanPhamChon.maSP}">
                                    <input type="hidden" name="anhMau" id="addAnhMauHidden" value="">
                                    <div class="edit-variant-title">
                                        <span>Thêm Nhiều Biến Thể Nhanh (#${sanPhamChon.maSP})</span>
                                        <span id="comboSummaryLabel" style="font-size:12px;color:#0F766E;">0 màu × 0 size = 0 biến thể</span>
                                    </div>
                                    <div class="multi-select-box">
                                        <div class="multi-select-header">
                                            <label>Chọn 1 hoặc nhiều Màu sắc:</label>
                                            <div class="quick-actions">
                                                <button type="button" class="btn-mini" onclick="toggleAllColors(true)">Chọn tất cả màu</button>
                                                <button type="button" class="btn-mini" onclick="toggleAllColors(false)">Bỏ chọn màu</button>
                                            </div>
                                        </div>
                                        <div class="chip-checkbox-grid" id="addColorCheckboxGroup">
                                            <c:forEach items="${listMauSac}" var="ms">
                                                <label class="select-chip">
                                                    <input type="checkbox"
                                                           name="maMau"
                                                           value="${ms.maMau}"
                                                           data-color-name="${fn:escapeXml(fn:trim(ms.tenMau))}"
                                                           onchange="handleMultiColorChange()">
                                                    <span>${ms.tenMau}</span>
                                                </label>
                                            </c:forEach>
                                        </div>
                                    </div>
                                    <div class="multi-select-box">
                                        <div class="multi-select-header">
                                            <label>Chọn 1 hoặc nhiều Size:</label>
                                            <div class="quick-actions">
                                                <button type="button" class="btn-mini" onclick="selectCommonSizes()">Size 39–43</button>
                                                <button type="button" class="btn-mini" onclick="toggleAllSizes(true)">Chọn tất cả size</button>
                                                <button type="button" class="btn-mini" onclick="toggleAllSizes(false)">Bỏ chọn size</button>
                                            </div>
                                        </div>
                                        <div class="chip-checkbox-grid" id="addSizeCheckboxGroup">
                                            <c:forEach items="${listSize}" var="sz">
                                                <label class="select-chip">
                                                    <input type="checkbox"
                                                           name="maSize"
                                                           value="${sz.maSize}"
                                                           data-size-label="${fn:escapeXml(fn:trim(sz.tenSize))}"
                                                           onchange="updateComboSummary()">
                                                    <span>Size ${sz.tenSize}</span>
                                                </label>
                                            </c:forEach>
                                        </div>
                                    </div>
                                    <!-- BẢNG BIẾN THỂ ĐÃ CHỌN -->
                                    <div id="selectedVariantsTablePanel" class="variant-matrix-panel">
                                        <div class="bulk-bar">
                                            <div>
                                                <label for="bulkGiaBan">Giá bán chung (₫)</label>
                                                <input type="number" id="bulkGiaBan" min="0" step="any" placeholder="Nhập giá bán...">
                                            </div>
                                            <div>
                                                <label for="bulkGiaNhap">Giá nhập chung (₫)</label>
                                                <input type="number" id="bulkGiaNhap" min="0" step="any" placeholder="Nhập giá nhập...">
                                            </div>
                                            <div>
                                                <label for="bulkTonKho">Tồn kho mỗi biến thể</label>
                                                <input type="number" id="bulkTonKho" min="0" step="1" placeholder="Nhập tồn kho...">
                                            </div>
                                            <button type="button" class="btn-mini" style="padding:7px 12px;font-size:12px;" onclick="applyBulkToMatrixRows()">Áp dụng cho bảng</button>
                                        </div>
                                        <div class="vt-table-wrap">
                                            <table class="vt-matrix-table">
                                                <thead>
                                                <tr>
                                                    <th style="width: 22%;">Tên biến thể</th>
                                                    <th style="width: 14%;">Giá bán (₫)</th>
                                                    <th style="width: 14%;">Giá nhập (₫)</th>
                                                    <th style="width: 10%;">Tồn kho</th>
                                                    <th style="width: 26%;">Ảnh</th>
                                                    <th style="width: 14%;">Trạng thái</th>
                                                </tr>
                                                </thead>
                                                <tbody id="selectedVariantsMatrixBody"></tbody>
                                            </table>
                                        </div>
                                    </div>
                                    <button type="submit" id="btnAddMultiVariant" class="btn-primary">Lưu các biến thể đã chọn</button>
                                </form>
                                <form action="${pageContext.request.contextPath}/SanPhamChiTiet" method="POST" enctype="multipart/form-data" id="editVariantForm" class="edit-variant-box">
                                    <input type="hidden" name="action" value="update">
                                    <input type="hidden" name="maSP" value="${sanPhamChon.maSP}">
                                    <input type="hidden" name="maSPCT" id="editMaSPCT">
                                    <input type="hidden" name="anhMau" id="editAnhMauHidden" value="">
                                    <div class="edit-variant-title">
                                        Sửa Biến Thể Đang Chọn (<span id="editVariantCodeLabel">-</span>)
                                    </div>
                                    <div class="edit-variant-grid">
                                        <div class="edit-field">
                                            <label for="editMaSize">Size</label>
                                            <select name="maSize" id="editMaSize">
                                                <c:forEach items="${listSize}" var="sz">
                                                    <option value="${sz.maSize}">Size ${sz.tenSize}</option>
                                                </c:forEach>
                                            </select>
                                        </div>
                                        <div class="edit-field">
                                            <label for="editMaMau">Màu sắc</label>
                                            <select name="maMau" id="editMaMau" onchange="syncFormColorPreview('edit')">
                                                <c:forEach items="${listMauSac}" var="ms">
                                                    <option value="${ms.maMau}">${ms.tenMau}</option>
                                                </c:forEach>
                                            </select>
                                        </div>
                                        <div class="edit-field">
                                            <label for="editGiaBan">Giá bán (₫)</label>
                                            <input type="number" name="giaBan" id="editGiaBan" min="0" step="any" required>
                                        </div>
                                        <div class="edit-field">
                                            <label for="editGiaNhap">Giá nhập (₫)</label>
                                            <input type="number" name="giaNhap" id="editGiaNhap" min="0" step="any" required>
                                        </div>
                                        <div class="edit-field">
                                            <label for="editSoLuongTon">Tồn kho</label>
                                            <input type="number" name="soLuongTon" id="editSoLuongTon" min="0" required>
                                        </div>
                                        <div class="edit-field">
                                            <label for="editTrangThai">Trạng thái</label>
                                            <select name="trangThai" id="editTrangThai">
                                                <option value="Còn hàng">Còn hàng</option>
                                                <option value="Hết hàng">Hết hàng</option>
                                                <option value="Ngừng bán">Ngừng bán</option>
                                            </select>
                                        </div>
                                    </div>
                                    <div class="color-img-row">
                                        <img id="editColorPreview"
                                             src="${pageContext.request.contextPath}/img/${not empty sanPhamChon.anh ? sanPhamChon.anh : 'AH9.png'}"
                                             alt="Ảnh theo màu sửa biến thể"
                                             class="color-img-thumb"
                                             onerror="this.src='${pageContext.request.contextPath}/img/AH9.png';">
                                        <div style="flex:1; min-width:180px;">
                                            <label for="editAnhMauFile" style="display:block;font-size:12px;font-weight:700;color:#115E59;margin-bottom:4px;">
                                                Ảnh theo màu
                                            </label>
                                            <input type="file" name="anhMauFile" id="editAnhMauFile" accept="image/*" onchange="handleColorFileSelect('edit', this)" style="font-size:12px;">
                                            <small id="editColorImgName" style="display:block;color:#52736f;margin-top:3px;">
                                                Chọn tệp ảnh để cập nhật ảnh cho màu này
                                            </small>
                                        </div>
                                    </div>
                                    <button type="submit" id="saveVariantBtn" class="btn-primary">Lưu sửa biến thể</button>
                                </form>
                            </c:if>
                        </div>
                    </div>
                    <script>
                        const imgBasePath = "${pageContext.request.contextPath}/img/";
                        const defaultImage = "${sanPhamChon.anh}";
                        const currentProductId = "${not empty sanPhamChon ? sanPhamChon.maSP : param.maSP}".trim();
                        const productNameLower = "${fn:toLowerCase(sanPhamChon.tenSP)}";
                        const productDisplayName = "${fn:escapeXml(sanPhamChon.tenSP)}";
                        const isQuanLyUser = ${isQuanLy ? 'true' : 'false'};
                        const sizeNameMap = {
                            "1": "39",
                            "2": "40",
                            "3": "41",
                            "4": "42",
                            "5": "43",
                            "6": "44",
                            "7": "45"
                        };
                        const colorNameMap = {
                            "1": "Đỏ",
                            "2": "Xanh",
                            "3": "Đen",
                            "4": "Trắng",
                            "5": "Vàng Gold"
                        };
                        const productImageSets = [
                            {
                                match: () => productNameLower.includes("mercurial") || productNameLower.includes("cr7"),
                                colors: {
                                    "vàng gold": "mercurial_cr7_gold.jpg",
                                    "vang gold": "mercurial_cr7_gold.jpg",
                                    "vàng": "mercurial_cr7_gold.jpg",
                                    "vang": "mercurial_cr7_gold.jpg",
                                    "đỏ": "mercurial_cr7_red.jpg",
                                    "do": "mercurial_cr7_red.jpg"
                                }
                            },
                            {
                                match: () => productNameLower.includes("tiempo"),
                                colors: {
                                    "đen": "tiempo_tf_black.jpg",
                                    "den": "tiempo_tf_black.jpg",
                                    "trắng": "tiempo_tf_white.jpg",
                                    "trang": "tiempo_tf_white.jpg"
                                }
                            },
                            {
                                match: () => productNameLower.includes("runfalcon"),
                                colors: {
                                    "đen": "adidas_runfalcon_black.jpg",
                                    "den": "adidas_runfalcon_black.jpg",
                                    "trắng": "adidas_runfalcon_white.jpg",
                                    "trang": "adidas_runfalcon_white.jpg"
                                }
                            },
                            {
                                match: () => productNameLower.includes("samba"),
                                colors: {
                                    "đen": "adidas_samba_OG_black.jpg",
                                    "den": "adidas_samba_OG_black.jpg",
                                    "đỏ": "adidas_samba_OG_red.jpg",
                                    "do": "adidas_samba_OG_red.jpg",
                                    "trắng": "adidas_samba_OG_white.jpg",
                                    "trang": "adidas_samba_OG_white.jpg"
                                }
                            },
                            {
                                match: () => productNameLower.includes("hali1"),
                                colors: {
                                    "xanh": "puma_hali1_blue.jpg",
                                    "trắng": "puma_hali1_white.jpg",
                                    "trang": "puma_hali1_white.jpg"
                                }
                            }
                        ];
                        const customColorImages = {};
                        const uploadedColorExt = {};
                        const variantDraftMap = new Map();
                        const variants = [
                            <c:set var="firstItem" value="${true}" />
                            <c:forEach items="${listSanPhamChiTiet}" var="spct">
                            <c:if test="${not empty spct.sanPham and fn:trim(spct.sanPham.maSP) == targetMaSP}">
                            <c:if test="${not firstItem}">,</c:if>
                            {
                                id: "${spct.maSPCT}",
                                maSP: "${spct.sanPham.maSP}",
                                maMau: "${spct.mauSac.maMau}",
                                maSize: "${spct.size.maSize}",
                                tenSizeDb: "${fn:escapeXml(fn:trim(spct.size.tenSize))}",
                                tenMauDb: "${fn:escapeXml(fn:trim(spct.mauSac.tenMau))}",
                                giaBan: ${spct.giaBan != null ? spct.giaBan : 0},
                                giaNhap: ${spct.giaNhap != null ? spct.giaNhap : 0},
                                soLuongTon: ${spct.soLuongTon != null ? spct.soLuongTon : 0},
                                ngayTao: "${spct.ngayTao}",
                                trangThai: "${spct.trangThai}",
                                image: "${sanPhamChon.anh}"
                            }
                            <c:set var="firstItem" value="${false}" />
                            </c:if>
                            </c:forEach>
                        ].map(v => {
                            const rawSize = String(v.maSize || "").trim();
                            const tenSize = String(v.tenSizeDb || "").trim()
                                || sizeNameMap[rawSize]
                                || rawSize;
                            const rawMau = String(v.maMau || "").trim();
                            const tenMau = String(v.tenMauDb || "").trim()
                                || colorNameMap[rawMau]
                                || rawMau;
                            return { ...v, tenSize, tenMau };
                        });
                        function resolveCheckboxColorName(cb, maMau) {
                            const attrName = String(cb.getAttribute("data-color-name") || "").trim();
                            const labelEl = cb.closest("label");
                            const rawText = String(labelEl ? labelEl.textContent : "").trim();
                            const mapped = String(colorNameMap[maMau] || "").trim();
                            return attrName || rawText || mapped || ("Màu #" + maMau);
                        }
                        function resolveCheckboxSizeName(cb, maSize) {
                            const attrSize = String(cb.getAttribute("data-size-label") || "").trim();
                            const labelEl = cb.closest("label");
                            const rawText = String(labelEl ? labelEl.textContent : "").replace(/^size\s*/i, "").trim();
                            const mapped = String(sizeNameMap[maSize] || "").trim();
                            return attrSize || rawText || mapped || maSize;
                        }
                        function getColorCheckboxes() {
                            return Array.from(document.querySelectorAll('#addColorCheckboxGroup input[name="maMau"]'));
                        }
                        function getSizeCheckboxes() {
                            return Array.from(document.querySelectorAll('#addSizeCheckboxGroup input[name="maSize"]'));
                        }
                        function snapshotMatrixRows() {
                            document.querySelectorAll("#selectedVariantsMatrixBody tr[data-combo-key]").forEach(tr => {
                                const key = tr.dataset.comboKey;
                                variantDraftMap.set(key, {
                                    giaBan: tr.querySelector(".js-mx-giaban")?.value ?? "",
                                    giaNhap: tr.querySelector(".js-mx-gianhap")?.value ?? "",
                                    tonKho: tr.querySelector(".js-mx-tonkho")?.value ?? "0",
                                    trangThai: tr.querySelector(".js-mx-trangthai")?.value ?? "Còn hàng",
                                    previewSrc: tr.querySelector(".js-mx-thumb")?.src ?? "",
                                    fileName: tr.querySelector(".js-mx-filename")?.textContent ?? ""
                                });
                            });
                        }
                        function getDefaultVariantThumbForColor(maMau, tenMau) {
                            if (maMau && customColorImages[maMau] && customColorImages[maMau].startsWith("data:")) {
                                return customColorImages[maMau];
                            }
                            const uploaded = buildUploadedColorCandidates(maMau);
                            const preset = getPresetColorFileName(maMau, tenMau, defaultImage);
                            const fileName = uploaded[0] || preset || defaultImage || "AH9.png";
                            return imgBasePath + encodeURIComponent(fileName);
                        }
                        function findExistingVariant(maMau, maSize) {
                            return variants.find(v =>
                                String(v.maMau || "").trim() === String(maMau || "").trim() &&
                                String(v.maSize || "").trim() === String(maSize || "").trim()
                            ) || null;
                        }
                        function renderSelectedVariantsMatrix() {
                            snapshotMatrixRows();
                            const checkedColors = getColorCheckboxes().filter(cb => cb.checked);
                            const checkedSizes = getSizeCheckboxes().filter(cb => cb.checked);
                            const panelEl = document.getElementById("selectedVariantsTablePanel");
                            const tbodyEl = document.getElementById("selectedVariantsMatrixBody");
                            if (!panelEl || !tbodyEl) return;
                            const combos = [];
                            checkedColors.forEach(cCb => {
                                const maMau = String(cCb.value || "").trim();
                                if (!maMau) return;
                                const tenMau = resolveCheckboxColorName(cCb, maMau);
                                checkedSizes.forEach(sCb => {
                                    const maSize = String(sCb.value || "").trim();
                                    if (!maSize) return;
                                    const tenSize = resolveCheckboxSizeName(sCb, maSize);
                                    combos.push({
                                        key: maMau + "_" + maSize,
                                        maMau,
                                        tenMau,
                                        maSize,
                                        tenSize
                                    });
                                });
                            });
                            if (combos.length === 0) {
                                panelEl.classList.remove("show");
                                tbodyEl.innerHTML = "";
                                return;
                            }
                            panelEl.classList.add("show");
                            tbodyEl.innerHTML = "";
                            const sharedBan = document.getElementById("bulkGiaBan")?.value ?? "";
                            const sharedNhap = document.getElementById("bulkGiaNhap")?.value ?? "";
                            const sharedTon = document.getElementById("bulkTonKho")?.value ?? "";
                            const spTitle = (productDisplayName && productDisplayName.trim())
                                ? productDisplayName.trim()
                                : ("SP #" + currentProductId);
                            combos.forEach(item => {
                                const existingVar = findExistingVariant(item.maMau, item.maSize);
                                const saved = variantDraftMap.get(item.key) || {};
                                const giaBanVal = saved.giaBan !== undefined && saved.giaBan !== ""
                                    ? saved.giaBan
                                    : (sharedBan !== "" ? sharedBan : (existingVar && existingVar.giaBan > 0 ? existingVar.giaBan : ""));
                                const giaNhapVal = saved.giaNhap !== undefined && saved.giaNhap !== ""
                                    ? saved.giaNhap
                                    : (sharedNhap !== "" ? sharedNhap : (existingVar && existingVar.giaNhap > 0 ? existingVar.giaNhap : ""));
                                const tonKhoVal = saved.tonKho !== undefined && saved.tonKho !== ""
                                    ? saved.tonKho
                                    : (sharedTon !== "" ? sharedTon : "0");
                                const trangThaiVal = saved.trangThai || (existingVar ? existingVar.trangThai : "Còn hàng") || "Còn hàng";
                                const thumbSrc = saved.previewSrc || getDefaultVariantThumbForColor(item.maMau, item.tenMau);
                                const fileHint = saved.fileName || "Ảnh theo màu / mặc định";
                                const tr = document.createElement("tr");
                                tr.setAttribute("data-combo-key", item.key);
                                if (existingVar) {
                                    tr.classList.add("is-duplicate");
                                }
                                const tdName = document.createElement("td");
                                const nameSpan = document.createElement("span");
                                nameSpan.className = "vt-row-name";
                                nameSpan.textContent = spTitle + " - " + item.tenMau + " - Size " + item.tenSize;
                                const subSpan = document.createElement("span");
                                subSpan.className = "vt-row-sub";
                                subSpan.textContent = "Màu: " + item.tenMau + " | Size: " + item.tenSize;
                                const hKey = document.createElement("input");
                                hKey.type = "hidden";
                                hKey.name = "variantComboKey";
                                hKey.value = item.key;
                                const hMau = document.createElement("input");
                                hMau.type = "hidden";
                                hMau.name = "variantMaMau";
                                hMau.value = item.maMau;
                                const hSize = document.createElement("input");
                                hSize.type = "hidden";
                                hSize.name = "variantMaSize";
                                hSize.value = item.maSize;
                                tdName.append(nameSpan, subSpan, hKey, hMau, hSize);
                                if (existingVar) {
                                    const dupSpan = document.createElement("span");
                                    dupSpan.className = "vt-row-dup";
                                    dupSpan.textContent = "Đã có (SPCT #" + existingVar.id + ", tồn: " + existingVar.soLuongTon + ") - cập nhật khi lưu";
                                    tdName.appendChild(dupSpan);
                                }
                                const tdBan = document.createElement("td");
                                const inpBan = document.createElement("input");
                                inpBan.type = "number";
                                inpBan.name = "variantGiaBan";
                                inpBan.className = "vt-cell-input js-mx-giaban";
                                inpBan.min = "0";
                                inpBan.step = "any";
                                inpBan.value = giaBanVal;
                                inpBan.placeholder = "0";
                                tdBan.appendChild(inpBan);
                                const tdNhap = document.createElement("td");
                                const inpNhap = document.createElement("input");
                                inpNhap.type = "number";
                                inpNhap.name = "variantGiaNhap";
                                inpNhap.className = "vt-cell-input js-mx-gianhap";
                                inpNhap.min = "0";
                                inpNhap.step = "any";
                                inpNhap.value = giaNhapVal;
                                inpNhap.placeholder = "0";
                                tdNhap.appendChild(inpNhap);
                                const tdTon = document.createElement("td");
                                const inpTon = document.createElement("input");
                                inpTon.type = "number";
                                inpTon.name = "variantSoLuongTon";
                                inpTon.className = "vt-cell-input js-mx-tonkho";
                                inpTon.min = "0";
                                inpTon.step = "1";
                                inpTon.value = tonKhoVal;
                                tdTon.appendChild(inpTon);
                                const tdImg = document.createElement("td");
                                const imgWrap = document.createElement("div");
                                imgWrap.className = "vt-row-img-wrap";
                                const thumbImg = document.createElement("img");
                                thumbImg.src = thumbSrc;
                                thumbImg.alt = "Ảnh biến thể";
                                thumbImg.className = "vt-row-thumb js-mx-thumb";
                                thumbImg.onerror = function () {
                                    this.onerror = null;
                                    this.src = imgBasePath + "AH9.png";
                                };
                                const fileBox = document.createElement("div");
                                fileBox.className = "vt-row-file-box";
                                const fileInp = document.createElement("input");
                                fileInp.type = "file";
                                fileInp.name = "variantAnhFile_" + item.key;
                                fileInp.accept = "image/*";
                                fileInp.className = "vt-row-file";
                                fileInp.addEventListener("change", function () {
                                    previewMatrixRowImage(this);
                                });
                                const fileNameSpan = document.createElement("span");
                                fileNameSpan.className = "vt-row-sub js-mx-filename";
                                fileNameSpan.textContent = fileHint;
                                fileBox.append(fileInp, fileNameSpan);
                                imgWrap.append(thumbImg, fileBox);
                                tdImg.appendChild(imgWrap);
                                const tdStatus = document.createElement("td");
                                const selStatus = document.createElement("select");
                                selStatus.name = "variantTrangThai";
                                selStatus.className = "vt-cell-select js-mx-trangthai";
                                ["Còn hàng", "Hết hàng", "Ngừng bán"].forEach(stText => {
                                    const opt = document.createElement("option");
                                    opt.value = stText;
                                    opt.textContent = stText;
                                    if (trangThaiVal === stText) {
                                        opt.selected = true;
                                    }
                                    selStatus.appendChild(opt);
                                });
                                tdStatus.appendChild(selStatus);
                                tr.append(tdName, tdBan, tdNhap, tdTon, tdImg, tdStatus);
                                tbodyEl.appendChild(tr);
                            });
                        }
                        function previewMatrixRowImage(fileInput) {
                            const tr = fileInput.closest("tr");
                            if (!tr || !fileInput.files || !fileInput.files[0]) return;
                            const file = fileInput.files[0];
                            const thumbEl = tr.querySelector(".js-mx-thumb");
                            const nameEl = tr.querySelector(".js-mx-filename");
                            if (nameEl) nameEl.textContent = file.name;
                            const reader = new FileReader();
                            reader.onload = function (ev) {
                                if (thumbEl) thumbEl.src = ev.target.result;
                            };
                            reader.readAsDataURL(file);
                        }
                        function applyBulkToMatrixRows() {
                            const banVal = document.getElementById("bulkGiaBan")?.value ?? "";
                            const nhapVal = document.getElementById("bulkGiaNhap")?.value ?? "";
                            const tonVal = document.getElementById("bulkTonKho")?.value ?? "";
                            const addBanEl = document.getElementById("addGiaBan");
                            const addNhapEl = document.getElementById("addGiaNhap");
                            const addTonEl = document.getElementById("addSoLuongTon");
                            if (banVal !== "" && addBanEl) addBanEl.value = banVal;
                            if (nhapVal !== "" && addNhapEl) addNhapEl.value = nhapVal;
                            if (tonVal !== "" && addTonEl) addTonEl.value = tonVal;
                            document.querySelectorAll("#selectedVariantsMatrixBody tr[data-combo-key]").forEach(tr => {
                                if (banVal !== "") {
                                    const el = tr.querySelector(".js-mx-giaban");
                                    if (el) el.value = banVal;
                                }
                                if (nhapVal !== "") {
                                    const el = tr.querySelector(".js-mx-gianhap");
                                    if (el) el.value = nhapVal;
                                }
                                if (tonVal !== "") {
                                    const el = tr.querySelector(".js-mx-tonkho");
                                    if (el) el.value = tonVal;
                                }
                            });
                        }
                        function updateComboSummary() {
                            const colorCount = getColorCheckboxes().filter(cb => cb.checked).length;
                            const sizeCount = getSizeCheckboxes().filter(cb => cb.checked).length;
                            const total = colorCount * sizeCount;
                            const summaryEl = document.getElementById("comboSummaryLabel");
                            const btnEl = document.getElementById("btnAddMultiVariant");
                            if (summaryEl) {
                                summaryEl.textContent = colorCount + " màu × " + sizeCount + " size = " + total + " biến thể";
                            }
                            if (btnEl) {
                                btnEl.textContent = total > 0
                                    ? ("Lưu " + total + " biến thể đã chọn")
                                    : "Lưu các biến thể đã chọn";
                            }
                            renderSelectedVariantsMatrix();
                        }
                        function handleMultiColorChange() {
                            syncFormColorPreview("add");
                            updateComboSummary();
                        }
                        function toggleAllColors(checked) {
                            getColorCheckboxes().forEach(cb => {
                                cb.checked = checked;
                            });
                            handleMultiColorChange();
                        }
                        function toggleAllSizes(checked) {
                            getSizeCheckboxes().forEach(cb => {
                                cb.checked = checked;
                            });
                            updateComboSummary();
                        }
                        function selectCommonSizes() {
                            const common = ["39", "40", "41", "42", "43"];
                            getSizeCheckboxes().forEach(cb => {
                                const label = String(cb.getAttribute("data-size-label") || cb.value || "").trim();
                                cb.checked = common.includes(label);
                            });
                            updateComboSummary();
                        }
                        function validateMultiAddForm() {
                            const colorCount = getColorCheckboxes().filter(cb => cb.checked).length;
                            const sizeCount = getSizeCheckboxes().filter(cb => cb.checked).length;
                            if (colorCount === 0) {
                                alert("Vui lòng chọn ít nhất 1 màu sắc!");
                                return false;
                            }
                            if (sizeCount === 0) {
                                alert("Vui lòng chọn ít nhất 1 size!");
                                return false;
                            }
                            const matrixRows = Array.from(document.querySelectorAll("#selectedVariantsMatrixBody tr[data-combo-key]"));
                            const addBanEl = document.getElementById("addGiaBan");
                            const addNhapEl = document.getElementById("addGiaNhap");
                            const addTonEl = document.getElementById("addSoLuongTon");
                            const addStatusEl = document.getElementById("addTrangThai");
                            if (matrixRows.length > 0) {
                                const firstRow = matrixRows[0];
                                if (addBanEl && !addBanEl.value) {
                                    addBanEl.value = firstRow.querySelector(".js-mx-giaban")?.value || "0";
                                }
                                if (addNhapEl && !addNhapEl.value) {
                                    addNhapEl.value = firstRow.querySelector(".js-mx-gianhap")?.value || "0";
                                }
                                if (addTonEl && !addTonEl.value) {
                                    addTonEl.value = firstRow.querySelector(".js-mx-tonkho")?.value || "0";
                                }
                                if (addStatusEl) {
                                    addStatusEl.value = firstRow.querySelector(".js-mx-trangthai")?.value || "Còn hàng";
                                }
                            }
                            return true;
                        }
                        const sizeListEl = document.getElementById("sizeList");
                        const colorListEl = document.getElementById("colorList");
                        const shoeImageEl = document.getElementById("shoeImage");
                        const priceDisplayEl = document.getElementById("priceDisplay");
                        const importPriceDisplayEl = document.getElementById("importPriceDisplay");
                        const stockStatusEl = document.getElementById("stockStatus");
                        let currentSize = null;
                        let currentColor = null;
                        function isOutOfStock(v) {
                            const st = (v.trangThai || "").toLowerCase();
                            return v.soLuongTon <= 0 || st.includes("hết hàng") || st.includes("het hang") || st.includes("ngừng");
                        }
                        function formatVND(amount) {
                            if (!amount || amount <= 0) return "Liên hệ";
                            return Number(amount).toLocaleString("vi-VN") + " ₫";
                        }
                        function buildUploadedColorCandidates(maMau) {
                            const id = String(maMau || "").trim();
                            if (!currentProductId || !id) return [];
                            const exts = uploadedColorExt[id]
                                ? [uploadedColorExt[id], ".jpg", ".png", ".webp", ".jpeg"]
                                : [".jpg", ".png", ".webp", ".jpeg"];
                            return [...new Set(exts)].map(function (ext) {
                                return "sp_" + currentProductId + "_mau_" + id + ext;
                            });
                        }
                        function getPresetColorFileName(maMau, tenMau, fallbackFile) {
                            const mauKeyId = String(maMau || "").trim();
                            const colorKey = String(tenMau || colorNameMap[mauKeyId] || "").toLowerCase().trim();
                            const matchedSet = productImageSets.find(set => set.match());
                            if (matchedSet && matchedSet.colors[colorKey]) {
                                return matchedSet.colors[colorKey];
                            }
                            return (fallbackFile || defaultImage || "AH9.png").trim();
                        }
                        function setShoeImageWithFallback(candidates, index) {
                            if (!shoeImageEl) return;
                            if (index >= candidates.length) {
                                if (defaultImage) {
                                    shoeImageEl.onerror = null;
                                    shoeImageEl.style.display = "block";
                                    shoeImageEl.src = imgBasePath + defaultImage + "?t=" + Date.now();
                                } else {
                                    shoeImageEl.style.display = "none";
                                }
                                return;
                            }
                            const item = candidates[index];
                            shoeImageEl.style.display = "block";
                            shoeImageEl.onerror = function () {
                                setShoeImageWithFallback(candidates, index + 1);
                            };
                            shoeImageEl.src = (item.startsWith("data:") || item.startsWith("http"))
                                ? item
                                : (imgBasePath + item + "?t=" + Date.now());
                        }
                        function setShoeImage(srcOrVariant) {
                            if (!shoeImageEl) return;
                            if (typeof srcOrVariant === "string") {
                                shoeImageEl.style.display = "block";
                                shoeImageEl.onerror = function () {
                                    if (defaultImage) {
                                        shoeImageEl.onerror = null;
                                        shoeImageEl.src = imgBasePath + defaultImage;
                                    }
                                };
                                shoeImageEl.src = srcOrVariant;
                                return;
                            }
                            const v = srcOrVariant;
                            const fallbackFile = (v && v.image ? v.image : defaultImage) || "";
                            const mauKeyId = v ? String(v.maMau || "").trim() : "";
                            const candidates = [];
                            if (mauKeyId && customColorImages[mauKeyId] && customColorImages[mauKeyId].startsWith("data:")) {
                                candidates.push(customColorImages[mauKeyId]);
                            }
                            buildUploadedColorCandidates(mauKeyId).forEach(f => candidates.push(f));
                            const preset = getPresetColorFileName(mauKeyId, v ? v.tenMau : "", fallbackFile);
                            if (preset && !candidates.includes(preset)) candidates.push(preset);
                            if (fallbackFile && !candidates.includes(fallbackFile)) candidates.push(fallbackFile);
                            setShoeImageWithFallback(candidates, 0);
                        }
                        function getSelectedAddColorInfo() {
                            const checkedColors = getColorCheckboxes().filter(cb => cb.checked);
                            const targetCb = checkedColors[0] || getColorCheckboxes()[0];
                            if (targetCb) {
                                const maMau = String(targetCb.value || "").trim();
                                return {
                                    maMau,
                                    tenMau: resolveCheckboxColorName(targetCb, maMau)
                                };
                            }
                            return { maMau: "", tenMau: "" };
                        }
                        function syncFormColorPreview(mode) {
                            const prefix = mode === "edit" ? "edit" : "add";
                            let maMau = "";
                            let tenMau = "";
                            if (prefix === "edit") {
                                const mauSelect = document.getElementById("editMaMau");
                                if (!mauSelect) return;
                                maMau = String(mauSelect.value || "").trim();
                                tenMau = mauSelect.options[mauSelect.selectedIndex]
                                    ? mauSelect.options[mauSelect.selectedIndex].textContent.trim()
                                    : (colorNameMap[maMau] || maMau);
                            } else {
                                const info = getSelectedAddColorInfo();
                                maMau = info.maMau;
                                tenMau = info.tenMau;
                                const previewColorLabel = document.getElementById("addPreviewColorName");
                                if (previewColorLabel) {
                                    previewColorLabel.textContent = tenMau || "-";
                                }
                            }
                            const previewImg = document.getElementById(prefix + "ColorPreview");
                            const hiddenInput = document.getElementById(prefix + "AnhMauHidden");
                            const labelEl = document.getElementById(prefix + "ColorImgName");
                            if (!previewImg) return;
                            const presetFile = getPresetColorFileName(maMau, tenMau, defaultImage);
                            const uploadedList = buildUploadedColorCandidates(maMau);
                            const displayFile = uploadedList[0] || presetFile || defaultImage || "AH9.png";
                            if (hiddenInput) hiddenInput.value = displayFile;
                            if (maMau && customColorImages[maMau] && customColorImages[maMau].startsWith("data:")) {
                                previewImg.onerror = null;
                                previewImg.src = customColorImages[maMau];
                            } else {
                                const candidates = [...uploadedList, presetFile, defaultImage].filter(Boolean);
                                let idx = 0;
                                previewImg.onerror = function () {
                                    idx++;
                                    if (idx < candidates.length) {
                                        previewImg.src = imgBasePath + candidates[idx] + "?t=" + Date.now();
                                    } else {
                                        previewImg.onerror = null;
                                    }
                                };
                                if (candidates.length > 0) {
                                    previewImg.src = imgBasePath + candidates[0] + "?t=" + Date.now();
                                }
                            }
                            if (labelEl) {
                                labelEl.textContent = tenMau
                                    ? ("Ảnh áp dụng cho màu " + tenMau + ": " + displayFile)
                                    : ("Ảnh mặc định: " + displayFile);
                            }
                        }
                        function handleColorFileSelect(mode, fileInput) {
                            const prefix = mode === "edit" ? "edit" : "add";
                            const previewImg = document.getElementById(prefix + "ColorPreview");
                            const hiddenInput = document.getElementById(prefix + "AnhMauHidden");
                            const labelEl = document.getElementById(prefix + "ColorImgName");
                            if (!fileInput || !fileInput.files || !fileInput.files[0]) {
                                syncFormColorPreview(mode);
                                return;
                            }
                            const file = fileInput.files[0];
                            let maMau = "";
                            if (prefix === "edit") {
                                const mauSelect = document.getElementById("editMaMau");
                                maMau = mauSelect ? String(mauSelect.value || "").trim() : "";
                            } else {
                                maMau = getSelectedAddColorInfo().maMau;
                            }
                            const dotIdx = file.name.lastIndexOf(".");
                            if (dotIdx >= 0 && maMau) {
                                uploadedColorExt[maMau] = file.name.slice(dotIdx).toLowerCase();
                            }
                            if (hiddenInput) hiddenInput.value = file.name;
                            if (labelEl) labelEl.textContent = "Tệp đã chọn: " + file.name;
                            const reader = new FileReader();
                            reader.onload = function (e) {
                                if (previewImg) previewImg.src = e.target.result;
                                if (maMau) {
                                    customColorImages[maMau] = e.target.result;
                                    if (String(maMau) === String(variants.find(v => v.tenMau === currentColor)?.maMau || "")) {
                                        setShoeImage(e.target.result);
                                    }
                                    document.querySelectorAll('#selectedVariantsMatrixBody tr[data-combo-key^="' + maMau + '_"] .js-mx-thumb').forEach(img => {
                                        img.src = e.target.result;
                                    });
                                }
                            };
                            reader.readAsDataURL(file);
                        }
                        function renderSizes() {
                            const sizes = [...new Set(variants.map(v => v.tenSize))];
                            sizeListEl.innerHTML = "";
                            if (sizes.length === 0) {
                                sizeListEl.innerHTML = "<span style='color:#64748b;font-size:13px;'>Chưa có size</span>";
                                return;
                            }
                            sizes.forEach(sz => {
                                const btn = document.createElement("button");
                                btn.type = "button";
                                btn.className = "option-btn";
                                btn.textContent = "Size " + sz;
                                const sizeVariants = variants.filter(v => v.tenSize === sz);
                                const allSoldOut = sizeVariants.every(isOutOfStock);
                                if (allSoldOut) {
                                    btn.classList.add("sold-out");
                                    if (!isQuanLyUser) {
                                        btn.disabled = true;
                                    }
                                }
                                if (sz === currentSize) {
                                    btn.classList.add("active");
                                }
                                btn.addEventListener("click", () => {
                                    if (allSoldOut && !isQuanLyUser) return;
                                    currentSize = sz;
                                    renderSizes();
                                    renderColors();
                                    updateSelection();
                                });
                                sizeListEl.appendChild(btn);
                            });
                        }
                        function renderColors() {
                            const colors = [...new Set(variants.map(v => v.tenMau))];
                            colorListEl.innerHTML = "";
                            if (colors.length === 0) {
                                colorListEl.innerHTML = "<span style='color:#64748b;font-size:13px;'>Chưa có màu</span>";
                                return;
                            }
                            colors.forEach(col => {
                                const btn = document.createElement("button");
                                btn.type = "button";
                                btn.className = "option-btn";
                                btn.textContent = "Màu " + col;
                                const matched = currentSize
                                    ? variants.find(v => v.tenSize === currentSize && v.tenMau === col)
                                    : variants.find(v => v.tenMau === col);
                                const soldOut = !matched || isOutOfStock(matched);
                                if (soldOut) {
                                    btn.classList.add("sold-out");
                                    if (!matched || !isQuanLyUser) {
                                        btn.disabled = true;
                                    }
                                }
                                if (col === currentColor) {
                                    btn.classList.add("active");
                                }
                                btn.addEventListener("click", () => {
                                    if (!matched || (soldOut && !isQuanLyUser)) return;
                                    currentColor = col;
                                    setShoeImage(matched);
                                    renderColors();
                                    updateSelection();
                                });
                                colorListEl.appendChild(btn);
                            });
                        }
                        function syncEditForm(variant) {
                            const editMaSPCTEl = document.getElementById("editMaSPCT");
                            if (!editMaSPCTEl) return;
                            const editVariantCodeLabelEl = document.getElementById("editVariantCodeLabel");
                            const editMaSizeEl = document.getElementById("editMaSize");
                            const editMaMauEl = document.getElementById("editMaMau");
                            const editGiaBanEl = document.getElementById("editGiaBan");
                            const editGiaNhapEl = document.getElementById("editGiaNhap");
                            const editSoLuongTonEl = document.getElementById("editSoLuongTon");
                            const editTrangThaiEl = document.getElementById("editTrangThai");
                            const saveVariantBtnEl = document.getElementById("saveVariantBtn");
                            if (variant) {
                                editMaSPCTEl.value = variant.id || "";
                                if (editVariantCodeLabelEl) editVariantCodeLabelEl.textContent = "SPCT #" + (variant.id || "");
                                if (editMaSizeEl) editMaSizeEl.value = String(variant.maSize || "").trim();
                                if (editMaMauEl) editMaMauEl.value = String(variant.maMau || "").trim();
                                if (editGiaBanEl) editGiaBanEl.value = variant.giaBan != null ? variant.giaBan : 0;
                                if (editGiaNhapEl) editGiaNhapEl.value = variant.giaNhap != null ? variant.giaNhap : 0;
                                if (editSoLuongTonEl) editSoLuongTonEl.value = variant.soLuongTon != null ? variant.soLuongTon : 0;
                                if (editTrangThaiEl) {
                                    editTrangThaiEl.value = (variant.soLuongTon > 0 && (variant.trangThai || "").toLowerCase().includes("hết hàng"))
                                        ? "Còn hàng"
                                        : (variant.trangThai || "Còn hàng");
                                }
                                if (saveVariantBtnEl) saveVariantBtnEl.disabled = false;
                                syncFormColorPreview("edit");
                            } else {
                                editMaSPCTEl.value = "";
                                if (editVariantCodeLabelEl) editVariantCodeLabelEl.textContent = "Chưa khớp biến thể";
                                if (saveVariantBtnEl) saveVariantBtnEl.disabled = true;
                            }
                        }
                        function updateSelection() {
                            const exactMatch = variants.find(v => v.tenSize === currentSize && v.tenMau === currentColor) || null;
                            if (exactMatch) {
                                setShoeImage(exactMatch);
                                priceDisplayEl.textContent = "Giá bán: " + formatVND(exactMatch.giaBan);
                                importPriceDisplayEl.textContent = exactMatch.giaNhap > 0
                                    ? ("Giá nhập: " + formatVND(exactMatch.giaNhap) + (exactMatch.ngayTao ? " | Ngày tạo: " + exactMatch.ngayTao : ""))
                                    : "";
                            } else {
                                setShoeImage(imgBasePath + defaultImage);
                                priceDisplayEl.textContent = "Liên hệ";
                                importPriceDisplayEl.textContent = "";
                            }
                            if (!exactMatch || isOutOfStock(exactMatch)) {
                                stockStatusEl.className = "stock-info stock-out";
                                stockStatusEl.textContent = exactMatch
                                    ? ("Size " + exactMatch.tenSize + " - Màu " + exactMatch.tenMau + " | Trạng thái: Hết hàng (Tồn kho: " + exactMatch.soLuongTon + ")")
                                    : "Trạng thái: Hết hàng (không có biến thể này)";
                            } else {
                                stockStatusEl.className = "stock-info stock-ok";
                                stockStatusEl.textContent =
                                    "Size " + exactMatch.tenSize + " - Màu " + exactMatch.tenMau +
                                    " | Trạng thái: " + (exactMatch.trangThai || "Còn hàng") +
                                    " | Tồn kho: " + exactMatch.soLuongTon;
                            }
                            syncEditForm(exactMatch);
                        }
                        const editTonInputEl = document.getElementById("editSoLuongTon");
                        const editTrangThaiSelectEl = document.getElementById("editTrangThai");
                        if (editTonInputEl && editTrangThaiSelectEl) {
                            editTonInputEl.addEventListener("input", function () {
                                const ton = parseInt(this.value || "0", 10);
                                if (ton > 0 && editTrangThaiSelectEl.value === "Hết hàng") {
                                    editTrangThaiSelectEl.value = "Còn hàng";
                                } else if (ton <= 0 && editTrangThaiSelectEl.value === "Còn hàng") {
                                    editTrangThaiSelectEl.value = "Hết hàng";
                                }
                            });
                        }
                        const addTonInputEl = document.getElementById("addSoLuongTon");
                        const addTrangThaiSelectEl = document.getElementById("addTrangThai");
                        if (addTonInputEl && addTrangThaiSelectEl) {
                            addTonInputEl.addEventListener("input", function () {
                                const ton = parseInt(this.value || "0", 10);
                                if (ton > 0 && addTrangThaiSelectEl.value === "Hết hàng") {
                                    addTrangThaiSelectEl.value = "Còn hàng";
                                } else if (ton <= 0 && addTrangThaiSelectEl.value === "Còn hàng") {
                                    addTrangThaiSelectEl.value = "Hết hàng";
                                }
                            });
                        }
                        const firstAvailable = variants.find(v => !isOutOfStock(v));
                        if (firstAvailable) {
                            currentSize = firstAvailable.tenSize;
                            currentColor = firstAvailable.tenMau;
                        } else if (variants.length > 0) {
                            currentSize = variants[0].tenSize;
                            currentColor = variants[0].tenMau;
                        }
                        renderSizes();
                        renderColors();
                        updateSelection();
                        syncFormColorPreview("add");
                        updateComboSummary();
                    </script>
                </c:when>
                <c:otherwise>
                    <div class="empty-box">Không tìm thấy thông tin chi tiết cho sản phẩm này.</div>
                </c:otherwise>
            </c:choose>
        </div>
    </div>
</div>
<script>
    const thuocTinhToggle = document.getElementById("thuocTinhToggle");
    const thuocTinhSubmenu = document.getElementById("thuocTinhSubmenu");
    if (thuocTinhToggle && thuocTinhSubmenu) {
        thuocTinhToggle.addEventListener("click", function () {
            thuocTinhToggle.classList.toggle("open");
            thuocTinhSubmenu.classList.toggle("open");
        });
    }
</script>
</body>
</html>