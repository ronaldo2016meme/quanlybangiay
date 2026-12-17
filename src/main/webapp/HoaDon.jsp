<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="fn" uri="jakarta.tags.functions" %>
<%@ taglib prefix="fmt" uri="jakarta.tags.fmt" %>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ include file="slidebar.jspf" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Quản Lý Hóa Đơn - AH9 Shoes</title>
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
        .logo-box img {
            height: 54px;
            width: auto;
            display: block;
            object-fit: contain;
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
            max-width: 1320px;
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
            margin: 0 0 14px;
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
        .toolbar input,
        .toolbar select {
            padding: 9px 12px;
            border: 1px solid #b8d4cf;
            border-radius: 8px;
            font-size: 14px;
            color: #102a27;
            background-color: #ffffff;
        }
        .toolbar input:focus,
        .toolbar select:focus {
            outline: none;
            border-color: #0F766E;
        }
        .btn-primary {
            padding: 8px 14px;
            background-color: #0F766E;
            color: #ffffff;
            border: none;
            border-radius: 8px;
            cursor: pointer;
            font-weight: bold;
            font-size: 13px;
            text-decoration: none;
            display: inline-block;
        }
        .btn-primary:hover {
            background-color: #115E59;
        }
        .btn-secondary {
            padding: 7px 12px;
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
        .table-wrap {
            overflow-x: auto;
        }
        table {
            width: 100%;
            border-collapse: collapse;
            font-size: 14px;
        }
        th, td {
            padding: 12px;
            text-align: left;
            border-bottom: 1px solid #dcebe8;
        }
        thead th {
            background-color: #115E59;
            color: #ffffff;
            font-weight: 600;
            white-space: nowrap;
        }
        tbody tr:hover {
            background-color: #f4faf8;
        }
        .empty-row {
            text-align: center;
            color: #52736f;
            padding: 28px !important;
        }
        .pagination-bar {
            margin-top: 14px;
            padding-top: 12px;
            border-top: 1px solid #dcebe8;
            display: flex;
            justify-content: space-between;
            align-items: center;
            gap: 10px;
            flex-wrap: wrap;
        }
        .pagination-info {
            font-size: 13px;
            color: #52736f;
            font-weight: 600;
        }
        .pagination-controls {
            display: flex;
            align-items: center;
            gap: 6px;
            flex-wrap: wrap;
        }
        .page-btn {
            min-width: 32px;
            height: 32px;
            padding: 0 10px;
            border: 1px solid #b8d4cf;
            background: #ffffff;
            color: #115E59;
            border-radius: 7px;
            font-size: 13px;
            font-weight: 700;
            cursor: pointer;
        }
        .page-btn:hover:not(:disabled):not(.active) {
            background: #f0fdfa;
            border-color: #0F766E;
        }
        .page-btn.active {
            background: #0F766E;
            color: #ffffff;
            border-color: #0F766E;
        }
        .page-btn:disabled {
            opacity: 0.45;
            cursor: not-allowed;
        }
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
        .modal-card {
            background: #ffffff;
            width: 100%;
            border-radius: 12px;
            padding: 20px 22px;
            box-shadow: 0 12px 32px rgba(17, 94, 89, 0.22);
            border: 1px solid #dcebe8;
        }
        .modal-card-lg {
            max-width: 900px;
            max-height: 88vh;
            overflow-y: auto;
        }
        .modal-header {
            display: flex;
            justify-content: space-between;
            align-items: flex-start;
            margin-bottom: 14px;
            padding-bottom: 12px;
            border-bottom: 1px solid #dcebe8;
            gap: 12px;
        }
        .modal-header h4 {
            margin: 0;
            font-size: 16px;
            color: #115E59;
        }
        .detail-meta-grid {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(190px, 1fr));
            gap: 10px;
            background: #f4f8f7;
            border: 1px solid #dcebe8;
            border-radius: 10px;
            padding: 12px 14px;
            margin-bottom: 14px;
            font-size: 13px;
        }
        .detail-meta-item span {
            display: block;
            color: #52736f;
            font-size: 12px;
            margin-bottom: 2px;
        }
        .detail-meta-item strong {
            color: #102a27;
            font-size: 14px;
        }
    </style>
</head>
<body>

<div class="main-wrapper">
    <div class="topbar">
        <h2>Quản Lý Hóa Đơn</h2>
        <div><strong>Tổng hóa đơn:</strong> ${not empty listHoaDon ? listHoaDon.size() : 0}</div>
    </div>

    <div class="container">
        <div class="card-box">
            <div class="toolbar" style="margin-bottom: 14px;">
                <h3 style="margin: 0;">Danh Sách Hóa Đơn</h3>
                <form id="filterHoaDonForm" action="${pageContext.request.contextPath}/HoaDon" method="GET" style="display:flex; gap:8px; flex-wrap:wrap; align-items:center;">
                    <input type="text" name="keyword" value="${param.keyword}" placeholder="Tìm mã HD, khách hàng, nhân viên, SĐT...">
                    <select name="trangThai">
                        <option value="">-- Tất cả trạng thái --</option>
                        <option value="Đã thanh toán" ${param.trangThai == 'Đã thanh toán' ? 'selected' : ''}>Đã thanh toán</option>
                        <option value="Chờ thanh toán" ${param.trangThai == 'Chờ thanh toán' ? 'selected' : ''}>Chờ thanh toán</option>
                        <option value="Đã hủy" ${param.trangThai == 'Đã hủy' ? 'selected' : ''}>Đã hủy</option>
                    </select>
                    <button type="submit" class="btn-primary">Tìm kiếm</button>
                    <c:if test="${not empty param.keyword or not empty param.trangThai}">
                        <a href="${pageContext.request.contextPath}/HoaDon" class="btn-secondary">Đặt lại</a>
                    </c:if>
                </form>
            </div>

            <div class="table-wrap">
                <table>
                    <thead>
                    <tr>
                        <th>Mã Hóa Đơn</th>
                        <th>Ngày Lập</th>
                        <th>Khách Hàng</th>
                        <th>Số Điện Thoại</th>
                        <th>Tổng Tiền</th>
                        <th>Phương Thức Thanh Toán</th>
                        <th>Nhân Viên</th>
                        <th>Thao Tác</th>
                    </tr>
                    </thead>
                    <tbody id="hoaDonTableBody">
                    <c:choose>
                        <c:when test="${not empty listHoaDon}">
                            <c:forEach items="${listHoaDon}" var="hd">
                                <tr class="js-hoadon-row">
                                    <td>${hd.maHD}</td>
                                    <td>${hd.ngayLap}</td>
                                    <td>
                                        <c:choose>
                                            <c:when test="${not empty hd.khachHang and not empty hd.khachHang.hoTen}">${hd.khachHang.hoTen}</c:when>
                                            <c:when test="${not empty hd.hoTen}">${hd.hoTen}</c:when>
                                            <c:otherwise>Khách lẻ</c:otherwise>
                                        </c:choose>
                                    </td>
                                    <td>${hd.sdt}</td>
                                    <td><fmt:formatNumber value="${hd.tongTien}" pattern="#,##0"/> VND</td>
                                    <td>${hd.phuongThucThanhToan}</td>
                                    <td>
                                        <c:choose>
                                            <c:when test="${not empty hd.nhanVien and not empty hd.nhanVien.hoTen}">${hd.nhanVien.hoTen}</c:when>
                                            <c:otherwise>—</c:otherwise>
                                        </c:choose>
                                    </td>
                                    <td>
                                        <a href="${pageContext.request.contextPath}/HoaDon?detailId=${hd.maHD}" class="btn-secondary">Chi tiết</a>
                                    </td>
                                </tr>
                            </c:forEach>
                        </c:when>
                        <c:otherwise>
                            <tr>
                                <td colspan="8" class="empty-row">Chưa có dữ liệu hóa đơn.</td>
                            </tr>
                        </c:otherwise>
                    </c:choose>
                    </tbody>
                </table>
            </div>

            <div class="pagination-bar" id="hoaDonPaginationBar" style="display:none;">
                <div class="pagination-info" id="hdPaginationInfo"></div>
                <div class="pagination-controls" id="hdPaginationControls"></div>
            </div>
        </div>
    </div>
</div>

<!-- Popup Chi Tiết Hóa Đơn -->
<c:if test="${not empty hdDetail}">
    <c:set var="khDetailTen" value="${not empty hdDetail.khachHang and not empty hdDetail.khachHang.hoTen ? hdDetail.khachHang.hoTen : (not empty hdDetail.hoTen ? hdDetail.hoTen : 'Khách lẻ')}" />
    <c:set var="khDetailSdt" value="${not empty hdDetail.sdt ? hdDetail.sdt : (not empty hdDetail.khachHang and not empty hdDetail.khachHang.sdt ? hdDetail.khachHang.sdt : '—')}" />
    <c:set var="nvDetailTen" value="${not empty hdDetail.nhanVien and not empty hdDetail.nhanVien.hoTen ? hdDetail.nhanVien.hoTen : '—'}" />

    <div id="detailHoaDonModal" class="modal-backdrop show">
        <div class="modal-card modal-card-lg">
            <div class="modal-header">
                <div>
                    <h4>Chi Tiết Hóa Đơn #${hdDetail.maHD}</h4>
                    <div style="font-size: 13px; color: #52736f; margin-top: 4px;">
                        <strong>Khách hàng:</strong> ${khDetailTen} |
                        <strong>SĐT:</strong> ${khDetailSdt} |
                        <strong>Nhân viên:</strong> ${nvDetailTen}
                    </div>
                </div>
                <a href="${pageContext.request.contextPath}/HoaDon" class="btn-secondary">Đóng</a>
            </div>

            <div class="detail-meta-grid">
                <div class="detail-meta-item">
                    <span>Số điện thoại</span>
                    <strong>${khDetailSdt}</strong>
                </div>
                <div class="detail-meta-item">
                    <span>Ngày lập</span>
                    <strong>${not empty hdDetail.ngayLap ? hdDetail.ngayLap : '—'}</strong>
                </div>
                <div class="detail-meta-item">
                    <span>Trạng thái &amp; Thanh toán</span>
                    <strong>${not empty hdDetail.trangThaiHoaDon ? hdDetail.trangThaiHoaDon : '—'} (${not empty hdDetail.phuongThucThanhToan ? hdDetail.phuongThucThanhToan : '—'})</strong>
                </div>
                <div class="detail-meta-item">
                    <span>Tiền giảm</span>
                    <strong><fmt:formatNumber value="${not empty hdDetail.tienGiam ? hdDetail.tienGiam : 0}" pattern="#,##0"/> VND</strong>
                </div>
                <div class="detail-meta-item">
                    <span>Tiền thừa</span>
                    <strong><fmt:formatNumber value="${not empty hdDetail.tienThua ? hdDetail.tienThua : 0}" pattern="#,##0"/> VND</strong>
                </div>
                <div class="detail-meta-item">
                    <span>Tổng tiền</span>
                    <strong style="color:#0F766E;"><fmt:formatNumber value="${hdDetail.tongTien}" pattern="#,##0"/> VND</strong>
                </div>
            </div>

            <div class="table-wrap">
                <table>
                    <thead>
                    <tr>
                        <th>Mã CT</th>
                        <th>Sản Phẩm / Biến Thể</th>
                        <th>Số Lượng</th>
                        <th>Đơn Giá</th>
                        <th>Thành Tiền</th>
                    </tr>
                    </thead>
                    <tbody>
                    <c:choose>
                        <c:when test="${not empty listChiTietHD}">
                            <c:forEach items="${listChiTietHD}" var="ct">
                                <tr>
                                    <td>${ct.maCTHD}</td>
                                    <td>
                                        <c:choose>
                                            <c:when test="${not empty ct.sanPhamChiTiet and not empty ct.sanPhamChiTiet.sanPham}">
                                                ${ct.sanPhamChiTiet.sanPham.tenSP}
                                                <c:if test="${not empty ct.sanPhamChiTiet.mauSac}"> - ${ct.sanPhamChiTiet.mauSac.tenMau}</c:if>
                                                <c:if test="${not empty ct.sanPhamChiTiet.size}"> - Size ${ct.sanPhamChiTiet.size.tenSize}</c:if>
                                            </c:when>
                                            <c:otherwise>Biến thể #${ct.sanPhamChiTiet.maSPCT}</c:otherwise>
                                        </c:choose>
                                    </td>
                                    <td>${ct.soLuong}</td>
                                    <td><fmt:formatNumber value="${ct.donGia}" pattern="#,##0"/> VND</td>
                                    <td><fmt:formatNumber value="${ct.soLuong * ct.donGia}" pattern="#,##0"/> VND</td>
                                </tr>
                            </c:forEach>
                        </c:when>
                        <c:otherwise>
                            <tr>
                                <td colspan="5" class="empty-row">Hóa đơn này chưa có chi tiết sản phẩm.</td>
                            </tr>
                        </c:otherwise>
                    </c:choose>
                    </tbody>
                </table>
            </div>
        </div>
    </div>
</c:if>

<script>
    (function () {
        const HD_PER_PAGE = 10;
        const HD_PAGE_KEY = "ah9_hoadon_page";
        const rows = Array.from(document.querySelectorAll("#hoaDonTableBody tr.js-hoadon-row"));
        const bar = document.getElementById("hoaDonPaginationBar");
        const infoEl = document.getElementById("hdPaginationInfo");
        const ctrlEl = document.getElementById("hdPaginationControls");

        if (!rows.length || !bar || !infoEl || !ctrlEl) return;

        let currentPage = parseInt(sessionStorage.getItem(HD_PAGE_KEY) || "1", 10);
        if (!Number.isFinite(currentPage) || currentPage < 1) {
            currentPage = 1;
        }

        function renderHoaDonPagination() {
            const totalItems = rows.length;
            const totalPages = Math.max(1, Math.ceil(totalItems / HD_PER_PAGE));

            if (currentPage < 1) currentPage = 1;
            if (currentPage > totalPages) currentPage = totalPages;
            sessionStorage.setItem(HD_PAGE_KEY, String(currentPage));

            const startIdx = (currentPage - 1) * HD_PER_PAGE;
            const endIdx = Math.min(startIdx + HD_PER_PAGE, totalItems);

            rows.forEach((row, idx) => {
                row.style.display = (idx >= startIdx && idx < endIdx) ? "" : "none";
            });

            if (totalPages <= 1) {
                bar.style.display = "none";
                ctrlEl.innerHTML = "";
                return;
            }

            bar.style.display = "flex";
            infoEl.textContent = "Hiển thị " + (startIdx + 1) + "–" + endIdx + " / " + totalItems + " hóa đơn (Trang " + currentPage + "/" + totalPages + ")";

            let html = "";
            html += "<button type='button' class='page-btn' onclick='goToHoaDonPage(" + (currentPage - 1) + ")' " + (currentPage === 1 ? "disabled" : "") + ">‹ Trước</button>";

            for (let p = 1; p <= totalPages; p++) {
                if (p === 1 || p === totalPages || Math.abs(p - currentPage) <= 1) {
                    html += "<button type='button' class='page-btn" + (p === currentPage ? " active" : "") + "' onclick='goToHoaDonPage(" + p + ")' >" + p + "</button>";
                } else if (p === currentPage - 2 || p === currentPage + 2) {
                    html += "<span style='padding:0 4px;color:#64748b;font-weight:700;'>...</span>";
                }
            }

            html += "<button type='button' class='page-btn' onclick='goToHoaDonPage(" + (currentPage + 1) + ")' " + (currentPage === totalPages ? "disabled" : "") + ">Sau ›</button>";
            ctrlEl.innerHTML = html;
        }

        window.goToHoaDonPage = function (page) {
            currentPage = page;
            renderHoaDonPagination();
            const tableWrap = document.querySelector(".table-wrap");
            if (tableWrap) {
                tableWrap.scrollIntoView({ behavior: "smooth", block: "nearest" });
            }
        };

        const filterForm = document.getElementById("filterHoaDonForm");
        if (filterForm) {
            filterForm.addEventListener("submit", function () {
                sessionStorage.setItem(HD_PAGE_KEY, "1");
            });
        }

        renderHoaDonPagination();
    })();
</script>

</body>
</html>