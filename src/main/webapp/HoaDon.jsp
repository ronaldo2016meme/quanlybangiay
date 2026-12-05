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
            background-color: #eef2f6;
            color: #132232;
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
            max-width: 1320px;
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
            margin: 0 0 14px;
            font-size: 16px;
            color: #132232;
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
            border: 1px solid #cbd5e1;
            border-radius: 8px;
            font-size: 14px;
            background-color: #ffffff;
        }
        .btn-primary {
            padding: 8px 14px;
            background-color: #2563eb;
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
            background-color: #1d4ed8;
        }
        .btn-secondary {
            padding: 7px 12px;
            background-color: #e2e8f0;
            color: #132232;
            border: none;
            border-radius: 8px;
            cursor: pointer;
            font-weight: bold;
            font-size: 13px;
            text-decoration: none;
            display: inline-block;
        }
        .btn-secondary:hover {
            background-color: #cbd5e1;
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
            border-bottom: 1px solid #e2e8f0;
        }
        thead th {
            background-color: #132232;
            color: #ffffff;
            font-weight: 600;
            white-space: nowrap;
        }
        tbody tr:hover {
            background-color: #f8fafc;
        }
        .empty-row {
            text-align: center;
            color: #64748b;
            padding: 28px !important;
        }
        .modal-backdrop {
            display: none;
            position: fixed;
            inset: 0;
            background: rgba(15, 23, 42, 0.55);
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
            box-shadow: 0 12px 32px rgba(15, 23, 42, 0.25);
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
            border-bottom: 1px solid #e2e8f0;
            gap: 12px;
        }
        .modal-header h4 {
            margin: 0;
            font-size: 16px;
            color: #132232;
        }
        .detail-meta-grid {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(190px, 1fr));
            gap: 10px;
            background: #f8fafc;
            border: 1px solid #e2e8f0;
            border-radius: 10px;
            padding: 12px 14px;
            margin-bottom: 14px;
            font-size: 13px;
        }
        .detail-meta-item span {
            display: block;
            color: #64748b;
            font-size: 12px;
            margin-bottom: 2px;
        }
        .detail-meta-item strong {
            color: #132232;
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
                <form action="${pageContext.request.contextPath}/HoaDon" method="GET" style="display:flex; gap:8px; flex-wrap:wrap; align-items:center;">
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
                    <tbody>
                    <c:choose>
                        <c:when test="${not empty listHoaDon}">
                            <c:forEach items="${listHoaDon}" var="hd">
                                <tr>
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
                    <div style="font-size: 13px; color: #475569; margin-top: 4px;">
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
                    <strong style="color:#2563eb;"><fmt:formatNumber value="${hdDetail.tongTien}" pattern="#,##0"/> VND</strong>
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

</body>
</html>