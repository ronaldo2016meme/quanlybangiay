<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="fn" uri="jakarta.tags.functions" %>
<%@ include file="slidebar.jspf" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Thống Kê Doanh Thu - AH9 Shoes</title>
    <script src="https://cdn.jsdelivr.net/npm/chart.js"></script>
    <style>
        *, *::before, *::after { box-sizing: border-box; }
        html, body {
            overflow-x: hidden;
            max-width: 100%;
        }
        body {
            font-family: Arial, sans-serif;
            margin: 0;
            background-color: #f4f8f7;
            color: #102a27;
            display: flex;
            min-height: 100vh;
        }
        .topbar {
            background-color: #ffffff;
            padding: 12px 22px;
            border-bottom: 1px solid #d5e5e2;
            display: flex;
            justify-content: space-between;
            align-items: center;
            gap: 10px;
            flex-wrap: wrap;
        }
        .topbar h2 {
            margin: 0;
            font-size: 17px;
            color: #115E59;
        }
        .container {
            max-width: 100%;
            width: 100%;
            margin: 16px auto;
            padding: 0 18px;
            overflow-x: hidden;
        }
        .stats-grid {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(185px, 1fr));
            gap: 12px;
            margin-bottom: 14px;
        }
        .stat-card {
            background: #ffffff;
            border-radius: 10px;
            padding: 12px 14px;
            box-shadow: 0 3px 10px rgba(17, 94, 89, 0.05);
            border: 1px solid #dcebe8;
            border-left: 4px solid #0F766E;
            min-width: 0;
        }
        .stat-label {
            font-size: 12px;
            font-weight: 600;
            color: #52736f;
            margin-bottom: 4px;
        }
        .stat-value {
            font-size: 18px;
            font-weight: 800;
            color: #115E59;
            word-break: break-word;
        }
        .stat-sub {
            font-size: 11.5px;
            color: #52736f;
            margin-top: 4px;
        }
        .stat-breakdown {
            margin-top: 7px;
            padding-top: 6px;
            border-top: 1px dashed #d5e5e2;
            font-size: 11.5px;
            color: #264642;
            display: flex;
            flex-direction: column;
            gap: 2px;
        }
        .stat-breakdown span strong {
            color: #102a27;
        }
        .two-col-grid {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(290px, 1fr));
            gap: 14px;
            margin-bottom: 14px;
        }
        .card-box {
            background: #ffffff;
            border-radius: 10px;
            padding: 14px 16px;
            box-shadow: 0 3px 10px rgba(17, 94, 89, 0.05);
            border: 1px solid #dcebe8;
            margin-bottom: 14px;
            min-width: 0;
            overflow-x: hidden;
        }
        .two-col-grid .card-box {
            margin-bottom: 0;
        }
        .card-box h3 {
            margin: 0 0 10px;
            font-size: 14.5px;
            color: #115E59;
        }
        .top-period-bar {
            display: flex;
            align-items: center;
            gap: 6px;
            flex-wrap: wrap;
            padding-bottom: 10px;
            margin-bottom: 12px;
            border-bottom: 1px dashed #d5e5e2;
        }
        .top-period-label {
            font-size: 12px;
            font-weight: 700;
            color: #264642;
            margin-right: 4px;
        }
        .filter-form {
            display: flex;
            gap: 10px;
            flex-wrap: wrap;
            align-items: flex-end;
        }
        .filter-group label {
            display: block;
            font-size: 12px;
            font-weight: 600;
            margin-bottom: 4px;
            color: #264642;
        }
        .filter-group input,
        .filter-group select {
            padding: 7px 10px;
            border: 1px solid #b8d4cf;
            border-radius: 8px;
            font-size: 13px;
            color: #102a27;
            background-color: #ffffff;
        }
        .filter-group input:focus,
        .filter-group select:focus {
            outline: none;
            border-color: #0F766E;
        }
        .btn-primary {
            padding: 7px 13px;
            background-color: #0F766E;
            color: #ffffff;
            border: none;
            border-radius: 8px;
            cursor: pointer;
            font-weight: bold;
            font-size: 12.5px;
            text-decoration: none;
            display: inline-block;
        }
        .btn-primary:hover {
            background-color: #115E59;
        }
        .btn-success {
            padding: 7px 12px;
            background-color: #15803d;
            color: #ffffff;
            border: none;
            border-radius: 8px;
            cursor: pointer;
            font-weight: bold;
            font-size: 12.5px;
            text-decoration: none;
            display: inline-block;
        }
        .btn-success:hover {
            background-color: #166534;
        }
        .btn-secondary {
            padding: 7px 12px;
            background-color: #e6f2ef;
            color: #115E59;
            border: 1px solid #b8d4cf;
            border-radius: 8px;
            cursor: pointer;
            font-weight: bold;
            font-size: 12.5px;
            text-decoration: none;
            display: inline-block;
        }
        .btn-secondary:hover,
        .btn-secondary.active {
            background-color: #0F766E;
            color: #ffffff;
            border-color: #0F766E;
        }
        .period-tabs {
            display: flex;
            gap: 6px;
            flex-wrap: wrap;
            margin-bottom: 10px;
        }
        .period-panel {
            display: none;
        }
        .period-panel.active {
            display: block;
        }
        .table-wrap {
            width: 100%;
            overflow-x: hidden;
        }
        table {
            width: 100%;
            border-collapse: collapse;
            font-size: 12.5px;
            table-layout: auto;
        }
        th, td {
            padding: 8px 8px;
            text-align: left;
            border-bottom: 1px solid #dcebe8;
            word-break: break-word;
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
            padding: 18px !important;
        }
        .pagination-bar {
            display: flex;
            justify-content: space-between;
            align-items: center;
            flex-wrap: wrap;
            gap: 8px;
            margin-top: 10px;
            font-size: 12.5px;
            color: #264642;
        }
        .pagination-links {
            display: flex;
            gap: 5px;
            flex-wrap: wrap;
        }
        .page-link {
            padding: 5px 10px;
            border: 1px solid #b8d4cf;
            border-radius: 6px;
            text-decoration: none;
            color: #115E59;
            background: #ffffff;
            font-weight: 600;
            font-size: 12px;
        }
        .page-link.active {
            background: #0F766E;
            color: #ffffff;
            border-color: #0F766E;
        }
    </style>
</head>
<body>

<c:set var="tienMat" value="${not empty doanhThuTheoPhuongThuc['Tiền mặt'] ? doanhThuTheoPhuongThuc['Tiền mặt'] : 0}" />
<c:set var="tienChuyenKhoan" value="${not empty doanhThuTheoPhuongThuc['Chuyển khoản'] ? doanhThuTheoPhuongThuc['Chuyển khoản'] : 0}" />

<div class="main-wrapper">
    <div class="topbar">
        <h2>Thống Kê Doanh Thu</h2>
        <div style="font-size:13px;"><strong>Khoảng thời gian:</strong> ${tuNgay} → ${denNgay}</div>
    </div>

    <div class="container">
        <div class="card-box">
            <h3>Bộ Lọc &amp; Xuất Báo Cáo</h3>

            <div class="top-period-bar" id="topKySelector">
                <span class="top-period-label">Mức thời gian:</span>
                <button type="button" class="btn-secondary ${kyLoai == 'TUAN' ? 'active' : ''}" data-ky="TUAN" data-period="panel-tuan" onclick="selectKyChinh(this)">Tuần</button>
                <button type="button" class="btn-secondary ${kyLoai == 'QUY' ? 'active' : ''}" data-ky="QUY" data-period="panel-quy" onclick="selectKyChinh(this)">Quý</button>
                <button type="button" class="btn-secondary ${kyLoai == 'THANG' ? 'active' : ''}" data-ky="THANG" data-period="panel-thang" onclick="selectKyChinh(this)">Tháng</button>
                <button type="button" class="btn-secondary ${kyLoai == 'NAM' ? 'active' : ''}" data-ky="NAM" data-period="panel-nam" onclick="selectKyChinh(this)">Năm</button>
            </div>

            <form id="filterForm" action="${pageContext.request.contextPath}/DoanhThu" method="GET" class="filter-form">
                <input type="hidden" id="kyLoaiInput" name="kyLoai" value="${kyLoai}">
                <input type="hidden" name="pageSize" value="${pageSize}">
                <div class="filter-group">
                    <label>Từ Ngày</label>
                    <input type="date" name="tuNgay" value="${tuNgay}">
                </div>
                <div class="filter-group">
                    <label>Đến Ngày</label>
                    <input type="date" name="denNgay" value="${denNgay}">
                </div>
                <div class="filter-group">
                    <label>Phương Thức Thanh Toán</label>
                    <select name="phuongThuc">
                        <option value="">-- Tất cả --</option>
                        <option value="Tiền mặt" ${phuongThuc == 'Tiền mặt' ? 'selected' : ''}>Tiền mặt</option>
                        <option value="Chuyển khoản" ${phuongThuc == 'Chuyển khoản' ? 'selected' : ''}>Chuyển khoản</option>
                    </select>
                </div>
                <button type="submit" class="btn-primary">Thống kê</button>
                <button type="button" class="btn-secondary" onclick="capNhatDoanhThuRealtime()">Cập nhật JSON</button>
                <a href="${pageContext.request.contextPath}/DoanhThu?tuNgay=${tuNgay}&denNgay=${denNgay}&phuongThuc=${phuongThuc}&kyLoai=${kyLoai}&export=csv" class="btn-success">Xuất CSV</a>
                <a href="${pageContext.request.contextPath}/DoanhThu" class="btn-secondary">30 ngày gần nhất</a>
            </form>
        </div>

        <div class="stats-grid">
            <div class="stat-card">
                <div class="stat-label" id="lblCard1">Doanh Thu Hôm Nay</div>
                <div class="stat-value" id="rtDoanhThuHomNay"><fmt:formatNumber value="${doanhThuHomNay}" pattern="#,##0"/> đ</div>
                <div class="stat-sub" id="rtSoHoaDonHomNay">${soHoaDonHomNay} hóa đơn hôm nay</div>
            </div>
            <div class="stat-card">
                <div class="stat-label" id="lblCard2">Tổng Doanh Thu Thực Thu</div>
                <div class="stat-value" id="rtTongDoanhThu"><fmt:formatNumber value="${tongDoanhThu}" pattern="#,##0"/> đ</div>
                <div class="stat-sub" id="subCard2">Trong khoảng ${tuNgay} → ${denNgay}</div>
                <div class="stat-breakdown">
                    <span>Tiền mặt: <strong id="rtTienMat"><fmt:formatNumber value="${tienMat}" pattern="#,##0"/> đ</strong></span>
                    <span>Chuyển khoản: <strong id="rtTienChuyenKhoan"><fmt:formatNumber value="${tienChuyenKhoan}" pattern="#,##0"/> đ</strong></span>
                </div>
            </div>
            <div class="stat-card">
                <div class="stat-label" id="lblCard3">Số Hóa Đơn</div>
                <div class="stat-value" id="rtSoHoaDon">${soHoaDon}</div>
                <div class="stat-sub" id="rtTongTienGiam">Tổng giảm: <fmt:formatNumber value="${tongTienGiam}" pattern="#,##0"/> đ</div>
            </div>
            <div class="stat-card">
                <div class="stat-label" id="lblCard4">Doanh Thu Trung Bình / HĐ</div>
                <div class="stat-value" id="rtGiaTriTrungBinh"><fmt:formatNumber value="${giaTriTrungBinh}" pattern="#,##0"/> đ</div>
                <div class="stat-sub" id="subCard4">Tính trên hóa đơn hợp lệ</div>
            </div>
        </div>

        <jsp:include page="Chart.jsp" />

        <div class="card-box">
            <h3 id="periodTableTitle">Doanh Thu Chi Tiết Theo Kỳ</h3>
            <div class="period-tabs" id="bottomKyTabs">
                <button type="button" class="btn-secondary ${kyLoai == 'TUAN' ? 'active' : ''}" data-ky="TUAN" data-period="panel-tuan" onclick="selectKyChinh(this)">Theo Tuần (${fn:length(listTheoTuan)})</button>
                <button type="button" class="btn-secondary ${kyLoai == 'QUY' ? 'active' : ''}" data-ky="QUY" data-period="panel-quy" onclick="selectKyChinh(this)">Theo Quý (${fn:length(listTheoQuy)})</button>
                <button type="button" class="btn-secondary ${kyLoai == 'THANG' ? 'active' : ''}" data-ky="THANG" data-period="panel-thang" onclick="selectKyChinh(this)">Theo Tháng (${fn:length(listTheoThang)})</button>
                <button type="button" class="btn-secondary ${kyLoai == 'NAM' ? 'active' : ''}" data-ky="NAM" data-period="panel-nam" onclick="selectKyChinh(this)">Theo Năm (${fn:length(listTheoNam)})</button>
            </div>

            <div id="panel-tuan" class="period-panel ${kyLoai == 'TUAN' ? 'active' : ''}">
                <div class="table-wrap">
                    <table>
                        <thead>
                        <tr><th>Tuần</th><th>Số Hóa Đơn</th><th>Doanh Thu</th></tr>
                        </thead>
                        <tbody>
                        <c:choose>
                            <c:when test="${not empty listTheoTuan}">
                                <c:forEach items="${listTheoTuan}" var="item">
                                    <tr><td>${item.ky}</td><td>${item.soHoaDon}</td><td><fmt:formatNumber value="${item.doanhThu}" pattern="#,##0"/> đ</td></tr>
                                </c:forEach>
                            </c:when>
                            <c:otherwise><tr><td colspan="3" class="empty-row">Chưa có dữ liệu theo tuần.</td></tr></c:otherwise>
                        </c:choose>
                        </tbody>
                    </table>
                </div>
            </div>

            <div id="panel-quy" class="period-panel ${kyLoai == 'QUY' ? 'active' : ''}">
                <div class="table-wrap">
                    <table>
                        <thead>
                        <tr><th>Quý</th><th>Số Hóa Đơn</th><th>Doanh Thu</th></tr>
                        </thead>
                        <tbody>
                        <c:choose>
                            <c:when test="${not empty listTheoQuy}">
                                <c:forEach items="${listTheoQuy}" var="item">
                                    <tr><td>${item.ky}</td><td>${item.soHoaDon}</td><td><fmt:formatNumber value="${item.doanhThu}" pattern="#,##0"/> đ</td></tr>
                                </c:forEach>
                            </c:when>
                            <c:otherwise><tr><td colspan="3" class="empty-row">Chưa có dữ liệu theo quý.</td></tr></c:otherwise>
                        </c:choose>
                        </tbody>
                    </table>
                </div>
            </div>

            <div id="panel-thang" class="period-panel ${kyLoai == 'THANG' ? 'active' : ''}">
                <div class="table-wrap">
                    <table>
                        <thead>
                        <tr><th>Tháng</th><th>Số Hóa Đơn</th><th>Doanh Thu</th></tr>
                        </thead>
                        <tbody>
                        <c:choose>
                            <c:when test="${not empty listTheoThang}">
                                <c:forEach items="${listTheoThang}" var="item">
                                    <tr><td>${item.ky}</td><td>${item.soHoaDon}</td><td><fmt:formatNumber value="${item.doanhThu}" pattern="#,##0"/> đ</td></tr>
                                </c:forEach>
                            </c:when>
                            <c:otherwise><tr><td colspan="3" class="empty-row">Chưa có dữ liệu theo tháng.</td></tr></c:otherwise>
                        </c:choose>
                        </tbody>
                    </table>
                </div>
            </div>

            <div id="panel-nam" class="period-panel ${kyLoai == 'NAM' ? 'active' : ''}">
                <div class="table-wrap">
                    <table>
                        <thead>
                        <tr><th>Năm</th><th>Số Hóa Đơn</th><th>Doanh Thu</th></tr>
                        </thead>
                        <tbody>
                        <c:choose>
                            <c:when test="${not empty listTheoNam}">
                                <c:forEach items="${listTheoNam}" var="item">
                                    <tr><td>${item.ky}</td><td>${item.soHoaDon}</td><td><fmt:formatNumber value="${item.doanhThu}" pattern="#,##0"/> đ</td></tr>
                                </c:forEach>
                            </c:when>
                            <c:otherwise><tr><td colspan="3" class="empty-row">Chưa có dữ liệu theo năm.</td></tr></c:otherwise>
                        </c:choose>
                        </tbody>
                    </table>
                </div>
            </div>
        </div>

        <div class="two-col-grid">
            <div class="card-box">
                <h3>Doanh Thu Theo Nhân Viên</h3>
                <div class="table-wrap">
                    <table>
                        <thead>
                        <tr><th>Nhân Viên</th><th>Số HĐ</th><th>Doanh Thu</th></tr>
                        </thead>
                        <tbody>
                        <c:choose>
                            <c:when test="${not empty listNhanVienDoanhThu}">
                                <c:forEach items="${listNhanVienDoanhThu}" var="nvdt">
                                    <tr>
                                        <td>${nvdt.tenNhanVien}</td>
                                        <td>${nvdt.soHoaDon}</td>
                                        <td><fmt:formatNumber value="${nvdt.doanhThu}" pattern="#,##0"/> đ</td>
                                    </tr>
                                </c:forEach>
                            </c:when>
                            <c:otherwise><tr><td colspan="3" class="empty-row">Chưa có dữ liệu nhân viên.</td></tr></c:otherwise>
                        </c:choose>
                        </tbody>
                    </table>
                </div>
            </div>

            <div class="card-box">
                <h3>Sản Phẩm Bán Chạy</h3>
                <div class="table-wrap">
                    <table>
                        <thead>
                        <tr><th>Sản Phẩm</th><th>SL</th><th>Doanh Thu</th></tr>
                        </thead>
                        <tbody>
                        <c:choose>
                            <c:when test="${not empty listSanPhamBanChay}">
                                <c:forEach items="${listSanPhamBanChay}" var="spbc">
                                    <tr>
                                        <td>${spbc.tenSanPham}</td>
                                        <td>${spbc.soLuongBan}</td>
                                        <td><fmt:formatNumber value="${spbc.doanhThu}" pattern="#,##0"/> đ</td>
                                    </tr>
                                </c:forEach>
                            </c:when>
                            <c:otherwise><tr><td colspan="3" class="empty-row">Chưa có dữ liệu sản phẩm.</td></tr></c:otherwise>
                        </c:choose>
                        </tbody>
                    </table>
                </div>
            </div>
        </div>

        <div class="card-box">
            <h3>Doanh Thu Theo Phương Thức Thanh Toán</h3>
            <div class="table-wrap">
                <table>
                    <thead>
                    <tr><th>Phương Thức</th><th>Doanh Thu Thực Thu</th><th>Tỷ Trọng</th></tr>
                    </thead>
                    <tbody>
                    <c:choose>
                        <c:when test="${not empty doanhThuTheoPhuongThuc and tongDoanhThu > 0}">
                            <c:forEach items="${doanhThuTheoPhuongThuc}" var="entry">
                                <c:set var="tyTrong" value="${(entry.value * 100.0) / tongDoanhThu}" />
                                <tr>
                                    <td>${entry.key}</td>
                                    <td><fmt:formatNumber value="${entry.value}" pattern="#,##0"/> đ</td>
                                    <td><fmt:formatNumber value="${tyTrong}" pattern="0.0"/>%</td>
                                </tr>
                            </c:forEach>
                        </c:when>
                        <c:otherwise><tr><td colspan="3" class="empty-row">Chưa có dữ liệu phương thức thanh toán.</td></tr></c:otherwise>
                    </c:choose>
                    </tbody>
                </table>
            </div>
        </div>

        <div class="card-box">
            <h3>Danh Sách Hóa Đơn Tính Doanh Thu</h3>
            <div class="table-wrap">
                <table>
                    <thead>
                    <tr>
                        <th>Mã HĐ</th>
                        <th>Ngày Lập</th>
                        <th>Họ Tên</th>
                        <th>SĐT</th>
                        <th>Tổng Tiền</th>
                        <th>Giảm</th>
                        <th>Thực Thu</th>
                        <th>PTTT</th>
                    </tr>
                    </thead>
                    <tbody>
                    <c:choose>
                        <c:when test="${not empty listHoaDon}">
                            <c:forEach items="${listHoaDon}" var="hd">
                                <c:set var="thucThu" value="${(hd.tongTien != null ? hd.tongTien : 0) - (hd.tienGiam != null ? hd.tienGiam : 0)}" />
                                <tr>
                                    <td>${hd.maHD}</td>
                                    <td>${hd.ngayLap}</td>
                                    <td>${hd.hoTen}</td>
                                    <td>${hd.sdt}</td>
                                    <td><fmt:formatNumber value="${hd.tongTien}" pattern="#,##0"/></td>
                                    <td><fmt:formatNumber value="${hd.tienGiam}" pattern="#,##0"/></td>
                                    <td><fmt:formatNumber value="${thucThu < 0 ? 0 : thucThu}" pattern="#,##0"/></td>
                                    <td>${hd.phuongThucThanhToan}</td>
                                </tr>
                            </c:forEach>
                        </c:when>
                        <c:otherwise>
                            <tr><td colspan="8" class="empty-row">Chưa có hóa đơn nào trong khoảng thời gian này.</td></tr>
                        </c:otherwise>
                    </c:choose>
                    </tbody>
                </table>
            </div>

            <div class="pagination-bar">
                <div>Trang <strong>${page}</strong> / <strong>${totalPages}</strong> (Tổng <strong>${soHoaDon}</strong> hóa đơn)</div>
                <div class="pagination-links">
                    <c:forEach begin="1" end="${totalPages}" var="p">
                        <a class="page-link ${p == page ? 'active' : ''}"
                           href="${pageContext.request.contextPath}/DoanhThu?tuNgay=${tuNgay}&denNgay=${denNgay}&phuongThuc=${phuongThuc}&kyLoai=${kyLoai}&page=${p}&pageSize=${pageSize}">${p}</a>
                    </c:forEach>
                </div>
            </div>
        </div>
    </div>
</div>

<script>
    const BASE_CARDS = {
        doanhThuHomNay: Number("${not empty doanhThuHomNay ? doanhThuHomNay : 0}") || 0,
        soHoaDonHomNay: Number("${not empty soHoaDonHomNay ? soHoaDonHomNay : 0}") || 0,
        tongDoanhThu: Number("${not empty tongDoanhThu ? tongDoanhThu : 0}") || 0,
        tienMat: Number("${not empty tienMat ? tienMat : 0}") || 0,
        tienChuyenKhoan: Number("${not empty tienChuyenKhoan ? tienChuyenKhoan : 0}") || 0,
        soHoaDon: Number("${not empty soHoaDon ? soHoaDon : 0}") || 0,
        tongTienGiam: Number("${not empty tongTienGiam ? tongTienGiam : 0}") || 0,
        giaTriTrungBinh: Number("${not empty giaTriTrungBinh ? giaTriTrungBinh : 0}") || 0
    };

    const PERIOD_ITEMS = {
        TUAN: [
            <c:forEach items="${listTheoTuan}" var="item" varStatus="st">
            { ky: "${fn:escapeXml(item.ky)}", soHoaDon: ${item.soHoaDon}, doanhThu: ${item.doanhThu} }<c:if test="${!st.last}">,</c:if>
            </c:forEach>
        ],
        QUY: [
            <c:forEach items="${listTheoQuy}" var="item" varStatus="st">
            { ky: "${fn:escapeXml(item.ky)}", soHoaDon: ${item.soHoaDon}, doanhThu: ${item.doanhThu} }<c:if test="${!st.last}">,</c:if>
            </c:forEach>
        ],
        THANG: [
            <c:forEach items="${listTheoThang}" var="item" varStatus="st">
            { ky: "${fn:escapeXml(item.ky)}", soHoaDon: ${item.soHoaDon}, doanhThu: ${item.doanhThu} }<c:if test="${!st.last}">,</c:if>
            </c:forEach>
        ],
        NAM: [
            <c:forEach items="${listTheoNam}" var="item" varStatus="st">
            { ky: "${fn:escapeXml(item.ky)}", soHoaDon: ${item.soHoaDon}, doanhThu: ${item.doanhThu} }<c:if test="${!st.last}">,</c:if>
            </c:forEach>
        ]
    };

    const KY_LABELS = {
        TUAN: { title: "Doanh Thu Theo Tuần", unit: "tuần" },
        QUY: { title: "Doanh Thu Theo Quý", unit: "quý" },
        THANG: { title: "Doanh Thu Theo Tháng", unit: "tháng" },
        NAM: { title: "Doanh Thu Theo Năm", unit: "năm" }
    };

    function fmtVnd(n) {
        return Math.round(Number(n || 0)).toLocaleString("vi-VN") + " đ";
    }

    function updateFourStatCards(ky) {
        const items = PERIOD_ITEMS[ky];
        const meta = KY_LABELS[ky];

        const elCard1Val = document.getElementById("rtDoanhThuHomNay");
        const elCard1Sub = document.getElementById("rtSoHoaDonHomNay");
        const elCard2Val = document.getElementById("rtTongDoanhThu");
        const elCard2Sub = document.getElementById("subCard2");
        const elCard3Val = document.getElementById("rtSoHoaDon");
        const elCard3Sub = document.getElementById("rtTongTienGiam");
        const elCard4Val = document.getElementById("rtGiaTriTrungBinh");
        const elCard4Sub = document.getElementById("subCard4");

        if (!items || !items.length || !meta) {
            if (elCard1Val) elCard1Val.textContent = fmtVnd(BASE_CARDS.doanhThuHomNay);
            if (elCard1Sub) elCard1Sub.textContent = BASE_CARDS.soHoaDonHomNay + " hóa đơn hôm nay";
            if (elCard2Val) elCard2Val.textContent = fmtVnd(BASE_CARDS.tongDoanhThu);
            if (elCard2Sub) elCard2Sub.textContent = "Trong khoảng ${tuNgay} → ${denNgay}";
            if (elCard3Val) elCard3Val.textContent = BASE_CARDS.soHoaDon;
            if (elCard3Sub) elCard3Sub.textContent = "Tổng giảm: " + fmtVnd(BASE_CARDS.tongTienGiam);
            if (elCard4Val) elCard4Val.textContent = fmtVnd(BASE_CARDS.giaTriTrungBinh);
            if (elCard4Sub) elCard4Sub.textContent = "Tính trên hóa đơn hợp lệ";
            return;
        }

        const latest = items[0];
        const kyDoanhThu = items.reduce((acc, it) => acc + Number(it.doanhThu || 0), 0);
        const kySoHD = items.reduce((acc, it) => acc + Number(it.soHoaDon || 0), 0);
        const kyAvg = kySoHD > 0 ? (kyDoanhThu / kySoHD) : 0;

        if (elCard1Val) elCard1Val.textContent = fmtVnd(latest.doanhThu);
        if (elCard1Sub) elCard1Sub.textContent = (latest.soHoaDon || 0) + " hóa đơn (" + latest.ky + ")";

        if (elCard2Val) elCard2Val.textContent = fmtVnd(kyDoanhThu);
        if (elCard2Sub) elCard2Sub.textContent = "Tổng theo " + items.length + " " + meta.unit + " (${tuNgay} → ${denNgay})";

        if (elCard3Val) elCard3Val.textContent = kySoHD;
        if (elCard3Sub) elCard3Sub.textContent = "Tổng giảm: " + fmtVnd(BASE_CARDS.tongTienGiam);

        if (elCard4Val) elCard4Val.textContent = fmtVnd(kyAvg);
        if (elCard4Sub) elCard4Sub.textContent = "Trung bình theo " + meta.unit;
    }

    function applyKyUI(ky) {
        const safeKy = KY_LABELS[ky] ? ky : "TUAN";
        const targetId = "panel-" + safeKy.toLowerCase();

        const hiddenInput = document.getElementById("kyLoaiInput");
        if (hiddenInput) hiddenInput.value = safeKy;

        const titleEl = document.getElementById("periodTableTitle");
        if (titleEl && KY_LABELS[safeKy]) titleEl.textContent = KY_LABELS[safeKy].title;

        document.querySelectorAll("#topKySelector .btn-secondary, #bottomKyTabs .btn-secondary").forEach(b => {
            b.classList.toggle("active", b.getAttribute("data-ky") === safeKy);
        });

        document.querySelectorAll(".period-panel").forEach(p => {
            p.classList.toggle("active", p.id === targetId);
        });

        updateFourStatCards(safeKy);
    }

    function selectKyChinh(btn) {
        const ky = btn.getAttribute("data-ky") || "TUAN";
        applyKyUI(ky);
        if (typeof window.ah9ApplyModeExternal === "function") {
            window.ah9ApplyModeExternal(ky);
        }
    }

    window.syncKyFromChart = function (mode) {
        if (KY_LABELS[mode]) {
            applyKyUI(mode);
        }
    };

    window.addEventListener("DOMContentLoaded", function () {
        applyKyUI("${not empty kyLoai ? kyLoai : 'TUAN'}");
    });

    function capNhatDoanhThuRealtime() {
        const params = new URLSearchParams({
            format: 'json',
            tuNgay: '${tuNgay}',
            denNgay: '${denNgay}',
            phuongThuc: '${phuongThuc}'
        });
        fetch('${pageContext.request.contextPath}/DoanhThu?' + params.toString())
            .then(res => res.json())
            .then(data => {
                const fmt = n => Number(n || 0).toLocaleString('vi-VN') + ' đ';
                const elHomNay = document.getElementById('rtDoanhThuHomNay');
                const elSoHDHomNay = document.getElementById('rtSoHoaDonHomNay');
                const elTong = document.getElementById('rtTongDoanhThu');
                const elTienMat = document.getElementById('rtTienMat');
                const elTienCK = document.getElementById('rtTienChuyenKhoan');
                const elSoHD = document.getElementById('rtSoHoaDon');
                const elGiam = document.getElementById('rtTongTienGiam');
                const elTB = document.getElementById('rtGiaTriTrungBinh');

                const mapPT = data.doanhThuTheoPhuongThuc || {};
                const tm = data.doanhThuTienMat ?? mapPT['Tiền mặt'] ?? 0;
                const ck = data.doanhThuChuyenKhoan ?? mapPT['Chuyển khoản'] ?? 0;

                if (elHomNay) elHomNay.textContent = fmt(data.doanhThuHomNay);
                if (elSoHDHomNay) elSoHDHomNay.textContent = (data.soHoaDonHomNay || 0) + ' hóa đơn hôm nay';
                if (elTong) elTong.textContent = fmt(data.tongDoanhThu);
                if (elTienMat) elTienMat.textContent = fmt(tm);
                if (elTienCK) elTienCK.textContent = fmt(ck);
                if (elSoHD) elSoHD.textContent = data.soHoaDon || 0;
                if (elGiam) elGiam.textContent = 'Tổng giảm: ' + fmt(data.tongTienGiam);
                if (elTB) elTB.textContent = fmt(data.giaTriTrungBinh);
            })
            .catch(err => console.error('Lỗi cập nhật JSON doanh thu:', err));
    }
</script>

</body>
</html>