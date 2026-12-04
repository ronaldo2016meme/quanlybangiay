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
        }
        /* ================= NỘI DUNG CHÍNH BÊN PHẢI ================= */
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
            gap: 12px;
        }
        .topbar h2 {
            margin: 0;
            font-size: 18px;
            color: #115E59;
        }
        .container {
            max-width: 1280px;
            width: 100%;
            margin: 24px auto;
            padding: 0 24px;
        }
        .card-box {
            background: #ffffff;
            border-radius: 12px;
            padding: 24px;
            box-shadow: 0 4px 14px rgba(17, 94, 89, 0.06);
            border: 1px solid #dcebe8;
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
        /* Lưới 2 cột: bên trái là ảnh giày, bên phải là thông tin & chọn size/màu */
        .detail-layout {
            display: grid;
            grid-template-columns: 380px 1fr;
            gap: 28px;
            align-items: start;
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
        @media (max-width: 860px) {
            .detail-layout {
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
            <c:set var="targetMaSP" value="${fn:trim(param.maSP)}" />
            <c:set var="sanPhamChon" value="${null}" />
            <c:forEach items="${listSanPhamChiTiet}" var="item">
                <c:if test="${empty sanPhamChon and not empty item.sanPham and fn:trim(item.sanPham.maSP) == targetMaSP}">
                    <c:set var="sanPhamChon" value="${item.sanPham}" />
                </c:if>
            </c:forEach>
            <c:choose>
                <c:when test="${not empty sanPhamChon}">
                    <div class="detail-layout">
                        <div class="shoe-img-box">
                            <img id="shoeImage"
                                 src="${pageContext.request.contextPath}/img/${sanPhamChon.anh}"
                                 alt="${sanPhamChon.tenSP}">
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

                                    <div class="edit-variant-grid">
                                        <div class="edit-field">
                                            <label for="addGiaBan">Giá bán chung (₫)</label>
                                            <input type="number" name="giaBan" id="addGiaBan" min="0" step="any" required>
                                        </div>
                                        <div class="edit-field">
                                            <label for="addGiaNhap">Giá nhập chung (₫)</label>
                                            <input type="number" name="giaNhap" id="addGiaNhap" min="0" step="any" required>
                                        </div>
                                        <div class="edit-field">
                                            <label for="addSoLuongTon">Tồn kho mỗi biến thể</label>
                                            <input type="number" name="soLuongTon" id="addSoLuongTon" min="0" required>
                                        </div>
                                        <div class="edit-field">
                                            <label for="addTrangThai">Trạng thái</label>
                                            <select name="trangThai" id="addTrangThai">
                                                <option value="Còn hàng">Còn hàng</option>
                                                <option value="Hết hàng">Hết hàng</option>
                                                <option value="Ngừng bán">Ngừng bán</option>
                                            </select>
                                        </div>
                                    </div>

                                    <div class="color-img-row">
                                        <img id="addColorPreview"
                                             src="${pageContext.request.contextPath}/img/${not empty sanPhamChon.anh ? sanPhamChon.anh : 'AH9.png'}"
                                             alt="Ảnh theo màu thêm mới"
                                             class="color-img-thumb"
                                             onerror="this.src='${pageContext.request.contextPath}/img/AH9.png';">
                                        <div style="flex:1; min-width:180px;">
                                            <label for="addAnhMauFile" style="display:block;font-size:12px;font-weight:700;color:#115E59;margin-bottom:4px;">
                                                Ảnh theo màu (<span id="addPreviewColorName">-</span>)
                                            </label>
                                            <input type="file" name="anhMauFile" id="addAnhMauFile" accept="image/*" onchange="handleColorFileSelect('add', this)" style="font-size:12px;">
                                            <small id="addColorImgName" style="display:block;color:#52736f;margin-top:3px;">
                                                Tự động theo màu hoặc chọn tệp ảnh riêng cho màu này
                                            </small>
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

                        function getColorCheckboxes() {
                            return Array.from(document.querySelectorAll('#addColorCheckboxGroup input[name="maMau"]'));
                        }
                        function getSizeCheckboxes() {
                            return Array.from(document.querySelectorAll('#addSizeCheckboxGroup input[name="maSize"]'));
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
                            if (checkedColors.length > 0) {
                                const firstCb = checkedColors[0];
                                return {
                                    maMau: String(firstCb.value || "").trim(),
                                    tenMau: String(firstCb.getAttribute("data-color-name") || colorNameMap[firstCb.value] || firstCb.value || "").trim()
                                };
                            }
                            const firstCb = getColorCheckboxes()[0];
                            if (firstCb) {
                                return {
                                    maMau: String(firstCb.value || "").trim(),
                                    tenMau: String(firstCb.getAttribute("data-color-name") || colorNameMap[firstCb.value] || firstCb.value || "").trim()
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