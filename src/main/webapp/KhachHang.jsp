<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="fn" uri="jakarta.tags.functions" %>
<%@ include file="slidebar.jspf" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Quản Lý Khách Hàng - AH9 Shoes</title>
    <style>
        * { box-sizing: border-box; }
        body {
            font-family: Arial, sans-serif;
            margin: 0;
            background-color: #eef2f6;
            color: #132232;
            display: flex; /* Chia trang làm 2 cột: thanh menu trái và nội dung phải */
            min-height: 100vh; /* Cao hết màn hình */
        }
        /* Phần nội dung bên phải */
        .main-wrapper {
            flex: 1; /* Chiếm phần diện tích còn lại bên phải */
            display: flex;
            flex-direction: column;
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
            max-width: 1200px;
            width: 100%;
            margin: 24px auto; /* Căn giữa khung nội dung */
            padding: 0 24px;
        }

        /* Khung form và bảng */
        .card-box {
            background: #ffffff;
            border-radius: 12px;
            padding: 20px;
            box-shadow: 0 4px 14px rgba(19, 34, 50, 0.06); /* Đổ bóng nhẹ cho đẹp */
            margin-bottom: 20px;
        }
        .card-box h3 {
            margin: 0 0 14px;
            font-size: 16px;
            color: #132232;
        }
        .form-grid {
            display: grid; /* Chia lưới các ô nhập thông tin khách hàng */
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
        .form-group input {
            width: 100%;
            padding: 9px 12px;
            border: 1px solid #cbd5e1;
            border-radius: 8px;
            font-size: 14px;
            color: #132232;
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
            border: 1px solid #cbd5e1;
            border-radius: 8px;
            font-size: 14px;
            min-width: 240px;
        }
        .btn-primary {
            padding: 9px 16px;
            background-color: #2563eb; /* Nút màu xanh dương */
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
            background-color: #1d4ed8; /* Đậm màu hơn khi rê chuột */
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
        .btn-action {
            padding: 6px 10px;
            border-radius: 6px;
            font-size: 12px;
            font-weight: bold;
            text-decoration: none;
            margin-right: 4px;
            display: inline-block;
        }
        .btn-edit {
            background-color: #dbeafe;
            color: #1d4ed8;
        }

        /* Bảng danh sách khách hàng */
        .table-wrap {
            overflow-x: auto; /* Cho cuộn ngang nếu màn hình hẹp */
        }
        table {
            width: 100%;
            border-collapse: collapse; /* Gộp viền bảng cho gọn */
            font-size: 14px;
        }
        th, td {
            padding: 12px 14px;
            text-align: left;
            border-bottom: 1px solid #e2e8f0;
        }
        thead th {
            background-color: #132232; /* Phần đầu bảng màu xanh đen giống menu */
            color: #ffffff;
            font-weight: 600;
        }
        tbody tr:hover {
            background-color: #f8fafc; /* Đổi màu nhẹ khi di chuột qua từng dòng */
        }
        .empty-row {
            text-align: center;
            color: #64748b;
            padding: 28px !important;
        }
    </style>
</head>
<body>

<c:set var="chucVu" value="${fn:toLowerCase(sessionScope.userLogin.tenChucVu)}" /> <%-- Lấy chức vụ từ session đổi sang chữ thường để kiểm tra --%>
<c:set var="isQuanLy" value="${fn:contains(chucVu, 'quản lý') or fn:contains(chucVu, 'quan ly') or fn:contains(chucVu, 'admin')}" /> <%-- Nếu là quản lý thì isQuanLy = true --%>
<div class="main-wrapper">
    <div class="topbar">
        <h2>Quản Lý Khách Hàng</h2>
        <div><strong>Tổng khách hàng:</strong> ${not empty ListKhachHang ? ListKhachHang.size() : 0}</div> <%-- Đếm tổng số khách hàng --%>
    </div>

    <div class="container">
        <%-- Form thêm mới hoặc sửa khách hàng --%>
        <div class="card-box">
            <h3>${not empty khachHangEdit ? 'Cập Nhật Khách Hàng' : 'Thêm Khách Hàng Mới'}</h3> <%-- Có khách hàng cần sửa thì hiện "Cập Nhật", không thì hiện "Thêm" --%>
            <form action="${pageContext.request.contextPath}/KhachHang" method="POST"> <%-- Gửi dữ liệu dạng POST về KhachHangServlet --%>
                <input type="hidden" name="action" value="${not empty khachHangEdit ? 'update' : 'add'}"> <%-- Báo cho Servlet biết đang thêm hay sửa --%>
                <c:if test="${not empty khachHangEdit}">
                    <input type="hidden" name="maKH" value="${khachHangEdit.maKH}"> <%-- Giữ mã khách hàng khi bấm lưu sửa --%>
                </c:if>

                <div class="form-grid">
                    <div class="form-group">
                        <label>Họ tên</label>
                        <input type="text" name="hoTen" value="${khachHangEdit.hoTen}" placeholder="Nhập họ tên khách hàng..." required> <%-- Ô nhập họ tên --%>
                    </div>
                    <div class="form-group">
                        <label>Số điện thoại</label>
                        <input type="text" name="sdt" value="${khachHangEdit.sdt}" placeholder="Nhập số điện thoại..." required> <%-- Ô nhập số điện thoại --%>
                    </div>
                    <div class="form-group">
                        <label>Địa chỉ</label>
                        <input type="text" name="diaChi" value="${khachHangEdit.diaChi}" placeholder="Nhập địa chỉ..."> <%-- Ô nhập địa chỉ --%>
                    </div>
                </div>

                <button type="submit" class="btn-primary">
                    ${not empty khachHangEdit ? 'Lưu cập nhật' : 'Thêm khách hàng'}
                </button>
                <c:if test="${not empty khachHangEdit}">
                    <a href="${pageContext.request.contextPath}/KhachHang" class="btn-secondary">Hủy</a> <%-- Bấm hủy để quay lại chế độ thêm mới --%>
                </c:if>
            </form>
        </div>

        <%-- Ô tìm kiếm và bảng khách hàng --%>
        <div class="card-box">
            <div class="toolbar" style="margin-bottom: 14px;">
                <h3 style="margin: 0;">Danh Sách Khách Hàng</h3>
                <form action="${pageContext.request.contextPath}/KhachHang" method="GET" style="display:flex; gap:8px; flex-wrap:wrap;"> <%-- Gửi từ khóa tìm kiếm bằng GET --%>
                    <input type="text" name="keyword" value="${param.keyword}" placeholder="Tìm tên hoặc SĐT..."> <%-- Giữ lại từ khóa sau khi bấm tìm --%>
                    <button type="submit" class="btn-primary">Tìm kiếm</button>
                </form>
            </div>

            <div class="table-wrap">
                <table>
                    <thead>
                    <tr>
                        <th>Mã khách hàng</th>
                        <th>Họ tên</th>
                        <th>Số điện thoại</th>
                        <th>Địa chỉ</th>
                        <th>Thao tác</th>
                    </tr>
                    </thead>
                    <tbody>
                    <c:choose>
                        <c:when test="${not empty ListKhachHang}"> <%-- Nếu có danh sách khách hàng thì lặp từng người ra bảng --%>
                            <c:forEach items="${ListKhachHang}" var="khachHang">
                                <tr>
                                    <td>${khachHang.maKH}</td> <%-- In mã khách hàng --%>
                                    <td>${khachHang.hoTen}</td> <%-- In họ tên --%>
                                    <td>${khachHang.sdt}</td> <%-- In số điện thoại --%>
                                    <td>${khachHang.diaChi}</td> <%-- In địa chỉ --%>
                                    <td>
                                        <a class="btn-action btn-edit" href="${pageContext.request.contextPath}/KhachHang?action=edit&id=${khachHang.maKH}">Sửa</a> <%-- Gửi id sang Servlet để đổ dữ liệu lên form sửa --%>
                                    </td>
                                </tr>
                            </c:forEach>
                        </c:when>
                        <c:otherwise> <%-- Nếu chưa có khách hàng nào thì hiện dòng thông báo --%>
                            <tr>
                                <td colspan="5" class="empty-row">Chưa có dữ liệu khách hàng.</td>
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