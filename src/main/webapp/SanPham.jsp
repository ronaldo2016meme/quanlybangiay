<%@ page contentType="text/html;charset=UTF-8" language="java" %> <%-- Khai báo trang JSP dùng UTF-8 để gõ tiếng Việt không bị lỗi font --%>
<%@ taglib prefix="c" uri="jakarta.tags.core" %> <%-- Thư viện JSTL chuẩn Jakarta EE --%>
<%@ taglib prefix="fn" uri="jakarta.tags.functions" %> <%-- Thư viện xử lý chuỗi để phân quyền --%>
<%@ include file="slidebar.jspf" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Quản Lý Sản Phẩm - AH9 Shoes</title>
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
        /* Nội dung chính bên phải */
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
            flex-wrap: wrap;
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
        .toolbar {
            display: flex;
            justify-content: space-between;
            align-items: center;
            gap: 12px;
            flex-wrap: wrap;
        }
        .toolbar-actions {
            display: flex;
            align-items: center;
            gap: 8px;
            flex-wrap: wrap;
        }
        .toolbar input {
            padding: 9px 12px;
            border: 1px solid #b8d4cf;
            border-radius: 8px;
            font-size: 14px;
            min-width: 240px;
            color: #102a27;
            background-color: #ffffff;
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
            display: inline-block;
            background-color: #ccfbf1;
            color: #115E59;
            margin-right: 4px;
            border: none;
            cursor: pointer;
        }
        .btn-action:hover {
            background-color: #99f6e4;
        }
        /* Bảng danh sách sản phẩm */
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
            vertical-align: middle;
        }
        thead th {
            background-color: #115E59;
            color: #ffffff;
            font-weight: 600;
        }
        tbody tr:hover {
            background-color: #f4faf8;
        }
        .thumb-img {
            width: 44px;
            height: 44px;
            object-fit: contain;
            background-color: #f6faf9;
            border: 1px solid #dcebe8;
            border-radius: 6px;
            padding: 2px;
            display: block;
        }
        .empty-row {
            text-align: center;
            color: #52736f;
            padding: 28px !important;
        }

        /* ================= POP-UP (MODAL) THÊM / SỬA SẢN PHẨM ================= */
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
        .modal-backdrop.show {
            display: flex;
        }
        .modal-dialog {
            width: 100%;
            max-width: 680px;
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
        .modal-header h3 {
            margin: 0;
            font-size: 17px;
            color: #115E59;
        }
        .modal-close {
            background: transparent;
            border: none;
            font-size: 24px;
            line-height: 1;
            color: #52736f;
            cursor: pointer;
            padding: 2px 6px;
        }
        .modal-close:hover {
            color: #102a27;
        }
        .modal-body {
            padding: 18px 20px;
            max-height: 75vh;
            overflow-y: auto;
        }
        .form-grid {
            display: grid;
            grid-template-columns: repeat(2, minmax(0, 1fr));
            gap: 12px;
        }
        .form-group label {
            display: block;
            font-size: 13px;
            font-weight: 600;
            margin-bottom: 6px;
            color: #264642;
        }
        .form-group input,
        .form-group select {
            width: 100%;
            padding: 9px 12px;
            border: 1px solid #b8d4cf;
            border-radius: 8px;
            font-size: 14px;
            color: #102a27;
            background: #ffffff;
        }
        .form-group input:focus,
        .form-group select:focus {
            outline: none;
            border-color: #0F766E;
        }
        .img-preview-box {
            display: flex;
            align-items: center;
            gap: 12px;
            margin-top: 8px;
        }
        .img-preview-thumb {
            width: 56px;
            height: 56px;
            object-fit: contain;
            background: #f6faf9;
            border: 1px solid #b8d4cf;
            border-radius: 8px;
            padding: 4px;
            flex-shrink: 0;
        }
        .file-hint {
            display: block;
            margin-top: 4px;
            font-size: 12px;
            color: #52736f;
        }
        .modal-footer {
            padding: 12px 20px;
            border-top: 1px solid #dcebe8;
            display: flex;
            justify-content: flex-end;
            gap: 8px;
            background: #f4faf8;
        }
        @media (max-width: 640px) {
            .form-grid { grid-template-columns: 1fr; }
        }
    </style>
</head>
<body>
<c:set var="chucVu" value="${fn:toLowerCase(sessionScope.userLogin.tenChucVu)}" />
<c:set var="isQuanLy" value="${fn:contains(chucVu, 'quản lý') or fn:contains(chucVu, 'quan ly') or fn:contains(chucVu, 'admin')}" />
<div class="main-wrapper">
    <div class="topbar">
        <h2>Quản Lý Sản Phẩm</h2>
        <div><strong>Tổng sản phẩm:</strong> ${not empty listSanPham ? listSanPham.size() : 0}</div>
    </div>
    <div class="container">
        <div class="card-box">
            <div class="toolbar" style="margin-bottom: 14px;">
                <div class="toolbar-actions">
                    <h3 style="margin-right: 8px;">Danh Sách Sản Phẩm</h3>
                    <button type="button" class="btn-primary" onclick="openAddModal()">+ Thêm sản phẩm</button>
                </div>
                <form action="${pageContext.request.contextPath}/SanPham" method="GET" style="display:flex; gap:8px; flex-wrap:wrap;">
                    <input type="text" name="keyword" value="${param.keyword}" placeholder="Tìm tên sản phẩm hoặc danh mục...">
                    <button type="submit" class="btn-primary">Tìm kiếm</button>
                </form>
            </div>
            <div class="table-wrap">
                <table>
                    <thead>
                    <tr>
                        <th>Mã SP</th>
                        <th>Ảnh</th>
                        <th>Tên sản phẩm</th>
                        <th>Mô tả</th>
                        <th>Ngày tạo</th>
                        <th>Ngày cập nhật</th>
                        <th>Danh mục</th>
                        <th>Chất liệu</th>
                        <th>Nhà cung cấp</th>
                        <th>Trạng thái</th>
                        <th>Thao tác</th>
                    </tr>
                    </thead>
                    <tbody>
                    <c:choose>
                        <c:when test="${not empty listSanPham}">
                            <c:forEach items="${listSanPham}" var="sp">
                                <tr>
                                    <td>${sp.maSP}</td>
                                    <td>
                                        <c:if test="${not empty sp.anh}">
                                            <img class="thumb-img"
                                                 src="${pageContext.request.contextPath}/img/${sp.anh}"
                                                 alt="${sp.tenSP}"
                                                 onerror="this.style.display='none'">
                                        </c:if>
                                    </td>
                                    <td>${sp.tenSP}</td>
                                    <td>${sp.moTa}</td>
                                    <td>${sp.ngayTao}</td>
                                    <td>${sp.ngayCapNhat}</td>
                                    <td>${sp.danhMucSanPham.tenDanhMuc}</td>
                                    <td>${sp.chatLieu.tenChatLieu}</td>
                                    <td>${sp.nhaCungCap.tenNCC}</td>
                                    <td>${sp.trangThai}</td>
                                    <td>
                                        <a class="btn-action" href="${pageContext.request.contextPath}/SanPhamChiTiet?maSP=${sp.maSP}">Chi tiết</a>
                                        <button type="button"
                                                class="btn-action"
                                                data-ma-sp="${sp.maSP}"
                                                data-ten-sp="${fn:escapeXml(sp.tenSP)}"
                                                data-anh="${fn:escapeXml(sp.anh)}"
                                                data-ma-dm="${sp.danhMucSanPham.maDanhMuc}"
                                                data-ma-cl="${sp.chatLieu.maChatLieu}"
                                                data-ma-ncc="${sp.nhaCungCap.maNCC}"
                                                data-mo-ta="${fn:escapeXml(sp.moTa)}"
                                                data-trang-thai="${fn:escapeXml(sp.trangThai)}"
                                                onclick="openEditModal(this)">Sửa</button>
                                    </td>
                                </tr>
                            </c:forEach>
                        </c:when>
                        <c:otherwise>
                            <tr>
                                <td colspan="11" class="empty-row">Chưa có dữ liệu sản phẩm.</td>
                            </tr>
                        </c:otherwise>
                    </c:choose>
                    </tbody>
                </table>
            </div>
        </div>
    </div>
</div>

<!-- POP-UP THÊM / SỬA SẢN PHẨM -->
<div id="sanPhamModal" class="modal-backdrop" onclick="handleModalBackdropClick(event)">
    <div class="modal-dialog" onclick="event.stopPropagation()">
        <div class="modal-header">
            <h3 id="modalTitle">Thêm Sản Phẩm Mới</h3>
            <button type="button" class="modal-close" onclick="closeSanPhamModal()" aria-label="Đóng">&times;</button>
        </div>

        <form action="${pageContext.request.contextPath}/SanPham" method="POST" enctype="multipart/form-data" id="sanPhamForm">
            <input type="hidden" name="action" id="formAction" value="add">
            <input type="hidden" name="maSP" id="formMaSP" value="">
            <input type="hidden" name="anhCu" id="formAnhCu" value="">
            <input type="hidden" name="trangThai" id="formTrangThaiHidden" value="Đang kinh doanh">

            <div class="modal-body">
                <div class="form-grid">
                    <div class="form-group">
                        <label for="formTenSP">Tên sản phẩm</label>
                        <input type="text" name="tenSP" id="formTenSP" required>
                    </div>

                    <div class="form-group">
                        <label for="formAnhFile">Ảnh sản phẩm (PNG / JPG)</label>
                        <input type="file" name="anhFile" id="formAnhFile" accept=".png,.jpg,.jpeg,image/png,image/jpeg" onchange="previewModalImage(this)">
                        <div class="img-preview-box">
                            <img id="modalImgPreview"
                                 src="${pageContext.request.contextPath}/img/AH9.png"
                                 alt="Xem trước ảnh"
                                 class="img-preview-thumb"
                                 onerror="this.src='${pageContext.request.contextPath}/img/AH9.png';">
                            <span id="modalAnhHint" class="file-hint">Chọn file PNG/JPG nếu muốn đổi ảnh</span>
                        </div>
                    </div>

                    <div class="form-group">
                        <label for="formMaDanhMuc">Danh mục</label>
                        <select name="maDanhMuc" id="formMaDanhMuc">
                            <c:forEach items="${listDanhMuc}" var="dm">
                                <option value="${dm.maDanhMuc}">${dm.tenDanhMuc}</option>
                            </c:forEach>
                        </select>
                    </div>

                    <div class="form-group">
                        <label for="formMaChatLieu">Chất liệu</label>
                        <select name="maChatLieu" id="formMaChatLieu">
                            <c:forEach items="${listChatLieu}" var="cl">
                                <option value="${cl.maChatLieu}">${cl.tenChatLieu}</option>
                            </c:forEach>
                        </select>
                    </div>

                    <div class="form-group">
                        <label for="formMaNCC">Nhà cung cấp</label>
                        <select name="maNCC" id="formMaNCC">
                            <c:forEach items="${listNCC}" var="ncc">
                                <option value="${ncc.maNCC}">${ncc.tenNCC}</option>
                            </c:forEach>
                        </select>
                    </div>

                    <div class="form-group">
                        <label for="formMoTa">Mô tả</label>
                        <input type="text" name="moTa" id="formMoTa">
                    </div>

                    <div class="form-group" id="trangThaiEditGroup" style="display:none;">
                        <label for="formTrangThaiSelect">Trạng thái</label>
                        <select id="formTrangThaiSelect" onchange="syncTrangThaiValue(this.value)">
                            <option value="Đang kinh doanh">Đang kinh doanh</option>
                            <option value="Hết hàng">Hết hàng</option>
                            <option value="Ngừng kinh doanh">Ngừng kinh doanh</option>
                        </select>
                    </div>
                </div>
            </div>

            <div class="modal-footer">
                <button type="button" class="btn-secondary" onclick="closeSanPhamModal()">Hủy</button>
                <button type="submit" id="modalSubmitBtn" class="btn-primary">Thêm sản phẩm</button>
            </div>
        </form>
    </div>
</div>

<script>
    const imgCtxBase = "${pageContext.request.contextPath}/img/";
    const modalEl = document.getElementById("sanPhamModal");
    const modalTitleEl = document.getElementById("modalTitle");
    const formActionEl = document.getElementById("formAction");
    const formMaSPEl = document.getElementById("formMaSP");
    const formAnhCuEl = document.getElementById("formAnhCu");
    const formTenSPEl = document.getElementById("formTenSP");
    const formAnhFileEl = document.getElementById("formAnhFile");
    const modalImgPreviewEl = document.getElementById("modalImgPreview");
    const modalAnhHintEl = document.getElementById("modalAnhHint");
    const formMaDanhMucEl = document.getElementById("formMaDanhMuc");
    const formMaChatLieuEl = document.getElementById("formMaChatLieu");
    const formMaNCCEl = document.getElementById("formMaNCC");
    const formMoTaEl = document.getElementById("formMoTa");
    const trangThaiEditGroupEl = document.getElementById("trangThaiEditGroup");
    const formTrangThaiSelectEl = document.getElementById("formTrangThaiSelect");
    const formTrangThaiHiddenEl = document.getElementById("formTrangThaiHidden");
    const modalSubmitBtnEl = document.getElementById("modalSubmitBtn");

    function syncTrangThaiValue(val) {
        if (formTrangThaiHiddenEl) {
            formTrangThaiHiddenEl.value = val || "Đang kinh doanh";
        }
    }

    function openAddModal() {
        if (!modalEl) return;
        modalTitleEl.textContent = "Thêm Sản Phẩm Mới";
        formActionEl.value = "add";
        formMaSPEl.value = "";
        formAnhCuEl.value = "";
        formTenSPEl.value = "";
        if (formAnhFileEl) formAnhFileEl.value = "";
        if (formMoTaEl) formMoTaEl.value = "";
        if (formMaDanhMucEl && formMaDanhMucEl.options.length > 0) formMaDanhMucEl.selectedIndex = 0;
        if (formMaChatLieuEl && formMaChatLieuEl.options.length > 0) formMaChatLieuEl.selectedIndex = 0;
        if (formMaNCCEl && formMaNCCEl.options.length > 0) formMaNCCEl.selectedIndex = 0;

        if (trangThaiEditGroupEl) trangThaiEditGroupEl.style.display = "none";
        if (formTrangThaiSelectEl) formTrangThaiSelectEl.value = "Đang kinh doanh";
        syncTrangThaiValue("Đang kinh doanh");

        if (modalImgPreviewEl) modalImgPreviewEl.src = imgCtxBase + "AH9.png";
        if (modalAnhHintEl) modalAnhHintEl.textContent = "Chọn file PNG / JPG cho sản phẩm";
        if (modalSubmitBtnEl) modalSubmitBtnEl.textContent = "Thêm sản phẩm";

        modalEl.classList.add("show");
        setTimeout(() => formTenSPEl && formTenSPEl.focus(), 50);
    }

    function openEditModal(btn) {
        if (!modalEl || !btn) return;
        const d = btn.dataset;
        modalTitleEl.textContent = "Cập Nhật Sản Phẩm (#" + (d.maSp || "") + ")";
        formActionEl.value = "update";
        formMaSPEl.value = d.maSp || "";
        formAnhCuEl.value = d.anh || "";
        formTenSPEl.value = d.tenSp || "";
        if (formAnhFileEl) formAnhFileEl.value = "";
        if (formMoTaEl) formMoTaEl.value = d.moTa || "";
        if (formMaDanhMucEl && d.maDm) formMaDanhMucEl.value = d.maDm;
        if (formMaChatLieuEl && d.maCl) formMaChatLieuEl.value = d.maCl;
        if (formMaNCCEl && d.maNcc) formMaNCCEl.value = d.maNcc;

        const st = d.trangThai || "Đang kinh doanh";
        if (trangThaiEditGroupEl) trangThaiEditGroupEl.style.display = "block";
        if (formTrangThaiSelectEl) formTrangThaiSelectEl.value = st;
        syncTrangThaiValue(st);

        const anhHienTai = (d.anh || "").trim();
        if (modalImgPreviewEl) {
            modalImgPreviewEl.src = anhHienTai
                ? (imgCtxBase + encodeURIComponent(anhHienTai) + "?t=" + Date.now())
                : (imgCtxBase + "AH9.png");
        }
        if (modalAnhHintEl) {
            modalAnhHintEl.innerHTML = anhHienTai
                ? ("Ảnh hiện tại: <strong>" + anhHienTai + "</strong>")
                : "Chưa có ảnh";
        }
        if (modalSubmitBtnEl) modalSubmitBtnEl.textContent = "Lưu cập nhật";

        modalEl.classList.add("show");
        setTimeout(() => formTenSPEl && formTenSPEl.focus(), 50);
    }

    function closeSanPhamModal() {
        if (modalEl) modalEl.classList.remove("show");
    }

    function handleModalBackdropClick(e) {
        if (e.target === modalEl) {
            closeSanPhamModal();
        }
    }

    document.addEventListener("keydown", function (e) {
        if (e.key === "Escape" && modalEl && modalEl.classList.contains("show")) {
            closeSanPhamModal();
        }
    });

    function previewModalImage(input) {
        if (!input || !input.files || !input.files[0] || !modalImgPreviewEl) return;
        const file = input.files[0];
        if (modalAnhHintEl) {
            modalAnhHintEl.textContent = "Tệp đã chọn: " + file.name;
        }
        const reader = new FileReader();
        reader.onload = function (ev) {
            modalImgPreviewEl.src = ev.target.result;
        };
        reader.readAsDataURL(file);
    }

    // Bấm vào "Thuộc tính sản phẩm" để trượt mở/đóng danh sách con (có thể vuốt lên/xuống bên trong)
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