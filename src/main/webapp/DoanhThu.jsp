<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Thống Kê Doanh Thu - AH9 Shoes</title>
    <script src="https://cdn.jsdelivr.net/npm/chart.js"></script>
    <style>
        * { box-sizing: border-box; }
        body {
            font-family: Arial, sans-serif;
            margin: 0;
            background-color: #eef2f6;
            color: #132232;
            display: flex;
            min-height: 100vh;
        }
        .sidebar {
            width: 245px;
            background-color: #132232;
            color: #ffffff;
            display: flex;
            flex-direction: column;
            justify-content: space-between;
            flex-shrink: 0;
        }
        .sidebar-brand {
            padding: 20px;
            border-bottom: 1px solid rgba(255, 255, 255, 0.1);
            text-align: center;
        }
        .logo-box {
            background-color: #ffffff;
            border-radius: 12px;
            padding: 8px 12px;
            display: inline-flex;
            align-items: center;
            justify-content: center;
            margin-bottom: 10px;
            box-shadow: 0 4px 12px rgba(0, 0, 0, 0.2);
        }
        .logo-box img {
            height: 54px;
            width: auto;
            display: block;
            object-fit: contain;
        }
        .sidebar-brand .logo-text {
            font-size: 18px;
            font-weight: 800;
            letter-spacing: 1px;
        }
        .sidebar-brand .sub-text {
            font-size: 12px;
            color: #9fb3c8;
            margin-top: 3px;
        }
        .menu-list {
            list-style: none;
            padding: 12px 0;
            margin: 0;
            flex: 1;
        }
        .menu-list a {
            display: block;
            padding: 12px 22px;
            color: #cbd5e1;
            text-decoration: none;
            font-size: 14px;
            font-weight: 600;
            border-left: 3px solid transparent;
            transition: 0.2s;
        }
        .menu-list a:hover,
        .menu-list a.active {
            background-color: rgba(37, 99, 235, 0.28);
            color: #ffffff;
            border-left-color: #2563eb;
        }
        .sidebar-footer {
            padding: 16px 20px;
            border-top: 1px solid rgba(255, 255, 255, 0.1);
            font-size: 13px;
            line-height: 1.5;
        }
        .sidebar-footer .role-badge {
            color: #9fb3c8;
            font-size: 12px;
        }
        .sidebar-footer .logout-link {
            display: inline-block;
            margin-top: 8px;
            color: #60a5fa;
            text-decoration: none;
            font-weight: bold;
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
            gap: 12px;
            flex-wrap: wrap;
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
        .stats-grid {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(210px, 1fr));
            gap: 16px;
            margin-bottom: 20px;
        }
        .stat-card {
            background: #ffffff;
            border-radius: 12px;
            padding: 18px 20px;
            box-shadow: 0 4px 14px rgba(19, 34, 50, 0.06);
            border-left: 4px solid #2563eb;
        }
        .stat-label {
            font-size: 13px;
            font-weight: 600;
            color: #64748b;
            margin-bottom: 8px;
        }
        .stat-value {
            font-size: 22px;
            font-weight: 800;
            color: #132232;
        }
        .stat-sub {
            font-size: 12px;
            color: #64748b;
            margin-top: 6px;
        }
        .two-col-grid {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(360px, 1fr));
            gap: 20px;
            margin-bottom: 20px;
        }
        .card-box {
            background: #ffffff;
            border-radius: 12px;
            padding: 20px;
            box-shadow: 0 4px 14px rgba(19, 34, 50, 0.06);
            margin-bottom: 20px;
        }
        .two-col-grid .card-box {
            margin-bottom: 0;
        }
        .card-box h3 {
            margin: 0 0 14px;
            font-size: 16px;
            color: #132232;
        }
        .filter-form {
            display: flex;
            gap: 12px;
            flex-wrap: wrap;
            align-items: flex-end;
        }
        .filter-group label {
            display: block;
            font-size: 13px;
            font-weight: 600;
            margin-bottom: 6px;
            color: #334155;
        }
        .filter-group input,
        .filter-group select {
            padding: 9px 12px;
            border: 1px solid #cbd5e1;
            border-radius: 8px;
            font-size: 14px;
            color: #132232;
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
        .btn-success {
            padding: 9px 14px;
            background-color: #15803d;
            color: #ffffff;
            border: none;
            border-radius: 8px;
            cursor: pointer;
            font-weight: bold;
            font-size: 14px;
            text-decoration: none;
            display: inline-block;
        }
        .btn-secondary {
            padding: 9px 14px;
            background-color: #e2e8f0;
            color: #132232;
            border: none;
            border-radius: 8px;
            cursor: pointer;
            font-weight: bold;
            font-size: 14px;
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
            padding: 11px 12px;
            text-align: left;
            border-bottom: 1px solid #e2e8f0;
            white-space: nowrap;
        }
        thead th {
            background-color: #132232;
            color: #ffffff;
            font-weight: 600;
        }
        tbody tr:hover {
            background-color: #f8fafc;
        }
        .empty-row {
            text-align: center;
            color: #64748b;
            padding: 28px !important;
        }
        .chart-wrap {
            position: relative;
            height: 290px;
        }
    </style>
</head>
<body>

<c:set var="chucVu" value="${fn:toLowerCase(sessionScope.userLogin.tenChucVu)}" />
<c:set var="isQuanLy" value="${fn:contains(chucVu, 'quản lý') or fn:contains(chucVu, 'quan ly') or fn:contains(chucVu, 'admin')}" />

<aside class="sidebar">
    <div>
        <div class="sidebar-brand">
            <div class="logo-box">
                <img src="${pageContext.request.contextPath}/img/AH9.png" alt="Logo AH9 Shoes">
            </div>
            <div class="logo-text">AH9 SHOES</div>
            <div class="sub-text">QUẢN LÝ BÁN GIÀY</div>
        </div>
        <ul class="menu-list">
            <c:choose>
                <c:when test="${isQuanLy}">
                    <li><a href="${pageContext.request.contextPath}/DoanhThu" class="active">Thống kê doanh thu</a></li>
                    <li><a href="${pageContext.request.contextPath}/BanHang">Trang bán hàng</a></li>
                    <li><a href="${pageContext.request.contextPath}/HoaDon">Bán hàng / Hóa đơn</a></li>
                    <li><a href="${pageContext.request.contextPath}/KhachHang">Khách hàng</a></li>
                    <li><a href="${pageContext.request.contextPath}/SanPham">Sản phẩm</a></li>
                    <li><a href="${pageContext.request.contextPath}/NhanVien">Nhân viên</a></li>
                    <li><a href="${pageContext.request.contextPath}/MaGiamGia">Mã giảm giá</a></li>
                    <li><a href="${pageContext.request.contextPath}/DanhMuc">Danh mục</a></li>
                    <li><a href="${pageContext.request.contextPath}/NhaCungCap">Nhà cung cấp</a></li>
                    <li><a href="${pageContext.request.contextPath}/ChatLieu">Chất liệu</a></li>
                </c:when>
                <c:otherwise>
                    <li><a href="${pageContext.request.contextPath}/DoanhThu" class="active">Thống kê doanh thu</a></li>
                    <li><a href="${pageContext.request.contextPath}/BanHang">Bán hàng</a></li>
                    <li><a href="${pageContext.request.contextPath}/KhachHang">Khách hàng</a></li>
                    <li><a href="${pageContext.request.contextPath}/HoaDon">Hóa đơn</a></li>
                    <li><a href="${pageContext.request.contextPath}/SanPham">Sản phẩm</a></li>
                    <li><a href="${pageContext.request.contextPath}/MaGiamGia">Mã giảm giá</a></li>
                    <li><a href="${pageContext.request.contextPath}/DanhMuc">Danh mục</a></li>
                    <li><a href="${pageContext.request.contextPath}/NhaCungCap">Nhà cung cấp</a></li>
                    <li><a href="${pageContext.request.contextPath}/ChatLieu">Chất liệu</a></li>
                </c:otherwise>
            </c:choose>
        </ul>
    </div>
    <div class="sidebar-footer">
        <c:choose>
            <c:when test="${not empty sessionScope.userLogin}">
                <div>Nhân viên: <strong>${sessionScope.userLogin.hoTen}</strong></div>
                <div class="role-badge">Chức vụ: ${sessionScope.userLogin.tenChucVu}</div>
                <a class="logout-link" href="${pageContext.request.contextPath}/logout">Đăng xuất →</a>
            </c:when>
            <c:otherwise>
                <div>Chưa đăng nhập</div>
                <a class="logout-link" href="${pageContext.request.contextPath}/login">Đăng nhập →</a>
            </c:otherwise>
        </c:choose>
    </div>
</aside>

<div class="main-wrapper">
    <div class="topbar">
        <h2>Thống Kê Doanh Thu</h2>
        <div><strong>Khoảng thời gian:</strong> ${tuNgay} → ${denNgay}</div>
    </div>

    <div class="container">
        <div class="card-box">
            <h3>Bộ Lọc & Xuất Báo Cáo</h3>
            <form action="${pageContext.request.contextPath}/DoanhThu" method="GET" class="filter-form">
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
                <a href="${pageContext.request.contextPath}/DoanhThu?tuNgay=${tuNgay}&denNgay=${denNgay}&phuongThuc=${phuongThuc}&export=csv" class="btn-success">Xuất CSV</a>
                <a href="${pageContext.request.contextPath}/DoanhThu" class="btn-secondary">30 ngày gần nhất</a>
            </form>
        </div>

        <div class="stats-grid">
            <div class="stat-card">
                <div class="stat-label">Doanh Thu Hôm Nay</div>
                <div class="stat-value" id="rtDoanhThuHomNay"><fmt:formatNumber value="${doanhThuHomNay}" pattern="#,##0"/> đ</div>
                <div class="stat-sub" id="rtSoHoaDonHomNay">${soHoaDonHomNay} hóa đơn hôm nay</div>
            </div>
            <div class="stat-card">
                <div class="stat-label">Tổng Doanh Thu Thực Thu</div>
                <div class="stat-value" id="rtTongDoanhThu"><fmt:formatNumber value="${tongDoanhThu}" pattern="#,##0"/> đ</div>
                <div class="stat-sub">Trong khoảng ${tuNgay} → ${denNgay}</div>
            </div>
            <div class="stat-card">
                <div class="stat-label">Số Hóa Đơn</div>
                <div class="stat-value" id="rtSoHoaDon">${soHoaDon}</div>
                <div class="stat-sub" id="rtTongTienGiam">Tổng giảm: <fmt:formatNumber value="${tongTienGiam}" pattern="#,##0"/> đ</div>
            </div>
            <div class="stat-card">
                <div class="stat-label">Doanh Thu Trung Bình / HĐ</div>
                <div class="stat-value" id="rtGiaTriTrungBinh"><fmt:formatNumber value="${giaTriTrungBinh}" pattern="#,##0"/> đ</div>
                <div class="stat-sub">Tính trên hóa đơn hợp lệ</div>
            </div>
        </div>

        <jsp:include page="/Chart.jsp" />

        <div class="two-col-grid">
            <div class="card-box">
                <h3>Doanh Thu Theo Nhân Viên</h3>
                <div class="table-wrap">
                    <table>
                        <thead>
                        <tr>
                            <th>Nhân Viên</th>
                            <th>Số Hóa Đơn</th>
                            <th>Doanh Thu</th>
                        </tr>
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
                            <c:otherwise>
                                <tr>
                                    <td colspan="3" class="empty-row">Chưa có dữ liệu doanh thu theo nhân viên.</td>
                                </tr>
                            </c:otherwise>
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
                        <tr>
                            <th>Sản Phẩm</th>
                            <th>Số Lượng</th>
                            <th>Doanh Thu</th>
                        </tr>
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
                            <c:otherwise>
                                <tr>
                                    <td colspan="3" class="empty-row">Chưa có dữ liệu sản phẩm bán chạy.</td>
                                </tr>
                            </c:otherwise>
                        </c:choose>
                        </tbody>
                    </table>
                </div>
            </div>
        </div>

        <div class="two-col-grid">
            <div class="card-box">
                <h3>Doanh Thu Theo Ngày</h3>
                <div class="table-wrap">
                    <table>
                        <thead>
                        <tr>
                            <th>Ngày</th>
                            <th>Doanh Thu Thực Thu</th>
                        </tr>
                        </thead>
                        <tbody>
                        <c:choose>
                            <c:when test="${not empty doanhThuTheoNgay}">
                                <c:forEach items="${doanhThuTheoNgay}" var="entry">
                                    <tr>
                                        <td>${entry.key}</td>
                                        <td><fmt:formatNumber value="${entry.value}" pattern="#,##0"/> đ</td>
                                    </tr>
                                </c:forEach>
                            </c:when>
                            <c:otherwise>
                                <tr>
                                    <td colspan="2" class="empty-row">Không có dữ liệu doanh thu theo ngày.</td>
                                </tr>
                            </c:otherwise>
                        </c:choose>
                        </tbody>
                    </table>
                </div>
            </div>

            <div class="card-box">
                <h3>Doanh Thu Theo Phương Thức Thanh Toán</h3>
                <div class="table-wrap">
                    <table>
                        <thead>
                        <tr>
                            <th>Phương Thức</th>
                            <th>Doanh Thu Thực Thu</th>
                            <th>Tỷ Trọng</th>
                        </tr>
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
                            <c:otherwise>
                                <tr>
                                    <td colspan="3" class="empty-row">Chưa có dữ liệu phương thức thanh toán.</td>
                                </tr>
                            </c:otherwise>
                        </c:choose>
                        </tbody>
                    </table>
                </div>
            </div>
        </div>

        <div class="card-box">
            <h3>Danh Sách Hóa Đơn Tính Doanh Thu</h3>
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
                        <th>Thực Thu</th>
                        <th>Phương Thức Thanh Toán</th>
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
                            <tr>
                                <td colspan="8" class="empty-row">Chưa có hóa đơn nào trong khoảng thời gian này.</td>
                            </tr>
                        </c:otherwise>
                    </c:choose>
                    </tbody>
                </table>
            </div>
        </div>
    </div>
</div>

<script>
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
                const elSoHD = document.getElementById('rtSoHoaDon');
                const elGiam = document.getElementById('rtTongTienGiam');
                const elTB = document.getElementById('rtGiaTriTrungBinh');

                if (elHomNay) elHomNay.textContent = fmt(data.doanhThuHomNay);
                if (elSoHDHomNay) elSoHDHomNay.textContent = (data.soHoaDonHomNay || 0) + ' hóa đơn hôm nay';
                if (elTong) elTong.textContent = fmt(data.tongDoanhThu);
                if (elSoHD) elSoHD.textContent = data.soHoaDon || 0;
                if (elGiam) elGiam.textContent = 'Tổng giảm: ' + fmt(data.tongTienGiam);
                if (elTB) elTB.textContent = fmt(data.giaTriTrungBinh);
            })
            .catch(err => console.error('Lỗi cập nhật JSON doanh thu:', err));
    }
</script>

</body>
</html>