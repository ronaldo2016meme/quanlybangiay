<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="fn" uri="jakarta.tags.functions" %>
<%@ include file="slidebar.jspf" %>
<%--
  Created by IntelliJ IDEA.
  User: ADMIN
  Date: 11/19/2026
  Time: 7:44 PM
  To change this template use File | Settings | File Templates.
--%>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Quản Lý Nhà Cung Cấp - AH9 Shoes</title>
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
            max-width: 1260px;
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
            min-width: 230px;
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
            margin-right: 4px;
            display: inline-block;
            white-space: nowrap;
        }
        .btn-edit {
            background-color: #ccfbf1;
            color: #115E59;
        }
        .btn-edit:hover {
            background-color: #99f6e4;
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
    </style>
</head>
<body>

<c:set var="chucVu" value="${fn:toLowerCase(sessionScope.userLogin.tenChucVu)}" />
<c:set var="isQuanLy" value="${fn:contains(chucVu, 'quản lý') or fn:contains(chucVu, 'quan ly') or fn:contains(chucVu, 'admin')}" />
<div class="main-wrapper">
    <div class="topbar">
        <h2>Quản Lý Nhà Cung Cấp</h2>
        <div><strong>Tổng nhà cung cấp:</strong> ${not empty listNhaCungCap ? listNhaCungCap.size() : 0}</div>
    </div>

    <div class="container">
        <div class="card-box">
            <h3>${not empty nccEdit ? 'Cập Nhật Nhà Cung Cấp #'.concat(nccEdit.maNCC) : 'Thêm Nhà Cung Cấp Mới'}</h3>
            <form action="${pageContext.request.contextPath}/NhaCungCap" method="POST">
                <c:if test="${not empty nccEdit}">
                    <input type="hidden" name="maNCC" value="${nccEdit.maNCC}">
                </c:if>

                <div class="form-grid">
                    <div class="form-group">
                        <label>Tên Nhà Cung Cấp</label>
                        <input type="text" name="tenNCC" value="${nccEdit.tenNCC}" placeholder="Nhập tên nhà cung cấp..." required>
                    </div>
                    <div class="form-group">
                        <label>Số Điện Thoại</label>
                        <input type="text" name="sdt" value="${nccEdit.sdt}" placeholder="Nhập số điện thoại...">
                    </div>
                    <div class="form-group">
                        <label>Email</label>
                        <input type="text" name="email" value="${nccEdit.email}" placeholder="Nhập email...">
                    </div>
                    <div class="form-group">
                        <label>Địa Chỉ</label>
                        <input type="text" name="diaChi" value="${nccEdit.diaChi}" placeholder="Nhập địa chỉ...">
                    </div>
                </div>

                <button type="submit" class="btn-primary">${not empty nccEdit ? 'Lưu cập nhật' : 'Thêm mới'}</button>
                <c:if test="${not empty nccEdit}">
                    <a href="${pageContext.request.contextPath}/NhaCungCap" class="btn-secondary">Hủy</a>
                </c:if>
            </form>
        </div>

        <div class="card-box">
            <div class="toolbar" style="margin-bottom: 14px;">
                <h3 style="margin: 0;">Danh Sách Nhà Cung Cấp</h3>
                <form action="${pageContext.request.contextPath}/NhaCungCap" method="GET" style="display:flex; gap:8px; flex-wrap:wrap; align-items:center;">
                    <input type="text" name="keyword" value="${param.keyword}" placeholder="Tìm tên, SĐT, email, địa chỉ...">
                    <button type="submit" class="btn-primary">Tìm kiếm</button>
                    <c:if test="${not empty param.keyword}">
                        <a href="${pageContext.request.contextPath}/NhaCungCap" class="btn-secondary">Đặt lại</a>
                    </c:if>
                </form>
            </div>

            <div class="table-wrap">
                <table>
                    <thead>
                    <tr>
                        <th>Mã Nhà Cung Cấp</th>
                        <th>Tên Nhà Cung Cấp</th>
                        <th>Số Điện Thoại</th>
                        <th>Email</th>
                        <th>Địa Chỉ</th>
                        <th>Thao Tác</th>
                    </tr>
                    </thead>
                    <tbody>
                    <c:choose>
                        <c:when test="${not empty listNhaCungCap}">
                            <c:forEach items="${listNhaCungCap}" var="nhaCungCap">
                                <tr>
                                    <td>${nhaCungCap.maNCC}</td>
                                    <td>${nhaCungCap.tenNCC}</td>
                                    <td>${nhaCungCap.sdt}</td>
                                    <td>${nhaCungCap.email}</td>
                                    <td>${nhaCungCap.diaChi}</td>
                                    <td>
                                        <a class="btn-action btn-edit" href="${pageContext.request.contextPath}/NhaCungCap?action=edit&id=${nhaCungCap.maNCC}">Sửa</a>
                                    </td>
                                </tr>
                            </c:forEach>
                        </c:when>
                        <c:otherwise>
                            <tr>
                                <td colspan="6" class="empty-row">Chưa có dữ liệu nhà cung cấp.</td>
                            </tr>
                        </c:otherwise>
                    </c:choose>
                    </tbody>
                    <%--an --%>
                </table>
            </div>
        </div>
    </div>
</div>

</body>
</html>