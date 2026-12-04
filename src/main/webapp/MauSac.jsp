<%@ page contentType="text/html;charset=UTF-8" language="java" %> <%-- Dùng UTF-8 để gõ tiếng Việt không bị lỗi dấu --%>
<%@ taglib prefix="c" uri="jakarta.tags.core" %> <%-- Gọi thư viện JSTL chuẩn Jakarta EE --%>
<%@ taglib prefix="fn" uri="jakarta.tags.functions" %> <%-- Gọi thư viện xử lý chuỗi để kiểm tra chức vụ --%>
<%@ include file="slidebar.jspf" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Quản Lý Màu Sắc - AH9 Shoes</title>
    <style>
        *, *::before, *::after { box-sizing: border-box; } /* Tính cả viền và padding cho khung đỡ bị lệch */
        body {
            font-family: Arial, sans-serif;
            margin: 0;
            background-color: #f4f8f7; /* Màu nền xanh ngọc nhạt cho phần nội dung bên phải */
            color: #102a27;
            display: flex; /* Chia trang làm 2 cột: menu trái và nội dung phải */
            min-height: 100vh; /* Cao hết màn hình */
        }
        /* Phần nội dung bên phải */
        .main-wrapper {
            flex: 1; /* Chiếm phần diện tích còn lại bên phải */
            display: flex;
            flex-direction: column;
            min-width: 0;
        }
        .topbar {
            background-color: #ffffff;
            padding: 14px 28px;
            border-bottom: 1px solid #d5e5e2;
            display: flex;
            justify-content: space-between; /* Tiêu đề bên trái, tổng số màu bên phải */
            align-items: center;
        }
        .topbar h2 {
            margin: 0;
            font-size: 18px;
            color: #115E59;
        }
        .container {
            max-width: 1100px;
            width: 100%;
            margin: 24px auto; /* Căn giữa khung nội dung */
            padding: 0 24px;
        }

        /* Khung form và bảng */
        .card-box {
            background: #ffffff;
            border-radius: 12px;
            padding: 20px;
            box-shadow: 0 4px 14px rgba(17, 94, 89, 0.06); /* Đổ bóng nhẹ cho nổi khối */
            border: 1px solid #dcebe8;
            margin-bottom: 20px;
        }
        .card-box h3 {
            margin: 0 0 14px;
            font-size: 16px;
            color: #115E59;
        }
        .form-row {
            display: flex; /* Xếp ô nhập tên màu và nút bấm nằm ngang */
            gap: 12px;
            align-items: flex-end;
            flex-wrap: wrap;
        }
        .form-group {
            flex: 1;
            min-width: 220px;
        }
        .form-group label {
            display: block;
            font-size: 13px;
            font-weight: 600;
            margin-bottom: 6px;
            color: #264642;
        }
        .form-group input {
            width: 100%;
            padding: 9px 12px;
            border: 1px solid #b8d4cf;
            border-radius: 8px;
            font-size: 14px;
            color: #102a27;
            background-color: #ffffff;
        }
        .form-group input:focus {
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
            background-color: #ffffff;
        }
        .toolbar input:focus {
            outline: none;
            border-color: #0F766E;
        }
        .btn-primary {
            padding: 9px 16px;
            background-color: #0F766E; /* Nút màu xanh ngọc chủ đạo */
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
            background-color: #115E59; /* Đậm màu hơn khi rê chuột */
        }

        /* Bảng danh sách màu sắc */
        .table-wrap {
            overflow-x: auto; /* Cho cuộn ngang nếu màn hình nhỏ */
        }
        table {
            width: 100%;
            border-collapse: collapse; /* Gộp viền bảng cho gọn */
            font-size: 14px;
        }
        th, td {
            padding: 12px 14px;
            text-align: left;
            border-bottom: 1px solid #dcebe8;
        }
        thead th {
            background-color: #115E59; /* Đầu bảng màu xanh ngọc giống menu */
            color: #ffffff;
            font-weight: 600;
        }
        tbody tr:hover {
            background-color: #f4faf8; /* Đổi màu nhẹ khi rê chuột qua từng dòng */
        }
        .empty-row {
            text-align: center;
            color: #52736f;
            padding: 28px !important;
        }
    </style>
</head>
<body>

<c:set var="chucVu" value="${fn:toLowerCase(sessionScope.userLogin.tenChucVu)}" /> <%-- Lấy chức vụ từ session đổi sang chữ thường để kiểm tra --%>
<c:set var="isQuanLy" value="${fn:contains(chucVu, 'quản lý') or fn:contains(chucVu, 'quan ly') or fn:contains(chucVu, 'admin')}" /> <%-- Nếu là quản lý thì isQuanLy = true --%>
<div class="main-wrapper"> <%-- Nội dung bên phải --%>
    <div class="topbar">
        <h2>Quản Lý Màu Sắc</h2>
        <div><strong>Tổng màu sắc:</strong> ${not empty listMauSac ? listMauSac.size() : 0}</div> <%-- Đếm tổng số màu đang có --%>
    </div>

    <div class="container">
        <%-- Form chỉ dùng để thêm màu sắc mới --%>
        <div class="card-box">
            <h3>Thêm Màu Sắc Mới</h3>
            <form action="${pageContext.request.contextPath}/MauSac" method="POST"> <%-- Gửi dữ liệu thêm màu mới về MauSacServlet bằng POST --%>
                <input type="hidden" name="action" value="add"> <%-- Báo cho Servlet biết đây là thao tác thêm mới --%>
                <div class="form-row">
                    <div class="form-group">
                        <label>Tên màu</label>
                        <input type="text" name="tenMau" placeholder="VD: Đen, Trắng, Xanh navy..." required> <%-- Ô nhập tên màu mới, bắt buộc nhập --%>
                    </div>
                    <button type="submit" class="btn-primary">Thêm màu sắc</button> <%-- Nút bấm gửi form lưu màu mới --%>
                </div>
            </form>
        </div>

        <%-- Ô tìm kiếm và bảng màu sắc --%>
        <div class="card-box">
            <div class="toolbar" style="margin-bottom: 14px;">
                <h3 style="margin: 0;">Danh Sách Màu Sắc</h3>
                <form action="${pageContext.request.contextPath}/MauSac" method="GET" style="display:flex; gap:8px; flex-wrap:wrap;"> <%-- Gửi từ khóa tìm kiếm bằng GET --%>
                    <input type="text" name="keyword" value="${param.keyword}" placeholder="Tìm tên màu..."> <%-- Giữ lại từ khóa người dùng vừa gõ --%>
                    <button type="submit" class="btn-primary">Tìm kiếm</button>
                </form>
            </div>

            <div class="table-wrap">
                <table>
                    <thead>
                    <tr>
                        <th>Mã Màu</th>
                        <th>Tên Màu</th>
                    </tr>
                    </thead>
                    <tbody>
                    <c:choose>
                        <c:when test="${not empty listMauSac}"> <%-- Nếu danh sách màu không rỗng thì lặp từng dòng hiển thị --%>
                            <c:forEach items="${listMauSac}" var="mauSac">
                                <tr>
                                    <td>${mauSac.maMau}</td> <%-- In mã màu --%>
                                    <td>${mauSac.tenMau}</td> <%-- In tên màu --%>
                                </tr>
                            </c:forEach>
                        </c:when>
                        <c:otherwise> <%-- Nếu chưa có dữ liệu listMauSac thì hiện dòng thông báo --%>
                            <tr>
                                <td colspan="2" class="empty-row">Chưa có dữ liệu màu sắc.</td>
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

