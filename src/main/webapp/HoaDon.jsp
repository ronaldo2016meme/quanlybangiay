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
         { box-sizing: border-box; }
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
        .form-grid {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(210px, 1fr));
            gap: 12px;
            margin-bottom: 14px;
        }
        .form-group label {
            display: block;
            font-size: 13px;
            font-weight: 600;
            margin-bottom: 6px;
            color: #334155;
        }
        .form-group input,
        .form-group select {
            width: 100%;
            padding: 9px 12px;
            border: 1px solid #cbd5e1;
            border-radius: 8px;
            font-size: 14px;
            color: #132232;
            background-color: #ffffff;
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
            padding: 9px 16px;
            background-color: #2563eb;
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
    </style>
</head>
<body>

<div class="main-wrapper">
    <div class="topbar">
        <h2>Quản Lý Hóa Đơn</h2>
        <div><strong>Tổng hóa đơn:</strong> ${not empty listHoaDon ? listHoaDon.size() : 0}</div>
    </div>

    <div class="container">
        <c:if test="${not empty hdDetail}">
            <div class="card-box">
                <div class="toolbar" style="margin-bottom: 14px;">
                    <h3 style="margin: 0;">Chi Tiết Hóa Đơn #${hdDetail.maHD} — ${hdDetail.hoTen}</h3>
                    <a href="${pageContext.request.contextPath}/HoaDon" class="btn-secondary">Đóng</a>
                </div>

                <form action="${pageContext.request.contextPath}/HoaDon" method="POST">
                    <input type="hidden" name="action" value="updateChiTiet">
                    <input type="hidden" name="maHD" value="${hdDetail.maHD}">

                    <div class="table-wrap" style="margin-bottom: 14px;">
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
                                            <td>
                                                <input type="hidden" name="maCTHD" value="${ct.maCTHD}">
                                                <input type="number" name="soLuong_${ct.maCTHD}" value="${ct.soLuong}" min="0" style="width:90px; padding:6px 8px; border:1px solid #cbd5e1; border-radius:6px;">
                                            </td>
                                            <td>
                                                <input type="number" step="0.01" name="donGia_${ct.maCTHD}" value="${ct.donGia}" min="0" style="width:140px; padding:6px 8px; border:1px solid #cbd5e1; border-radius:6px;">
                                            </td>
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

                    <button type="submit" class="btn-primary">Lưu chi tiết hóa đơn</button>
                </form>
            </div>
        </c:if>

        <div class="card-box">
            <div class="toolbar" style="margin-bottom: 14px;">
                <h3 style="margin: 0;">Danh Sách Hóa Đơn</h3>
                <form action="${pageContext.request.contextPath}/HoaDon" method="GET" style="display:flex; gap:8px; flex-wrap:wrap; align-items:center;">
                    <input type="text" name="keyword" value="${param.keyword}" placeholder="Tìm mã HD, họ tên, SĐT...">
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
                        <th>Họ Tên</th>
                        <th>Số Điện Thoại</th>
                        <th>Tổng Tiền</th>
                        <th>Tiền Giảm</th>
                        <th>Tiền Thừa</th>
                        <th>Phương Thức Thanh Toán</th>
                        <th>Mã Nhân Viên</th>
                        <th>Mã Khách Hàng</th>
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
                                    <td>${hd.hoTen}</td>
                                    <td>${hd.sdt}</td>
                                    <td><fmt:formatNumber value="${hd.tongTien}" pattern="#,##0"/> VND</td>
                                    <td><fmt:formatNumber value="${hd.tienGiam}" pattern="#,##0"/> VND</td>
                                    <td><fmt:formatNumber value="${hd.tienThua}" pattern="#,##0"/> VND</td>
                                    <td>${hd.phuongThucThanhToan}</td>
                                    <td>${hd.nhanVien.maNV}</td>
                                    <td>${hd.khachHang.maKH}</td>
                                    <td>
                                        <a href="${pageContext.request.contextPath}/HoaDon?detailId=${hd.maHD}" class="btn-secondary">Chi tiết</a>
                                    </td>
                                </tr>
                            </c:forEach>
                        </c:when>
                        <c:otherwise>
                            <tr>
                                <td colspan="11" class="empty-row">Chưa có dữ liệu hóa đơn.</td>
                            </tr>
                        </c:otherwise>
                    </c:choose>
                    </tbody>
                </table>
            </div>
        </div>
    </div>
</div>

</body>
</html>