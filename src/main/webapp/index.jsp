<%@ page contentType="text/html;charset=UTF-8" language="java" %> <%-- Khai báo UTF-8 để gõ tiếng Việt không lỗi font --%>
<%@ taglib prefix="c" uri="jakarta.tags.core" %> <%-- Thư viện JSTL cơ bản --%>
<%@ taglib prefix="fmt" uri="jakarta.tags.fmt" %> <%-- Thư viện định dạng tiền tệ --%>
<%@ taglib prefix="fn" uri="jakarta.tags.functions" %> <%-- Thư viện xử lý chuỗi --%>
<%
    // Kiểm tra đăng nhập, nếu chưa đăng nhập thì chuyển về /login
    if (session.getAttribute("userLogin") == null) {
        response.sendRedirect(request.getContextPath() + "/login");
        return;
    }
%>
<c:if test="${empty param.view}">
    <c:choose>
        <c:when test="${isQuanLy}">
            <c:redirect url="/DoanhThu" />
        </c:when>
        <c:otherwise>
            <c:redirect url="/BanHang" />
        </c:otherwise>
    </c:choose>
</c:if>

<c:if test="${param.view == 'thongke'}">
    <c:redirect url="/DoanhThu" />
</c:if>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Trang Chủ - Quản Lý Bán Giày</title>
    <style>
        *, *::before, *::after { box-sizing: border-box; } /* Tính cả viền và padding cho khung không bị lệch */
        body {
            font-family: Arial, sans-serif;
            margin: 0;
            background-color: #f4f8f7;
            color: #102a27;
            display: flex;
            min-height: 100vh;
        }
        /* Phần nội dung chính bên phải */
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
            max-width: 1200px;
            width: 100%;
            margin: 24px auto;
            padding: 0 24px;
        }

        /* Các thẻ thống kê doanh thu */
        .stats-grid {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(220px, 1fr));
            gap: 18px;
            margin-bottom: 22px;
        }
        .stat-card {
            background: #ffffff;
            border-radius: 12px;
            padding: 18px 20px;
            box-shadow: 0 4px 14px rgba(17, 94, 89, 0.06);
            border: 1px solid #dcebe8;
            border-top: 4px solid #0F766E;
        }
        .stat-label {
            font-size: 13px;
            color: #52736f;
            margin-bottom: 8px;
        }
        .stat-value {
            font-size: 22px;
            font-weight: 800;
            color: #115E59;
        }
        .stat-sub {
            font-size: 12px;
            color: #0F766E;
            margin-top: 6px;
        }
        .panel-box {
            background: #ffffff;
            border-radius: 12px;
            padding: 20px;
            box-shadow: 0 4px 14px rgba(17, 94, 89, 0.06);
            border: 1px solid #dcebe8;
            margin-bottom: 20px;
        }
        .panel-box h3 {
            margin: 0 0 12px;
            font-size: 16px;
            color: #115E59;
        }
        .alert-deny {
            background: #ffffff;
            border-left: 4px solid #dc2626;
            padding: 20px;
            border-radius: 12px;
            box-shadow: 0 4px 14px rgba(17, 94, 89, 0.06);
            color: #991b1b;
            font-weight: 600;
        }

        /* Thanh tìm kiếm & danh sách giày */
        .toolbar {
            background: #ffffff;
            padding: 16px;
            border-radius: 12px;
            box-shadow: 0 4px 14px rgba(17, 94, 89, 0.06);
            border: 1px solid #dcebe8;
            display: flex;
            justify-content: space-between;
            align-items: center;
            margin-bottom: 20px;
            gap: 12px;
            flex-wrap: wrap;
        }
        .toolbar input, .toolbar select {
            padding: 9px 12px;
            border: 1px solid #b8d4cf;
            border-radius: 8px;
            font-size: 14px;
            color: #102a27;
            background-color: #ffffff;
        }
        .toolbar input:focus, .toolbar select:focus {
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
        }
        .btn-primary:hover {
            background-color: #115E59;
        }
        .grid {
            display: grid;
            grid-template-columns: repeat(auto-fill, minmax(240px, 1fr));
            gap: 18px;
        }
        .product-card {
            background: #ffffff;
            border-radius: 12px;
            padding: 18px;
            box-shadow: 0 4px 14px rgba(17, 94, 89, 0.06);
            border: 1px solid #dcebe8;
            display: flex;
            flex-direction: column;
            justify-content: space-between;
        }
        .product-title {
            font-size: 16px;
            font-weight: bold;
            margin: 0 0 8px;
            color: #102a27;
        }
        .product-meta {
            font-size: 13px;
            color: #52736f;
            margin-bottom: 12px;
            line-height: 1.5;
        }
        .price {
            font-size: 17px;
            font-weight: bold;
            color: #0F766E;
            margin-bottom: 12px;
        }
        .btn-buy {
            display: block;
            text-align: center;
            background-color: #0F766E;
            color: #ffffff;
            text-decoration: none;
            padding: 10px;
            border-radius: 8px;
            font-weight: bold;
            font-size: 14px;
        }
        .btn-buy:hover {
            background-color: #115E59;
        }
        .empty-box {
            background: #ffffff;
            padding: 36px;
            border-radius: 12px;
            border: 1px solid #dcebe8;
            text-align: center;
            color: #52736f;
            box-shadow: 0 4px 14px rgba(17, 94, 89, 0.06);
        }
    </style>
</head>
<body>

<c:set var="chucVu" value="${fn:toLowerCase(sessionScope.userLogin.tenChucVu)}" /> <%-- Lấy chức vụ từ session và đưa về chữ thường --%>
<c:set var="isQuanLy" value="${fn:contains(chucVu, 'quản lý') or fn:contains(chucVu, 'quan ly') or fn:contains(chucVu, 'admin')}" /> <%-- Kiểm tra có phải Quản lý không --%>
<c:set var="activeView" value="${empty param.view ? (isQuanLy ? 'thongke' : 'banhang') : param.view}" /> <%-- Màn hình đang mở trên index.jsp --%>
<div class="main-wrapper"> <%-- Phần nội dung bên phải --%>
    <div class="topbar">
        <h2>
            <c:choose>
                <c:when test="${activeView == 'thongke' and isQuanLy}">Thống Kê Doanh Thu</c:when>
                <c:otherwise>Trang Chủ Bán Hàng</c:otherwise>
            </c:choose>
        </h2>
        <div>
            <c:choose>
                <c:when test="${activeView == 'thongke' and isQuanLy}">
                    <span>Quyền xem: <strong>Quản lý</strong></span>
                </c:when>
                <c:otherwise>
                    <strong>Số mẫu hiển thị:</strong> ${not empty sanPhams ? sanPhams.size() : 0}
                </c:otherwise>
            </c:choose>
        </div>
    </div>
    <div class="container">
        <c:choose>
            <c:when test="${param.view == 'thongke' and not isQuanLy}">
                <div class="alert-deny">
                    Chỉ tài khoản chức vụ Quản lý mới được phép xem Thống kê doanh thu.
                </div>
            </c:when>
            <c:when test="${activeView == 'thongke' and isQuanLy}">
                <div class="stats-grid">
                    <div class="stat-card">
                        <div class="stat-label">Doanh thu hôm nay</div>
                        <div class="stat-value">
                            <fmt:formatNumber value="${not empty doanhThuHomNay ? doanhThuHomNay : 0}" type="number" groupingUsed="true"/> đ
                        </div>
                        <div class="stat-sub">Cập nhật theo hóa đơn đã thanh toán</div>
                    </div>
                    <div class="stat-card">
                        <div class="stat-label">Doanh thu tháng này</div>
                        <div class="stat-value">
                            <fmt:formatNumber value="${not empty doanhThuThang ? doanhThuThang : 0}" type="number" groupingUsed="true"/> đ
                        </div>
                        <div class="stat-sub">Tổng doanh thu trong tháng</div>
                    </div>
                    <div class="stat-card">
                        <div class="stat-label">Tổng hóa đơn</div>
                        <div class="stat-value">
                                ${not empty tongHoaDon ? tongHoaDon : 0}
                        </div>
                        <div class="stat-sub">Đơn hàng đã ghi nhận</div>
                    </div>
                    <div class="stat-card">
                        <div class="stat-label">Tổng sản phẩm</div>
                        <div class="stat-value">
                                ${not empty sanPhams ? sanPhams.size() : 0}
                        </div>
                        <div class="stat-sub">Mẫu giày trong hệ thống</div>
                    </div>
                </div>

                <div class="panel-box">
                    <h3>Báo cáo doanh thu hệ thống</h3>
                </div>
            </c:when>

            <c:otherwise>
                <div class="toolbar">
                    <form action="${pageContext.request.contextPath}/index.jsp" method="GET" style="display:flex; gap:8px; flex-wrap:wrap;">
                        <input type="hidden" name="view" value="banhang">
                        <input type="text" name="keyword" value="${param.keyword}" placeholder="Tìm tên giày...">
                        <select name="maDanhMuc">
                            <option value="">-- Tất cả danh mục --</option>
                            <c:forEach items="${danhMucs}" var="dm">
                                <option value="${dm.maDanhMuc}" ${param.maDanhMuc == dm.maDanhMuc ? 'selected' : ''}>
                                        ${dm.tenDanhMuc}
                                </option>
                            </c:forEach>
                        </select>
                        <button type="submit" class="btn-primary">Tìm kiếm</button>
                    </form>
                </div>
                <c:choose>
                    <c:when test="${not empty sanPhams}">
                        <div class="grid">
                            <c:forEach items="${sanPhams}" var="sp">
                                <div class="product-card">
                                    <div>
                                        <div class="product-title">${sp.tenSanPham}</div>
                                        <div class="product-meta">
                                            Danh mục: ${sp.danhMuc.tenDanhMuc}<br>
                                            Trạng thái: ${sp.trangThai}
                                        </div>
                                    </div>
                                    <div>
                                        <div class="price">
                                            <fmt:formatNumber value="${sp.giaBan}" type="number" groupingUsed="true"/> đ
                                        </div>
                                        <a class="btn-buy" href="${pageContext.request.contextPath}/HoaDon?action=chonSanPham&maSP=${sp.maSanPham}">
                                            Thêm vào đơn hàng
                                        </a>
                                    </div>
                                </div>
                            </c:forEach>
                        </div>
                    </c:when>
                    <c:otherwise>
                        <div class="empty-box">
                            Chưa có dữ liệu sản phẩm để hiển thị trên trang chủ. Bạn có thể chọn các mục ở menu bên trái để thao tác.
                        </div>
                    </c:otherwise>
                </c:choose>
            </c:otherwise>
        </c:choose>
    </div>
</div>
<script>
    // Bấm vào "Thuộc tính sản phẩm" để trượt mở/đóng danh sách con (vuốt lên/xuống được bên trong)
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