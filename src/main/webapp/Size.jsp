<%--
  Created by IntelliJ IDEA.
  User: ADMIN
  Date: 11/19/2026
  Time: 7:44 PM
  To change this template use File | Settings | File Templates.
--%>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="fn" uri="jakarta.tags.functions" %>
<%@ include file="slidebar.jspf" %>
<html>
<head>
    <meta charset="UTF-8">
    <title>Quản Lý Size - AH9 Shoes</title>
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
        .role-badge { color: #9fb3c8; font-size: 12px; }
        .logout-link { display: inline-block; margin-top: 8px; color: #60a5fa; text-decoration: none; font-weight: bold; }

        .main-wrapper { flex: 1; display: flex; flex-direction: column; min-width: 0; }
        .topbar {
            background-color: #ffffff; padding: 14px 28px; border-bottom: 1px solid #dce3ec;
            display: flex; justify-content: space-between; align-items: center; gap: 12px;
        }
        .topbar h2 { margin: 0; font-size: 18px; }
        .container { max-width: 1260px; width: 100%; margin: 22px auto; padding: 0 24px; }

        .page-grid {
            display: grid;
            grid-template-columns: 380px 1fr;
            gap: 20px;
            align-items: start;
        }
        .card-box {
            background: #ffffff;
            border-radius: 12px;
            padding: 20px;
            box-shadow: 0 4px 14px rgba(19, 34, 50, 0.06);
        }
        .card-box h3 {
            margin: 0 0 14px;
            font-size: 16px;
            color: #132232;
        }
        .form-group { margin-bottom: 14px; }
        .form-group label {
            display: block;
            font-size: 13px;
            font-weight: 600;
            margin-bottom: 5px;
            color: #132232;
        }
        .form-control {
            width: 100%;
            padding: 9px 12px;
            border: 1px solid #cbd5e1;
            border-radius: 8px;
            font-size: 13px;
            color: #132232;
            background: #ffffff;
        }
        .btn-primary {
            padding: 9px 16px;
            background-color: #2563eb;
            color: #ffffff;
            border: none;
            border-radius: 8px;
            cursor: pointer;
            font-weight: bold;
            font-size: 13px;
        }
        .btn-primary:hover { background-color: #1d4ed8; }

        .search-bar { display: flex; gap: 8px; margin-bottom: 14px; }
        table { width: 100%; border-collapse: collapse; font-size: 13px; }
        th, td { padding: 11px 10px; border-bottom: 1px solid #e2e8f0; text-align: left; }
        th { background-color: #132232; color: #ffffff; font-weight: 600; }
        .badge-size {
            display: inline-block;
            padding: 3px 10px;
            border-radius: 999px;
            background: #eff6ff;
            color: #2563eb;
            font-weight: 700;
            font-size: 12px;
        }
        .alert-ok {
            background: #dcfce7; border: 1px solid #86efac; color: #166534;
            padding: 11px 14px; border-radius: 8px; margin-bottom: 16px; font-size: 13px; font-weight: 600;
        }
        .alert-err {
            background: #fee2e2; border: 1px solid #fca5a5; color: #991b1b;
            padding: 11px 14px; border-radius: 8px; margin-bottom: 16px; font-size: 13px; font-weight: 600;
        }
        @media (max-width: 960px) { .page-grid { grid-template-columns: 1fr; } }
    </style>
</head>
<body>
<c:set var="chucVu" value="${fn:toLowerCase(sessionScope.userLogin.tenChucVu)}" />
<c:set var="isQuanLy" value="${fn:contains(chucVu, 'quản lý') or fn:contains(chucVu, 'quan ly') or fn:contains(chucVu, 'admin')}" />
<div class="main-wrapper">
    <div class="topbar">
        <h2>Quản Lý Size Giày</h2>
        <div><strong>Tổng số size:</strong> ${not empty listSize ? listSize.size() : 0}</div>
    </div>

    <div class="container">
        <c:if test="${not empty param.ok}">
            <div class="alert-ok">${param.ok}</div>
        </c:if>
        <c:if test="${not empty param.err}">
            <div class="alert-err">${param.err}</div>
        </c:if>

        <div class="page-grid">
            <div class="card-box">
                <h3>Thêm Size Mới</h3>
                <form action="${pageContext.request.contextPath}/Size" method="POST">
                    <input type="hidden" name="action" value="add">

                    <div class="form-group">
                        <label for="tenSize">Tên Size *</label>
                        <input type="text" id="tenSize" name="tenSize" class="form-control"
                               placeholder="Ví dụ: 39, 40, 41, 42, 42.5..." required>
                    </div>

                    <button type="submit" class="btn-primary" style="width:100%;padding:10px;">
                        + Thêm Size
                    </button>
                </form>
            </div>

            <div class="card-box">
                <form action="${pageContext.request.contextPath}/Size" method="GET" class="search-bar">
                    <input type="text" name="keyword" value="${param.keyword}" class="form-control"
                           placeholder="Tìm theo tên size (vd: 40, 41, 42)...">
                    <button type="submit" class="btn-primary">Tìm</button>
                </form>

                <table>
                    <thead>
                    <tr>
                        <th>Mã Size</th>
                        <th>Tên Size</th>
                    </tr>
                    </thead>
                    <tbody>
                    <c:forEach items="${listSize}" var="s">
                        <tr>
                            <td>#${s.maSize}</td>
                            <td><span class="badge-size">Size ${s.tenSize}</span></td>
                        </tr>
                    </c:forEach>
                    <c:if test="${empty listSize}">
                        <tr>
                            <td colspan="2" style="text-align:center;color:#64748b;padding:20px;">
                                Chưa có dữ liệu Size nào. Hãy thêm Size mới ở khung bên trái.
                            </td>
                        </tr>
                    </c:if>
                    </tbody>
                </table>
            </div>
        </div>
    </div>
</div>

<script>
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
