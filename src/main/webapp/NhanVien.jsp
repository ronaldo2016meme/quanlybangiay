<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="fn" uri="jakarta.tags.functions" %>
<%@ include file="slidebar.jspf" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Quản Lý Nhân Viên - AH9 Shoes</title>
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
            max-width: 1280px;
            width: 100%;
            margin: 24px auto;
            padding: 0 24px;
        }
        .alert-error {
            background-color: #fee2e2;
            color: #991b1b;
            border: 1px solid #fecaca;
            padding: 12px 16px;
            border-radius: 8px;
            margin-bottom: 16px;
            font-size: 14px;
            font-weight: 600;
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
        .required-star {
            color: #dc2626;
            margin-left: 2px;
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
            max-width: 820px;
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
        .detail-grid {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(230px, 1fr));
            gap: 12px;
            margin-bottom: 16px;
        }
        .detail-item {
            background: #f4faf8;
            border: 1px solid #dcebe8;
            border-radius: 8px;
            padding: 10px 12px;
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
        <h2>Quản Lý Nhân Viên</h2>
        <div><strong>Tổng nhân viên:</strong> ${not empty ListNhanVien ? ListNhanVien.size() : 0}</div>
    </div>
    <div class="container">
        <c:if test="${not empty errorMessage}">
            <div class="alert-error">${errorMessage}</div>
        </c:if>
        <div class="card-box">
            <div class="toolbar" style="margin-bottom: 14px;">
                <h3>Danh Sách Nhân Viên</h3>
                <div style="display:flex; gap:8px; flex-wrap:wrap; align-items:center;">
                    <form action="${pageContext.request.contextPath}/NhanVien" method="GET" style="display:flex; gap:8px; flex-wrap:wrap; margin:0;">
                        <input type="text" id="nvSearchInput" name="keyword" value="${param.keyword}" placeholder="Tìm tên, SĐT hoặc chức vụ...">
                        <button type="submit" class="btn-primary">Tìm kiếm</button>
                    </form>
                    <button type="button" class="btn-primary" onclick="openNhanVienAddModal()">+ Thêm nhân viên</button>
                </div>
            </div>
            <div class="table-wrap">
                <table>
                    <thead>
                    <tr>
                        <th>Mã nhân viên</th>
                        <th>Họ tên</th>
                        <th>Giới tính</th>
                        <th>Số điện thoại</th>
                        <th>Email</th>
                        <th>Tên chức vụ</th>
                        <th>Trạng thái</th>
                        <th>Thao tác</th>
                    </tr>
                    </thead>
                    <tbody>
                    <c:choose>
                        <c:when test="${not empty ListNhanVien}">
                            <c:forEach items="${ListNhanVien}" var="nhanVien">
                                <tr>
                                    <td>${nhanVien.maNV}</td>
                                    <td>${nhanVien.hoTen}</td>
                                    <td>${nhanVien.gioiTinh}</td>
                                    <td>${nhanVien.SDT}</td>
                                    <td>${nhanVien.email}</td>
                                    <td>${nhanVien.tenChucVu}</td>
                                    <td>${nhanVien.trangThai}</td>
                                    <td>
                                        <button type="button"
                                                class="btn-detail"
                                                data-ma-nv="${fn:escapeXml(nhanVien.maNV)}"
                                                data-ho-ten="${fn:escapeXml(nhanVien.hoTen)}"
                                                data-ngay-sinh="${fn:escapeXml(nhanVien.ngaySinh)}"
                                                data-gioi-tinh="${fn:escapeXml(nhanVien.gioiTinh)}"
                                                data-quoc-tich="${fn:escapeXml(nhanVien.quocTich)}"
                                                data-que-quan="${fn:escapeXml(nhanVien.queQuan)}"
                                                data-noi-thuong-tru="${fn:escapeXml(nhanVien.noiThuongTru)}"
                                                data-sdt="${fn:escapeXml(nhanVien.SDT)}"
                                                data-email="${fn:escapeXml(nhanVien.email)}"
                                                data-cccd="${fn:escapeXml(nhanVien.CCCD)}"
                                                data-ten-chuc-vu="${fn:escapeXml(nhanVien.tenChucVu)}"
                                                data-ma-tk="${fn:escapeXml(nhanVien.maTK)}"
                                                data-ten-dang-nhap="${fn:escapeXml(nhanVien.tenDangNhap)}"
                                                data-mau-khau="${fn:escapeXml(nhanVien.mauKhau)}"
                                                data-trang-thai="${fn:escapeXml(nhanVien.trangThai)}"
                                                onclick="openNhanVienDetailModal(this)">
                                            Chi tiết
                                        </button>
                                        <button type="button"
                                                class="btn-action"
                                                data-ma-nv="${fn:escapeXml(nhanVien.maNV)}"
                                                data-ho-ten="${fn:escapeXml(nhanVien.hoTen)}"
                                                data-ngay-sinh="${fn:escapeXml(nhanVien.ngaySinh)}"
                                                data-gioi-tinh="${fn:escapeXml(nhanVien.gioiTinh)}"
                                                data-quoc-tich="${fn:escapeXml(nhanVien.quocTich)}"
                                                data-que-quan="${fn:escapeXml(nhanVien.queQuan)}"
                                                data-noi-thuong-tru="${fn:escapeXml(nhanVien.noiThuongTru)}"
                                                data-sdt="${fn:escapeXml(nhanVien.SDT)}"
                                                data-email="${fn:escapeXml(nhanVien.email)}"
                                                data-cccd="${fn:escapeXml(nhanVien.CCCD)}"
                                                data-ten-chuc-vu="${fn:escapeXml(nhanVien.tenChucVu)}"
                                                data-ma-tk="${fn:escapeXml(nhanVien.maTK)}"
                                                data-ten-dang-nhap="${fn:escapeXml(nhanVien.tenDangNhap)}"
                                                data-mau-khau="${fn:escapeXml(nhanVien.mauKhau)}"
                                                data-trang-thai="${fn:escapeXml(nhanVien.trangThai)}"
                                                onclick="openNhanVienEditModal(this)">
                                            Sửa
                                        </button>
                                    </td>
                                </tr>
                            </c:forEach>
                        </c:when>
                        <c:otherwise>
                            <tr>
                                <td colspan="8" class="empty-row">Chưa có dữ liệu nhân viên.</td>
                            </tr>
                        </c:otherwise>
                    </c:choose>
                    </tbody>
                </table>
            </div>
        </div>
    </div>
</div>

<!-- Pop-up Chi Tiết Nhân Viên -->
<div id="nhanVienDetailModal" class="modal-backdrop" onclick="handleBackdropClick(event, 'nhanVienDetailModal')">
    <div class="modal-dialog">
        <div class="modal-header">
            <h3>Chi Tiết Nhân Viên</h3>
            <button type="button" class="modal-close" onclick="closeNhanVienDetailModal()" aria-label="Đóng">×</button>
        </div>
        <div class="modal-body">
            <div class="detail-grid">
                <div class="detail-item">
                    <div class="detail-label">Ngày sinh</div>
                    <div class="detail-value" id="dtNgaySinh">—</div>
                </div>
                <div class="detail-item">
                    <div class="detail-label">Quốc tịch</div>
                    <div class="detail-value" id="dtQuocTich">—</div>
                </div>
                <div class="detail-item">
                    <div class="detail-label">Quê quán</div>
                    <div class="detail-value" id="dtQueQuan">—</div>
                </div>
                <div class="detail-item">
                    <div class="detail-label">Nơi thường trú</div>
                    <div class="detail-value" id="dtNoiThuongTru">—</div>
                </div>
                <div class="detail-item">
                    <div class="detail-label">Số điện thoại</div>
                    <div class="detail-value" id="dtSdt">—</div>
                </div>
                <div class="detail-item">
                    <div class="detail-label">Email</div>
                    <div class="detail-value" id="dtEmail">—</div>
                </div>
                <div class="detail-item">
                    <div class="detail-label">CCCD</div>
                    <div class="detail-value" id="dtCccd">—</div>
                </div>
                <div class="detail-item">
                    <div class="detail-label">Mã tài khoản</div>
                    <div class="detail-value" id="dtMaTK">—</div>
                </div>
                <div class="detail-item">
                    <div class="detail-label">Tên đăng nhập</div>
                    <div class="detail-value" id="dtTenDangNhap">—</div>
                </div>
                <div class="detail-item">
                    <div class="detail-label">Mật khẩu</div>
                    <div class="detail-value" id="dtMauKhau">—</div>
                </div>
            </div>
            <div class="modal-footer">
                <button type="button" class="btn-secondary" onclick="closeNhanVienDetailModal()">Đóng</button>
                <button type="button" class="btn-primary" onclick="switchDetailToEdit()">Sửa thông tin</button>
            </div>
        </div>
    </div>
</div>

<!-- Pop-up Thêm / Cập Nhật Nhân Viên -->
<div id="nhanVienModal" class="modal-backdrop ${not empty nhanVienEdit ? 'is-open' : ''}" onclick="handleBackdropClick(event, 'nhanVienModal')">
    <div class="modal-dialog">
        <div class="modal-header">
            <h3 id="nhanVienModalTitle">${not empty nhanVienEdit ? 'Cập Nhật Nhân Viên' : 'Thêm Nhân Viên Mới'}</h3>
            <button type="button" class="modal-close" onclick="closeNhanVienModal()" aria-label="Đóng">×</button>
        </div>
        <form id="nhanVienForm" action="${pageContext.request.contextPath}/NhanVien" method="POST">
            <div class="modal-body">
                <input type="hidden" id="nvAction" name="action" value="${not empty nhanVienEdit ? 'update' : 'add'}">
                <input type="hidden" id="nvMaNV" name="maNV" value="${nhanVienEdit.maNV}">
                <div class="form-grid">
                    <div class="form-group">
                        <label>Họ tên <span class="required-star">*</span></label>
                        <input type="text" id="nvHoTen" name="hoTen" value="${nhanVienEdit.hoTen}" required>
                    </div>
                    <div class="form-group">
                        <label>Ngày sinh <span class="required-star">*</span></label>
                        <input type="date" id="nvNgaySinh" name="ngaySinh" value="${nhanVienEdit.ngaySinh}" required>
                    </div>
                    <div class="form-group">
                        <label>Giới tính <span class="required-star">*</span></label>
                        <select id="nvGioiTinh" name="gioiTinh" required>
                            <option value="Nam" ${nhanVienEdit.gioiTinh == 'Nam' ? 'selected' : ''}>Nam</option>
                            <option value="Nữ" ${nhanVienEdit.gioiTinh == 'Nữ' ? 'selected' : ''}>Nữ</option>
                        </select>
                    </div>
                    <div class="form-group">
                        <label>Quốc tịch <span class="required-star">*</span></label>
                        <input type="text" id="nvQuocTich" name="quocTich" value="${nhanVienEdit.quocTich}" placeholder="Việt Nam" required>
                    </div>
                    <div class="form-group">
                        <label>Quê quán <span class="required-star">*</span></label>
                        <input type="text" id="nvQueQuan" name="queQuan" value="${nhanVienEdit.queQuan}" required>
                    </div>
                    <div class="form-group">
                        <label>Nơi thường trú <span class="required-star">*</span></label>
                        <input type="text" id="nvNoiThuongTru" name="noiThuongTru" value="${nhanVienEdit.noiThuongTru}" required>
                    </div>
                    <div class="form-group">
                        <label>Số điện thoại <span class="required-star">*</span></label>
                        <input type="text" id="nvSdt" name="SDT" value="${nhanVienEdit.SDT}" placeholder="10 chữ số" maxlength="10" required>
                        <!-- Ghi chú: maxlength="10" giúp người dùng chỉ gõ được tối đa 10 ký tự vào ô Số điện thoại -->
                    </div>
                    <div class="form-group">
                        <label>Email <span class="required-star">*</span></label>
                        <input type="email" id="nvEmail" name="email" value="${nhanVienEdit.email}" placeholder="ten@shop.vn" required>
                    </div>
                    <div class="form-group">
                        <label>CCCD <span class="required-star">*</span></label>
                        <input type="text" id="nvCccd" name="CCCD" value="${nhanVienEdit.CCCD}" placeholder="12 chữ số" maxlength="12" required>
                        <!-- Ghi chú: maxlength="12" giúp người dùng chỉ gõ được tối đa 12 ký tự vào ô CCCD -->
                    </div>
                    <div class="form-group">
                        <label>Tên chức vụ <span class="required-star">*</span></label>
                        <select id="nvTenChucVu" name="tenChucVu" required>
                            <option value="Quản lý" ${nhanVienEdit.tenChucVu == 'Quản lý' ? 'selected' : ''}>Quản lý</option>
                            <option value="Nhân viên bán hàng" ${nhanVienEdit.tenChucVu == 'Nhân viên bán hàng' ? 'selected' : ''}>Nhân viên bán hàng</option>
                        </select>
                    </div>
                    <div class="form-group">
                        <label>Mã tài khoản <span class="required-star">*</span></label>
                        <input type="text" id="nvMaTK" name="maTK" value="${nhanVienEdit.maTK}" required>
                    </div>
                    <div class="form-group">
                        <label>Tên đăng nhập <span class="required-star">*</span></label>
                        <input type="text" id="nvTenDangNhap" name="tenDangNhap" value="${nhanVienEdit.tenDangNhap}" required>
                    </div>
                    <div class="form-group">
                        <label>Mật khẩu <span class="required-star">*</span></label>
                        <input type="text" id="nvMauKhau" name="mauKhau" value="${nhanVienEdit.mauKhau}" required>
                    </div>
                    <div id="nvTrangThaiGroup" class="form-group" style="${not empty nhanVienEdit ? '' : 'display:none;'}">
                        <label>Trạng thái</label>
                        <select id="nvTrangThai" name="trangThai">
                            <option value="Đang làm việc" ${(empty nhanVienEdit or nhanVienEdit.trangThai == 'Đang làm việc') ? 'selected' : ''}>Đang làm việc</option>
                            <option value="Nghỉ việc" ${nhanVienEdit.trangThai == 'Nghỉ việc' ? 'selected' : ''}>Nghỉ việc</option>
                        </select>
                    </div>
                </div>
                <div class="modal-footer">
                    <button type="button" class="btn-secondary" onclick="closeNhanVienModal()">Hủy</button>
                    <button type="submit" id="nvSubmitBtn" class="btn-primary">
                        ${not empty nhanVienEdit ? 'Lưu cập nhật' : 'Thêm nhân viên'}
                    </button>
                </div>
            </div>
        </form>
    </div>
</div>

<script>
    const nvModal = document.getElementById("nhanVienModal");
    const nvDetailModal = document.getElementById("nhanVienDetailModal");
    const nvModalTitle = document.getElementById("nhanVienModalTitle");
    const nvAction = document.getElementById("nvAction");
    const nvMaNV = document.getElementById("nvMaNV");
    const nvHoTen = document.getElementById("nvHoTen");
    const nvNgaySinh = document.getElementById("nvNgaySinh");
    const nvGioiTinh = document.getElementById("nvGioiTinh");
    const nvQuocTich = document.getElementById("nvQuocTich");
    const nvQueQuan = document.getElementById("nvQueQuan");
    const nvNoiThuongTru = document.getElementById("nvNoiThuongTru");
    const nvSdt = document.getElementById("nvSdt");
    const nvEmail = document.getElementById("nvEmail");
    const nvCccd = document.getElementById("nvCccd");
    const nvTenChucVu = document.getElementById("nvTenChucVu");
    const nvMaTK = document.getElementById("nvMaTK");
    const nvTenDangNhap = document.getElementById("nvTenDangNhap");
    const nvMauKhau = document.getElementById("nvMauKhau");
    const nvTrangThaiGroup = document.getElementById("nvTrangThaiGroup");
    const nvTrangThai = document.getElementById("nvTrangThai");
    const nvSubmitBtn = document.getElementById("nvSubmitBtn");
    const requiredStars = document.querySelectorAll("#nhanVienForm .required-star");
    let currentDetailBtn = null;

    // Chặn nhập chữ cái vào ô Số điện thoại, chỉ cho phép nhập số (tối đa 10 số)
    nvSdt.oninput = function () {
        this.value = this.value.replace(/[^0-9]/g, "");
        // Ghi chú: /[^0-9]/g nghĩa là tìm tất cả ký tự KHÔNG phải số từ 0-9 rồi xóa đi
    };

    // Chặn nhập chữ cái vào ô CCCD, chỉ cho phép nhập số (tối đa 12 số)
    nvCccd.oninput = function () {
        this.value = this.value.replace(/[^0-9]/g, "");
        // Ghi chú: Giúp người dùng không gõ nhầm chữ hoặc dấu cách vào ô CCCD
    };

    function toggleAddRequiredFields(isAdd) {
        requiredStars.forEach(function (star) {
            star.style.display = isAdd ? "inline" : "none";
        });
        nvNgaySinh.required = isAdd;
        nvGioiTinh.required = isAdd;
        nvQuocTich.required = isAdd;
        nvQueQuan.required = isAdd;
        nvNoiThuongTru.required = isAdd;
        nvSdt.required = isAdd;
        nvEmail.required = isAdd;
        nvCccd.required = isAdd;
        nvTenChucVu.required = isAdd;
        nvMaTK.required = isAdd;
    }

    function openNhanVienDetailModal(btn) {
        currentDetailBtn = btn;
        document.getElementById("dtNgaySinh").textContent = (btn.dataset.ngaySinh || "").slice(0, 10) || "—";
        document.getElementById("dtQuocTich").textContent = btn.dataset.quocTich || "—";
        document.getElementById("dtQueQuan").textContent = btn.dataset.queQuan || "—";
        document.getElementById("dtNoiThuongTru").textContent = btn.dataset.noiThuongTru || "—";
        document.getElementById("dtSdt").textContent = btn.dataset.sdt || "—";
        document.getElementById("dtEmail").textContent = btn.dataset.email || "—";
        document.getElementById("dtCccd").textContent = btn.dataset.cccd || "—";
        document.getElementById("dtMaTK").textContent = btn.dataset.maTk || "—";
        document.getElementById("dtTenDangNhap").textContent = btn.dataset.tenDangNhap || "—";
        document.getElementById("dtMauKhau").textContent = btn.dataset.mauKhau || "—";
        nvDetailModal.classList.add("is-open");
    }

    function closeNhanVienDetailModal() {
        nvDetailModal.classList.remove("is-open");
    }

    function switchDetailToEdit() {
        closeNhanVienDetailModal();
        if (currentDetailBtn) {
            openNhanVienEditModal(currentDetailBtn);
        }
    }

    function openNhanVienAddModal() {
        nvModalTitle.textContent = "Thêm Nhân Viên Mới";
        nvAction.value = "add";
        nvMaNV.value = "";
        nvHoTen.value = "";
        nvNgaySinh.value = "";
        nvGioiTinh.value = "Nam";
        nvQuocTich.value = "";
        nvQueQuan.value = "";
        nvNoiThuongTru.value = "";
        nvSdt.value = "";
        nvEmail.value = "";
        nvCccd.value = "";
        nvTenChucVu.value = "Nhân viên bán hàng";
        nvMaTK.value = "";
        nvTenDangNhap.value = "";
        nvMauKhau.value = "";
        nvTrangThai.value = "Đang làm việc";
        nvTrangThaiGroup.style.display = "none";
        toggleAddRequiredFields(true);
        nvSubmitBtn.textContent = "Thêm nhân viên";
        nvModal.classList.add("is-open");
        nvHoTen.focus();
    }

    function openNhanVienEditModal(btn) {
        nvModalTitle.textContent = "Cập Nhật Nhân Viên";
        nvAction.value = "update";
        nvMaNV.value = btn.dataset.maNv || "";
        nvHoTen.value = btn.dataset.hoTen || "";
        nvNgaySinh.value = (btn.dataset.ngaySinh || "").slice(0, 10);
        nvGioiTinh.value = btn.dataset.gioiTinh || "Nam";
        nvQuocTich.value = btn.dataset.quocTich || "";
        nvQueQuan.value = btn.dataset.queQuan || "";
        nvNoiThuongTru.value = btn.dataset.noiThuongTru || "";
        nvSdt.value = btn.dataset.sdt || "";
        nvEmail.value = btn.dataset.email || "";
        nvCccd.value = btn.dataset.cccd || "";
        nvTenChucVu.value = btn.dataset.tenChucVu || "Nhân viên bán hàng";
        nvMaTK.value = btn.dataset.maTk || "";
        nvTenDangNhap.value = btn.dataset.tenDangNhap || "";
        nvMauKhau.value = btn.dataset.mauKhau || "";
        nvTrangThai.value = btn.dataset.trangThai || "Đang làm việc";
        nvTrangThaiGroup.style.display = "block";
        toggleAddRequiredFields(false);
        nvSubmitBtn.textContent = "Lưu cập nhật";
        nvModal.classList.add("is-open");
        nvHoTen.focus();
    }

    function closeNhanVienModal() {
        nvModal.classList.remove("is-open");
    }

    function handleBackdropClick(event, modalId) {
        if (event.target && event.target.id === modalId) {
            if (modalId === "nhanVienDetailModal") {
                closeNhanVienDetailModal();
            } else {
                closeNhanVienModal();
            }
        }
    }

    document.addEventListener("keydown", function (e) {
        if (e.key === "Escape") {
            closeNhanVienModal();
            closeNhanVienDetailModal();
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
        const searchInput = document.getElementById("nvSearchInput");
        const tbody = document.querySelector("table tbody");
        if (!searchInput || !tbody) return;
        const rows = Array.from(tbody.querySelectorAll("tr")).filter(function (tr) {
            return !tr.classList.contains("empty-row");
        });
        const colCount = rows.length > 0 ? rows[0].children.length : 8;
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
                tr.innerHTML = '<td colspan="' + colCount + '" class="empty-row">Không tìm thấy nhân viên phù hợp.</td>';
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