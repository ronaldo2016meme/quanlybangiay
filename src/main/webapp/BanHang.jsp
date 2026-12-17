<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="fn" uri="jakarta.tags.functions" %>
<%@ taglib prefix="fmt" uri="jakarta.tags.fmt" %>
<%@ include file="slidebar.jspf" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Bán Hàng - AH9 Shoes</title>
    <style>
        *, *::before, *::after { box-sizing: border-box; }
        html, body {
            max-width: 100%;
            overflow-x: hidden;
        }
        body {
            font-family: Arial, sans-serif;
            margin: 0;
            background-color: #f4f8f7;
            color: #102a27;
            display: flex;
            min-height: 100vh;
        }
        .main-wrapper { flex: 1; display: flex; flex-direction: column; min-width: 0; max-width: 100%; }
        .topbar {
            background-color: #ffffff;
            padding: 10px 22px;
            border-bottom: 1px solid #d5e5e2;
            display: flex;
            justify-content: space-between;
            align-items: center;
            gap: 10px;
            flex-wrap: wrap;
        }
        .topbar h2 { margin: 0; font-size: 17px; color: #115E59; }
        .revenue-pill {
            background: #f0fdfa;
            border: 1px solid #99f6e4;
            color: #0F766E;
            padding: 5px 12px;
            border-radius: 999px;
            font-size: 12.5px;
            font-weight: 700;
        }
        .container { max-width: 1400px; width: 100%; margin: 12px auto; padding: 0 18px; }
        .pos-grid {
            display: grid;
            grid-template-columns: 1.85fr 1fr;
            gap: 16px;
            align-items: start;
        }
        .card-box {
            background: #ffffff;
            border-radius: 12px;
            padding: 14px 16px;
            box-shadow: 0 4px 14px rgba(17, 94, 89, 0.06);
            border: 1px solid #dcebe8;
            min-width: 0;
        }
        .search-bar {
            display: flex;
            gap: 8px;
            margin-bottom: 10px;
            align-items: center;
        }
        .search-input-wrap {
            position: relative;
            flex: 1;
            min-width: 0;
            display: flex;
            align-items: center;
        }
        .search-bar input {
            width: 100%;
            padding: 7px 30px 7px 10px;
            border: 1px solid #b8d4cf;
            border-radius: 8px;
            font-size: 13px;
            color: #102a27;
            min-width: 0;
        }
        .search-bar input:focus { outline: none; border-color: #0F766E; }
        .clear-search-btn {
            position: absolute;
            right: 6px;
            width: 20px;
            height: 20px;
            border: none;
            background: transparent;
            color: #64748b;
            font-size: 15px;
            line-height: 1;
            cursor: pointer;
            display: none;
            align-items: center;
            justify-content: center;
            border-radius: 50%;
        }
        .clear-search-btn.show { display: inline-flex; }
        .clear-search-btn:hover { background: #e2e8f0; color: #102a27; }
        .shoe-list {
            display: flex;
            flex-direction: column;
            border: 1px solid #dcebe8;
            border-radius: 10px;
            overflow: hidden;
            background: #ffffff;
        }
        .shoe-card {
            background: #ffffff;
            border-bottom: 1px solid #e6f0ee;
            padding: 6px 10px;
            transition: background-color 0.14s ease;
        }
        .shoe-card:last-child { border-bottom: none; }
        .shoe-card:hover { background-color: #f3fbf9; }
        .shoe-row-form {
            display: flex;
            align-items: center;
            justify-content: space-between;
            gap: 8px;
            flex-wrap: nowrap;
        }
        .shoe-row-left {
            display: flex;
            align-items: center;
            gap: 8px;
            flex: 1 1 auto;
            min-width: 0;
        }
        .shoe-img-wrap {
            width: 40px;
            height: 40px;
            flex-shrink: 0;
            background-color: #f6faf9;
            border-radius: 6px;
            border: 1px solid #e2efec;
            display: flex;
            align-items: center;
            justify-content: center;
            overflow: hidden;
        }
        .shoe-img-wrap img {
            width: 100%;
            height: 100%;
            object-fit: contain;
            padding: 2px;
            display: block;
        }
        .shoe-info {
            display: flex;
            flex-direction: column;
            gap: 2px;
            min-width: 0;
        }
        .shoe-status-out {
            display: inline-block;
            color: #dc2626;
            font-size: 11px;
            font-weight: 700;
            line-height: 1.1;
        }
        .shoe-status-in {
            display: inline-block;
            color: #15803d;
            font-size: 11px;
            font-weight: 700;
            line-height: 1.1;
        }
        .shoe-title {
            font-size: 12.5px;
            font-weight: 700;
            color: #102a27;
            margin: 0;
            line-height: 1.2;
            white-space: nowrap;
            overflow: hidden;
            text-overflow: ellipsis;
        }
        .shoe-row-controls {
            display: flex;
            align-items: center;
            gap: 5px;
            flex-shrink: 0;
        }
        .variant-selectors {
            display: flex;
            align-items: center;
            gap: 4px;
        }
        .variant-select {
            width: auto;
            min-width: 72px;
            max-width: 88px;
            height: 26px;
            padding: 2px 5px;
            border: 1px solid #b8d4cf;
            border-radius: 6px;
            font-size: 11.5px;
            background-color: #ffffff;
            color: #102a27;
        }
        .variant-select:focus { outline: none; border-color: #0F766E; }
        .shoe-price {
            font-size: 12.5px;
            font-weight: 700;
            color: #0F766E;
            margin: 0 2px;
            min-width: 76px;
            text-align: right;
            white-space: nowrap;
        }
        .stepper-box { display: flex; align-items: center; gap: 3px; }
        .stepper-btn {
            width: 24px;
            height: 24px;
            border: 1px solid #b8d4cf;
            background-color: #f0fdfa;
            color: #115E59;
            border-radius: 6px;
            font-size: 13px;
            font-weight: 700;
            cursor: pointer;
            line-height: 1;
        }
        .stepper-btn:hover:not(:disabled) { background-color: #ccfbf1; }
        .stepper-btn:disabled { opacity: 0.45; cursor: not-allowed; }
        .stepper-qty {
            width: 30px;
            height: 24px;
            text-align: center;
            border: 1px solid #b8d4cf;
            border-radius: 6px;
            font-size: 12px;
            font-weight: 600;
            color: #102a27;
        }
        .realtime-empty {
            text-align: center;
            color: #64748b;
            padding: 24px 12px;
            font-size: 13px;
        }
        .pagination-bar {
            margin-top: 10px;
            padding-top: 8px;
            border-top: 1px solid #dcebe8;
            display: flex;
            justify-content: space-between;
            align-items: center;
            gap: 8px;
            flex-wrap: wrap;
        }
        .pagination-info {
            font-size: 12px;
            color: #52736f;
            font-weight: 600;
        }
        .pagination-controls {
            display: flex;
            align-items: center;
            gap: 4px;
            flex-wrap: wrap;
        }
        .page-btn {
            min-width: 28px;
            height: 28px;
            padding: 0 8px;
            border: 1px solid #b8d4cf;
            background: #ffffff;
            color: #115E59;
            border-radius: 6px;
            font-size: 12px;
            font-weight: 700;
            cursor: pointer;
            transition: all 0.15s ease;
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
        table { width: 100%; border-collapse: collapse; font-size: 12.5px; }
        th, td { padding: 7px 6px; border-bottom: 1px solid #dcebe8; text-align: left; }
        th { background-color: #115E59; color: #ffffff; font-weight: 600; }
        .cart-thumb {
            width: 38px;
            height: 38px;
            object-fit: contain;
            background: #f6faf9;
            border-radius: 6px;
            border: 1px solid #dcebe8;
            display: block;
        }
        .btn-primary {
            padding: 6px 10px;
            background-color: #0F766E;
            color: #ffffff;
            border: none;
            border-radius: 7px;
            cursor: pointer;
            font-weight: bold;
            font-size: 12px;
        }
        .btn-primary:hover:not(:disabled) { background-color: #115E59; }
        .btn-primary:disabled { background-color: #99b8b4; cursor: not-allowed; opacity: 0.65; }
        .btn-danger {
            padding: 4px 8px;
            background-color: #dc2626;
            color: #ffffff;
            border: none;
            border-radius: 6px;
            cursor: pointer;
            font-size: 12px;
        }
        .btn-print {
            padding: 7px 12px;
            background-color: #115E59;
            color: #ffffff;
            border: none;
            border-radius: 8px;
            cursor: pointer;
            font-weight: bold;
            font-size: 12.5px;
            display: inline-flex;
            align-items: center;
            gap: 6px;
        }
        .btn-print:hover { background-color: #0F766E; }
        .btn-close-modal {
            padding: 6px 11px;
            background-color: #e2e8f0;
            color: #102a27;
            border: none;
            border-radius: 8px;
            cursor: pointer;
            font-weight: bold;
            font-size: 12px;
        }
        .btn-close-modal:hover { background-color: #cbd5e1; }
        .qty-input {
            width: 44px;
            padding: 4px 5px;
            border: 1px solid #b8d4cf;
            border-radius: 6px;
            font-size: 12px;
            color: #102a27;
        }
        .summary-box { margin-top: 8px; padding-top: 8px; border-top: 1px solid #dcebe8; font-size: 12.5px; }
        .summary-line { display: flex; justify-content: space-between; align-items: center; margin-bottom: 5px; }
        .total-row {
            margin-top: 6px;
            padding-top: 8px;
            border-top: 1px solid #dcebe8;
            display: flex;
            justify-content: space-between;
            align-items: center;
            font-size: 15px;
            font-weight: 700;
            color: #115E59;
        }
        .cash-box { margin-top: 8px; padding-top: 8px; border-top: 1px dashed #b8d4cf; }
        .qr-box {
            display: none;
            margin-bottom: 10px;
            padding: 10px;
            border: 1px dashed #0F766E;
            border-radius: 10px;
            background: #f0fdfa;
            text-align: center;
        }
        .qr-box img {
            width: 156px;
            height: 156px;
            object-fit: contain;
            background: #ffffff;
            padding: 5px;
            border-radius: 8px;
            border: 1px solid #dcebe8;
            display: inline-block;
        }
        .alert-ok {
            background: #dcfce7;
            border: 1px solid #86efac;
            color: #166534;
            padding: 10px 14px;
            border-radius: 10px;
            margin-bottom: 12px;
            display: flex;
            justify-content: space-between;
            align-items: center;
            flex-wrap: wrap;
            gap: 8px;
            font-size: 12.5px;
            font-weight: 600;
        }
        .alert-err {
            background: #fee2e2;
            border: 1px solid #fca5a5;
            color: #991b1b;
            padding: 10px 14px;
            border-radius: 10px;
            margin-bottom: 12px;
            font-size: 12.5px;
            font-weight: 600;
        }
        .receipt-header {
            text-align: center;
            border-bottom: 1px dashed #99b8b4;
            padding-bottom: 14px;
            margin-bottom: 14px;
        }
        .receipt-header h3 { margin: 0 0 4px; font-size: 20px; letter-spacing: 0.5px; color: #115E59; }
        .receipt-meta {
            display: grid;
            grid-template-columns: 1fr 1fr;
            gap: 6px 18px;
            font-size: 13px;
            margin-bottom: 14px;
        }
        .receipt-actions {
            display: flex;
            justify-content: flex-end;
            gap: 10px;
            margin-top: 16px;
        }
        .invoice-modal-backdrop {
            display: none;
            position: fixed;
            inset: 0;
            background: rgba(16, 42, 39, 0.55);
            z-index: 1200;
            align-items: center;
            justify-content: center;
            padding: 16px;
        }
        .invoice-modal-backdrop.show { display: flex; }
        .invoice-modal-card {
            background: #ffffff;
            border-radius: 12px;
            width: 100%;
            max-width: 780px;
            max-height: 90vh;
            overflow-y: auto;
            padding: 22px 24px;
            box-shadow: 0 16px 40px rgba(16, 42, 39, 0.25);
            border: 1px solid #b8d4cf;
        }
        .invoice-modal-header {
            display: flex;
            justify-content: space-between;
            align-items: center;
            padding-bottom: 12px;
            margin-bottom: 14px;
            border-bottom: 1px solid #dcebe8;
        }
        .invoice-modal-header h4 { margin: 0; font-size: 16px; color: #115E59; }
        .sdt-combobox { position: relative; width: 100%; }
        .sdt-combobox-input {
            width: 100%;
            padding: 7px 9px;
            border: 1px solid #b8d4cf;
            border-radius: 8px;
            font-size: 12.5px;
            background: #ffffff;
            color: #102a27;
        }
        .sdt-combobox-input:focus { outline: none; border-color: #0F766E; }
        .sdt-suggest-list {
            display: none;
            position: absolute;
            top: calc(100% + 4px);
            left: 0;
            right: 0;
            max-height: 210px;
            overflow-y: auto;
            background: #ffffff;
            border: 1px solid #b8d4cf;
            border-radius: 8px;
            box-shadow: 0 10px 24px rgba(17, 94, 89, 0.12);
            z-index: 600;
        }
        .sdt-suggest-list.open { display: block; }
        .sdt-suggest-item {
            padding: 8px 10px;
            cursor: pointer;
            border-bottom: 1px solid #eef6f4;
            display: flex;
            justify-content: space-between;
            align-items: center;
            gap: 8px;
            font-size: 12px;
        }
        .sdt-suggest-item:last-child { border-bottom: none; }
        .sdt-suggest-item:hover, .sdt-suggest-item.selected { background-color: #f0fdfa; }
        .sdt-suggest-phone { font-weight: 700; color: #0F766E; font-size: 13px; }
        .sdt-suggest-name { font-weight: 600; color: #102a27; text-align: right; }
        .sdt-suggest-addr { color: #52736f; font-size: 11px; }
        .sdt-suggest-empty { padding: 8px 10px; font-size: 12px; color: #52736f; }
        @media (max-width: 1180px) {
            .shoe-row-form { flex-wrap: wrap; }
            .shoe-row-controls { width: 100%; justify-content: flex-end; }
        }
        @media (max-width: 1024px) { .pos-grid { grid-template-columns: 1fr; } }
        @media print {
            body { background: #ffffff !important; display: block !important; }
            .sidebar, .topbar, .pos-grid, .alert-ok, .alert-err, .receipt-actions, .invoice-modal-header {
                display: none !important;
            }
            .main-wrapper, .container { margin: 0 !important; padding: 0 !important; max-width: 100% !important; }
            .invoice-modal-backdrop {
                position: static !important;
                display: block !important;
                background: none !important;
                padding: 0 !important;
            }
            .invoice-modal-card {
                box-shadow: none !important;
                border: none !important;
                max-width: 100% !important;
                max-height: none !important;
                overflow: visible !important;
                padding: 0 !important;
            }
        }
    </style>
</head>
<body>
<div class="main-wrapper">
    <div class="topbar">
        <h2>Bán Hàng Tại Quầy</h2>
        <c:if test="${not empty doanhThuHomNay}">
            <div class="revenue-pill">
                Doanh thu hôm nay: <fmt:formatNumber value="${doanhThuHomNay}" pattern="#,##0"/> đ
            </div>
        </c:if>
    </div>
    <div class="container">
        <c:if test="${param.paid == '1'}">
            <div class="alert-ok">
                <div>
                    Thanh toán thành công, đã tạo hóa đơn
                    <c:if test="${not empty maHoaDonVuaBan}">
                        <strong>#${maHoaDonVuaBan}</strong>
                    </c:if>
                    và cập nhật tồn kho!
                    <c:if test="${not empty doanhThuVuaBan}">
                        Đơn hàng: <strong><fmt:formatNumber value="${doanhThuVuaBan}" pattern="#,##0"/> đ</strong>
                    </c:if>
                    <c:if test="${not empty tienThuaVuaBan and tienThuaVuaBan > 0}">
                        | Tiền thừa trả khách: <strong><fmt:formatNumber value="${tienThuaVuaBan}" pattern="#,##0"/> đ</strong>
                    </c:if>
                </div>
                <div style="display:flex; gap:14px; align-items:center; flex-wrap:wrap;">
                    <c:if test="${not empty chiTietHoaDonVuaBan}">
                        <button type="button" class="btn-print" onclick="openInvoicePopup()">Xem hóa đơn (Popup)</button>
                    </c:if>
                    <a href="${pageContext.request.contextPath}/HoaDon" style="color:#166534; font-weight:bold; text-decoration:underline;">Xem danh sách hóa đơn →</a>
                    <a href="${pageContext.request.contextPath}/DoanhThu" style="color:#166534; font-weight:bold; text-decoration:underline;">Xem thống kê doanh thu →</a>
                </div>
            </div>
            <c:if test="${not empty chiTietHoaDonVuaBan}">
                <div id="invoicePopupModal" class="invoice-modal-backdrop show">
                    <div class="invoice-modal-card">
                        <div class="invoice-modal-header">
                            <h4>Hóa Đơn Bán Hàng #${maHoaDonVuaBan}</h4>
                            <button type="button" class="btn-close-modal" onclick="closeInvoicePopup()">Đóng</button>
                        </div>
                        <div id="receiptPrintArea">
                            <div class="receipt-header">
                                <h3>AH9 SHOES</h3>
                                <div style="font-size:12px;color:#475569;">HÓA ĐƠN BÁN HÀNG</div>
                                <c:if test="${not empty maHoaDonVuaBan}">
                                    <div style="font-size:13px;font-weight:700;margin-top:4px;">Mã hóa đơn: #${maHoaDonVuaBan}</div>
                                </c:if>
                                <c:if test="${not empty ngayLapHoaDonVuaBan}">
                                    <div style="font-size:12px;color:#64748b;margin-top:2px;">Ngày lập: ${ngayLapHoaDonVuaBan}</div>
                                </c:if>
                            </div>
                            <div class="receipt-meta">
                                <div><strong>Khách hàng:</strong> ${not empty hoaDonVuaBan.hoTen ? hoaDonVuaBan.hoTen : 'Khách lẻ'}</div>
                                <div><strong>SĐT:</strong> ${not empty hoaDonVuaBan.sdt ? hoaDonVuaBan.sdt : '-'}</div>
                                <div><strong>Phương thức:</strong> ${not empty hoaDonVuaBan.phuongThucThanhToan ? hoaDonVuaBan.phuongThucThanhToan : 'Tiền mặt'}</div>
                                <div><strong>Nhân viên:</strong> ${not empty hoaDonVuaBan.nhanVien ? hoaDonVuaBan.nhanVien.hoTen : 'Quầy POS'}</div>
                            </div>
                            <table>
                                <thead>
                                <tr>
                                    <th>Sản phẩm</th>
                                    <th>Size / Màu</th>
                                    <th>SL</th>
                                    <th>Đơn giá</th>
                                    <th>Thành tiền</th>
                                </tr>
                                </thead>
                                <tbody>
                                <c:forEach items="${chiTietHoaDonVuaBan}" var="ct">
                                    <tr>
                                        <td>${ct.sanPhamChiTiet.sanPham.tenSP}</td>
                                        <td>Size ${ct.sanPhamChiTiet.size.tenSize} - ${ct.sanPhamChiTiet.mauSac.tenMau}</td>
                                        <td>${ct.soLuong}</td>
                                        <td><fmt:formatNumber value="${ct.donGia}" type="number" groupingUsed="true"/>₫</td>
                                        <td><fmt:formatNumber value="${ct.donGia * ct.soLuong}" type="number" groupingUsed="true"/>₫</td>
                                    </tr>
                                </c:forEach>
                                </tbody>
                            </table>
                            <div class="summary-box">
                                <div class="summary-line">
                                    <span>Giảm giá:</span>
                                    <strong>-<fmt:formatNumber value="${not empty tienGiamVuaBan ? tienGiamVuaBan : 0}" type="number" groupingUsed="true"/>₫</strong>
                                </div>
                                <div class="total-row">
                                    <span>Thành tiền thanh toán:</span>
                                    <span><fmt:formatNumber value="${not empty doanhThuVuaBan ? doanhThuVuaBan : 0}" type="number" groupingUsed="true"/>₫</span>
                                </div>
                            </div>
                        </div>
                        <div class="receipt-actions">
                            <button type="button" class="btn-close-modal" onclick="closeInvoicePopup()">Đóng</button>
                            <button type="button" class="btn-print" onclick="inHoaDon()">In hóa đơn / Lưu PDF</button>
                        </div>
                    </div>
                </div>
            </c:if>
        </c:if>
        <c:if test="${not empty param.error}">
            <div class="alert-err">
                <c:choose>
                    <c:when test="${param.error == 'kh'}">Không tìm thấy khách hàng với số điện thoại vừa nhập!</c:when>
                    <c:when test="${param.error == 'voucher'}">Mã giảm giá không tồn tại, đã hết hạn, hết lượt hoặc không áp dụng cho khách hàng này!</c:when>
                    <c:when test="${param.error == 'tienkhach'}">Vui lòng nhập tiền khách đưa đủ hoặc lớn hơn tổng tiền thanh toán!</c:when>
                    <c:when test="${param.error == 'chuyenkhoan'}">Vui lòng quét mã QR và xác nhận chuyển khoản thành công trước khi thanh toán!</c:when>
                    <c:otherwise>Thanh toán thất bại (kiểm tra lại tồn kho, SĐT khách hàng, mã giảm giá hoặc dữ liệu hóa đơn).</c:otherwise>
                </c:choose>
            </div>
        </c:if>
        <div class="pos-grid">
            <div class="card-box">
                <form action="${pageContext.request.contextPath}/BanHang" method="GET" class="search-bar" id="productSearchForm">
                    <div class="search-input-wrap">
                        <input type="text" id="realtimeSearchInput" name="keyword" value="${param.keyword}"
                               placeholder="Tìm kiếm"
                               autocomplete="off"
                               oninput="handleRealtimeSearch()">
                        <button type="button" id="clearSearchBtn" class="clear-search-btn ${not empty param.keyword ? 'show' : ''}"
                                title="Xóa tìm kiếm" onclick="clearRealtimeSearch()">×</button>
                    </div>
                    <button type="submit" class="btn-primary">Tìm</button>
                </form>
                <div class="shoe-list" id="shoeListContainer">
                    <c:forEach items="${listNhomSanPham}" var="grp">
                        <c:set var="firstBt" value="${grp.bienThes[0]}" />
                        <c:set var="defaultImg" value="${not empty grp.anhMacDinh ? grp.anhMacDinh : 'AH9.png'}" />
                        <c:set var="mauSearchText" value="" />
                        <c:forEach items="${grp.listMau}" var="m">
                            <c:set var="mauSearchText" value="${mauSearchText} ${m.tenMau}" />
                        </c:forEach>
                        <c:set var="sizeSearchText" value="" />
                        <c:forEach items="${grp.listSize}" var="s">
                            <c:set var="sizeSearchText" value="${sizeSearchText} ${s.tenSize} size ${s.tenSize}" />
                        </c:forEach>
                        <div class="shoe-card"
                             data-sp-id="${grp.maSP}"
                             data-default-img="${defaultImg}"
                             data-search-base="${fn:escapeXml(grp.tenSP)} ${fn:escapeXml(mauSearchText)} ${fn:escapeXml(sizeSearchText)}">
                            <form action="${pageContext.request.contextPath}/BanHang" method="POST" class="shoe-row-form js-add-cart-form">
                                <input type="hidden" name="action" value="addToCart">
                                <input type="hidden" name="maSP" value="${grp.maSP}">
                                <input type="hidden" name="anhMau" class="js-anh-mau-input" value="${defaultImg}">
                                <div class="shoe-row-left">
                                    <div class="shoe-img-wrap">
                                        <img class="js-card-img"
                                             src="${pageContext.request.contextPath}/img/${defaultImg}"
                                             alt="${grp.tenSP}"
                                             onerror="this.src='${pageContext.request.contextPath}/img/AH9.png';">
                                    </div>
                                    <div class="shoe-info">
                                        <div class="shoe-title" title="${grp.tenSP}">${grp.tenSP}</div>
                                        <div class="js-status-text ${firstBt.soLuongTon <= 0 ? 'shoe-status-out' : 'shoe-status-in'}">
                                            <c:choose>
                                                <c:when test="${firstBt.soLuongTon <= 0}">Sold Out</c:when>
                                                <c:otherwise>Còn ${firstBt.soLuongTon} đôi</c:otherwise>
                                            </c:choose>
                                        </div>
                                    </div>
                                </div>
                                <div class="shoe-row-controls">
                                    <div class="variant-selectors">
                                        <select name="maMau" class="variant-select js-mau-select" onchange="syncCardVariant(this)">
                                            <c:forEach items="${grp.listMau}" var="m">
                                                <c:set var="mauLower" value="${fn:toLowerCase(m.tenMau)}" />
                                                <option value="${m.maMau}" data-mau-name="${mauLower}">${m.tenMau}</option>
                                            </c:forEach>
                                        </select>
                                        <select name="maSize" class="variant-select js-size-select" onchange="syncCardVariant(this)">
                                            <c:forEach items="${grp.listSize}" var="s">
                                                <option value="${s.maSize}">Size ${s.tenSize}</option>
                                            </c:forEach>
                                        </select>
                                    </div>
                                    <div class="shoe-price js-price-text">
                                        <fmt:formatNumber value="${firstBt.giaBan}" type="number" groupingUsed="true"/>₫
                                    </div>
                                    <div class="stepper-box">
                                        <button type="button" class="stepper-btn js-minus-btn" onclick="changeCardQty(this, -1)" ${firstBt.soLuongTon <= 0 ? 'disabled' : ''}>-</button>
                                        <input type="number" name="soLuong"
                                               value="${firstBt.soLuongTon > 0 ? 1 : 0}"
                                               min="${firstBt.soLuongTon > 0 ? 1 : 0}"
                                               max="${firstBt.soLuongTon}"
                                               class="stepper-qty js-qty-input" readonly>
                                        <button type="button" class="stepper-btn js-plus-btn" onclick="changeCardQty(this, 1)" ${firstBt.soLuongTon <= 0 ? 'disabled' : ''}>+</button>
                                        <button type="submit" class="btn-primary js-add-btn" style="height:24px;padding:0 9px;font-size:11.5px;" ${firstBt.soLuongTon <= 0 ? 'disabled' : ''}>Thêm</button>
                                    </div>
                                </div>
                            </form>
                            <div class="js-variants-data" style="display:none;">
                                <c:forEach items="${grp.bienThes}" var="bt">
                                    <span data-mau="${bt.mauSac.maMau}"
                                          data-size="${bt.size.maSize}"
                                          data-gia="${bt.giaBan}"
                                          data-ton="${bt.soLuongTon}"></span>
                                </c:forEach>
                            </div>
                        </div>
                    </c:forEach>
                    <div id="realtimeEmptyMsg" class="realtime-empty" style="${empty listNhomSanPham ? 'display:block;' : 'display:none;'}">
                        Không tìm thấy sản phẩm phù hợp.
                    </div>
                </div>
                <div class="pagination-bar" id="productPaginationBar" style="display:none;">
                    <div class="pagination-info" id="paginationInfoText"></div>
                    <div class="pagination-controls" id="paginationControls"></div>
                </div>
            </div>
            <div class="card-box">
                <h3 style="margin:0 0 8px;font-size:15px;">Giỏ Hàng (${fn:length(gioHang)})</h3>
                <table>
                    <thead>
                    <tr>
                        <th>Ảnh</th>
                        <th>Mặt hàng</th>
                        <th>SL</th>
                        <th>Thành tiền</th>
                        <th>Xóa</th>
                    </tr>
                    </thead>
                    <tbody>
                    <c:forEach items="${gioHang}" var="item">
                        <tr>
                            <td>
                                <img class="cart-thumb"
                                     src="${pageContext.request.contextPath}/img/${not empty item.anhMau ? item.anhMau : item.sanPhamChiTiet.sanPham.anh}"
                                     alt="${item.sanPhamChiTiet.sanPham.tenSP}"
                                     onerror="this.src='${pageContext.request.contextPath}/img/AH9.png';">
                            </td>
                            <td>
                                <strong style="font-size:12px;">${item.sanPhamChiTiet.sanPham.tenSP}</strong><br>
                                <small style="color:#52736f;">Size ${item.sanPhamChiTiet.size.tenSize} - ${item.sanPhamChiTiet.mauSac.tenMau}</small>
                            </td>
                            <td>
                                <form action="${pageContext.request.contextPath}/BanHang" method="POST" class="stepper-box" style="gap:2px;">
                                    <input type="hidden" name="action" value="updateQty">
                                    <input type="hidden" name="maSPCT" value="${item.sanPhamChiTiet.maSPCT}">
                                    <button type="button" class="stepper-btn" style="width:22px;height:22px;font-size:12px;" onclick="adjustCartQty(this, -1)">-</button>
                                    <input type="number" name="soLuong" value="${item.soLuong}" min="0"
                                           max="${item.sanPhamChiTiet.soLuongTon}" class="qty-input"
                                           onchange="this.form.submit()">
                                    <button type="button" class="stepper-btn" style="width:22px;height:22px;font-size:12px;" onclick="adjustCartQty(this, 1)">+</button>
                                </form>
                            </td>
                            <td style="white-space:nowrap;"><fmt:formatNumber value="${item.thanhTien}" type="number" groupingUsed="true"/>₫</td>
                            <td>
                                <form action="${pageContext.request.contextPath}/BanHang" method="POST" style="display:inline;">
                                    <input type="hidden" name="action" value="removeItem">
                                    <input type="hidden" name="maSPCT" value="${item.sanPhamChiTiet.maSPCT}">
                                    <button type="submit" class="btn-danger">×</button>
                                </form>
                            </td>
                        </tr>
                    </c:forEach>
                    <c:if test="${empty gioHang}">
                        <tr><td colspan="5" style="text-align:center;color:#64748b;padding:12px;">Giỏ hàng đang trống</td></tr>
                    </c:if>
                    </tbody>
                </table>
                <form action="${pageContext.request.contextPath}/BanHang" method="POST" onsubmit="return validateCheckoutForm();" style="margin-top:10px;">
                    <input type="hidden" name="action" value="checkout">
                    <input type="hidden" id="maKhInput" name="maKH" value="">
                    <input type="hidden" id="chuyenKhoanThanhCongInput" name="chuyenKhoanThanhCong" value="false">
                    <div style="margin-bottom:8px;">
                        <label for="sdtKhInput" style="font-size:11.5px;font-weight:600;display:block;margin-bottom:3px;">SĐT khách hàng (tùy chọn)</label>
                        <div class="sdt-combobox" id="sdtCombobox">
                            <input type="text" id="sdtKhInput" name="sdtKH" value="${param.sdtKH}"
                                   class="sdt-combobox-input"
                                   autocomplete="off"
                                   placeholder="Gõ hoặc chọn SĐT khách có sẵn (để trống nếu khách lẻ)"
                                   onfocus="openSdtSuggestions()"
                                   oninput="handleSdtInputChange()">
                            <div id="sdtSuggestList" class="sdt-suggest-list"></div>
                        </div>
                        <div id="khachHangInfo" style="font-size:11.5px;margin-top:3px;font-weight:600;color:#475569;">
                            Khách hàng: Khách lẻ
                        </div>
                    </div>
                    <div id="extraKhFields" style="display:none; margin-bottom:8px; padding:8px; background:#f8fafc; border:1px solid #e2e8f0; border-radius:8px;">
                        <div style="margin-bottom:6px;">
                            <label style="font-size:11.5px;font-weight:600;display:block;margin-bottom:3px;">Tên khách hàng</label>
                            <input type="text" id="tenKhInput" name="tenKH"
                                   placeholder="Nhập tên khách hàng"
                                   style="width:100%;padding:6px 8px;border:1px solid #cbd5e1;border-radius:7px;font-size:12.5px;background:#ffffff;">
                        </div>
                        <div style="margin-bottom:6px;">
                            <label style="font-size:11.5px;font-weight:600;display:block;margin-bottom:3px;">Địa chỉ</label>
                            <input type="text" id="diaChiKhInput" name="diaChiKH"
                                   placeholder="Nhập địa chỉ khách hàng"
                                   style="width:100%;padding:6px 8px;border:1px solid #cbd5e1;border-radius:7px;font-size:12.5px;background:#ffffff;">
                        </div>
                        <div style="display:flex;align-items:center;gap:8px;flex-wrap:wrap;">
                            <button type="button" id="btnAddKhachHang" class="btn-primary" onclick="addCustomerAjax()">
                                Thêm khách hàng
                            </button>
                            <span id="addKhStatus" style="font-size:11.5px;font-weight:600;"></span>
                        </div>
                    </div>
                    <div style="margin-bottom:8px;">
                        <label style="font-size:11.5px;font-weight:600;display:block;margin-bottom:3px;">Mã giảm giá</label>
                        <select id="maGiamGiaSelect" name="maGiamGia" onchange="applyVoucher()"
                                style="width:100%;padding:6px 8px;border:1px solid #cbd5e1;border-radius:7px;font-size:12.5px;background:#ffffff;color:#132232;">
                            <option value="">-- Không áp dụng mã giảm giá --</option>
                            <c:forEach items="${listMaGiamGia}" var="v">
                                <c:set var="tonMgg" value="${not empty v.soLuongTon ? v.soLuongTon : 0}" />
                                <c:set var="pctMgg" value="${not empty v.phanTramGiam ? v.phanTramGiam : 0}" />
                                <c:set var="codeUpper" value="${fn:toUpperCase(fn:trim(v.maCode))}" />
                                <c:set var="ttTrim" value="${fn:trim(v.trangThai)}" />
                                <c:set var="dangHoatDong" value="${ttTrim == 'Đang diễn ra' or ttTrim == 'Đang áp dụng'}" />
                                <c:set var="khongKhaDung" value="${not dangHoatDong or tonMgg <= 0 or pctMgg <= 0}" />
                                <c:if test="${dangHoatDong}">
                                    <option value="${v.maCode}"
                                            data-code="${codeUpper}"
                                            data-percent="${pctMgg}"
                                            data-ton="${tonMgg}"
                                            data-trangthai="${fn:escapeXml(ttTrim)}"
                                        ${khongKhaDung ? 'disabled' : ''}
                                        ${!khongKhaDung and maGiamGiaCode == v.maCode ? 'selected' : ''}>
                                            ${v.maCode} - Giảm ${pctMgg}%
                                        <c:if test="${not empty v.tenMGG}">(${v.tenMGG})</c:if>
                                        <c:if test="${tonMgg <= 0}"> [Hết lượt]</c:if>
                                    </option>
                                </c:if>
                            </c:forEach>
                        </select>
                        <div id="voucherMsg" style="font-size:11.5px;margin-top:2px;color:#64748b;">Chưa áp dụng mã giảm giá.</div>
                    </div>
                    <div style="margin-bottom:8px;">
                        <label style="font-size:11.5px;font-weight:600;display:block;margin-bottom:3px;">Phương thức thanh toán</label>
                        <select id="phuongThucSelect" name="phuongThucThanhToan" onchange="toggleQrBox()"
                                style="width:100%;padding:6px 8px;border:1px solid #cbd5e1;border-radius:7px;font-size:12.5px;background:#ffffff;color:#132232;">
                            <option value="Tiền mặt">Tiền mặt</option>
                            <option value="Chuyển khoản">Chuyển khoản</option>
                        </select>
                    </div>
                    <div id="qrPaymentBox" class="qr-box">
                        <div style="font-size:12px;font-weight:700;color:#115E59;margin-bottom:6px;">Quét mã QR chuyển khoản</div>
                        <img id="qrCodeImg"
                             src=""
                             alt="Mã QR chuyển khoản"
                             onerror="this.style.display='none'; document.getElementById('qrFallbackText').style.display='block';">
                        <div id="qrFallbackText" style="display:none;font-size:12px;color:#991b1b;margin-top:6px;">
                            Không tải được ảnh QR. Kiểm tra lại kết nối hoặc cấu hình tài khoản ngân hàng.
                        </div>
                        <div id="qrAmountText" style="font-size:12px;color:#102a27;margin-top:6px;font-weight:600;"></div>
                        <div id="qrContentText" style="font-size:11px;color:#52736f;margin-top:2px;"></div>
                        <div id="qrTransferStatus"
                             style="margin-top:8px;padding:6px 8px;border-radius:7px;font-size:11.5px;font-weight:700;background:#fef3c7;color:#92400e;border:1px solid #fcd34d;">
                            Trạng thái: Chờ quét mã và xác nhận chuyển khoản...
                        </div>
                        <div style="margin-top:6px;display:flex;gap:6px;justify-content:center;flex-wrap:wrap;">
                            <button type="button" id="btnConfirmTransfer" class="btn-primary" onclick="confirmTransferSuccess()">
                                Xác nhận đã chuyển thành công
                            </button>
                            <button type="button" id="btnResetTransfer" class="btn-close-modal" onclick="resetTransferConfirmation()">
                                Đặt lại
                            </button>
                        </div>
                    </div>
                    <div class="summary-box">
                        <div class="summary-line">
                            <span>Tạm tính:</span>
                            <strong id="tamTinhText"><fmt:formatNumber value="${tongTien}" type="number" groupingUsed="true"/>₫</strong>
                        </div>
                        <div class="summary-line" style="color:#15803d;">
                            <span>Tiền giảm:</span>
                            <strong id="tienGiamText">-<fmt:formatNumber value="${not empty tienGiam ? tienGiam : 0}" type="number" groupingUsed="true"/>₫</strong>
                        </div>
                        <div class="total-row">
                            <span>Tổng tiền:</span>
                            <span id="tongThanhToanText" style="color:#0F766E;">
                                <fmt:formatNumber value="${not empty tongThanhToan ? tongThanhToan : tongTien}" type="number" groupingUsed="true"/>₫
                            </span>
                        </div>
                        <div id="cashPaymentSection" class="cash-box">
                            <div style="margin-bottom:6px;">
                                <label style="font-size:11.5px;font-weight:600;display:block;margin-bottom:3px;">
                                    Tiền khách đưa (VNĐ) <span style="color:#dc2626;">*</span>
                                </label>
                                <input type="number" id="tienKhachDuaInput" name="tienKhachDua" min="0" step="1000"
                                       placeholder="Nhập số tiền khách đưa"
                                       oninput="updateTienThua()"
                                       style="width:100%;padding:6px 8px;border:1px solid #cbd5e1;border-radius:7px;font-size:12.5px;background:#ffffff;">
                            </div>
                            <div class="summary-line" style="margin-bottom:0;">
                                <span>Tiền thừa:</span>
                                <strong id="tienThuaText" style="color:#0F766E;">0₫</strong>
                            </div>
                        </div>
                    </div>
                    <button type="submit" id="btnCheckout" class="btn-primary" style="width:100%;padding:9px;margin-top:10px;font-size:13px;" ${empty gioHang ? 'disabled' : ''}>
                        Thanh Toán &amp; Xuất Hóa Đơn
                    </button>
                </form>
            </div>
        </div>
    </div>
</div>
<script>
    const ctxPath = "${pageContext.request.contextPath}";
    const QR_CONFIG = {
        bankId: "MB",
        accountNo: "16605102009",
        accountName: "AH9 SHOES",
        template: "compact2"
    };
    const COLOR_EN_MAP = {
        "den": "black", "black": "black",
        "trang": "white", "white": "white",
        "do": "red", "red": "red",
        "vang": "gold", "vang_gold": "gold", "gold": "gold",
        "xanh": "blue", "xanh_duong": "blue", "blue": "blue",
        "xam": "grey", "gray": "grey", "grey": "grey"
    };
    function toColorSlug(str) {
        const rawSlug = (str || "")
            .normalize("NFD").replace(/[\u0300-\u036f]/g, "")
            .replace(/đ/g, "d").replace(/Đ/g, "D")
            .toLowerCase().trim()
            .replace(/[^a-z0-9]+/g, "_").replace(/^_|_$/g, "");
        return COLOR_EN_MAP[rawSlug] || rawSlug;
    }
    function normalizeSearchText(str) {
        return String(str || "")
            .normalize("NFD")
            .replace(/[\u0300-\u036f]/g, "")
            .replace(/đ/g, "d")
            .replace(/Đ/g, "D")
            .toLowerCase()
            .replace(/\s+/g, " ")
            .trim();
    }
    function splitBaseAndExt(fileName) {
        const clean = (fileName || "AH9.png").trim();
        const dotIdx = clean.lastIndexOf(".");
        const ext = dotIdx >= 0 ? clean.slice(dotIdx) : ".jpg";
        let base = dotIdx >= 0 ? clean.slice(0, dotIdx) : clean;
        const knownSuffixes = ["_black", "_white", "_red", "_gold", "_blue", "_grey", "_gray", "_den", "_trang", "_do", "_vang", "_xanh", "_xam"];
        for (const suf of knownSuffixes) {
            if (base.toLowerCase().endsWith(suf)) {
                base = base.slice(0, base.length - suf.length);
                break;
            }
        }
        return { base, ext };
    }
    function tryLoadImageCandidates(candidates, index, onSuccess, onAllFail) {
        if (index >= candidates.length) {
            if (onAllFail) onAllFail();
            return;
        }
        const fileName = candidates[index];
        const testImg = new Image();
        testImg.onload = function () { onSuccess(fileName); };
        testImg.onerror = function () { tryLoadImageCandidates(candidates, index + 1, onSuccess, onAllFail); };
        testImg.src = ctxPath + "/img/" + encodeURIComponent(fileName);
    }
    function syncCardVariant(el) {
        const card = el.closest(".shoe-card");
        if (!card) return;
        const mauSelect = card.querySelector(".js-mau-select");
        const sizeSelect = card.querySelector(".js-size-select");
        const imgEl = card.querySelector(".js-card-img");
        const anhMauInput = card.querySelector(".js-anh-mau-input");
        const statusEl = card.querySelector(".js-status-text");
        const priceEl = card.querySelector(".js-price-text");
        const qtyInput = card.querySelector(".js-qty-input");
        const minusBtn = card.querySelector(".js-minus-btn");
        const plusBtn = card.querySelector(".js-plus-btn");
        const addBtn = card.querySelector(".js-add-btn");
        const spId = String(card.dataset.spId || "").trim();
        const selectedMauId = mauSelect ? String(mauSelect.value || "").trim() : "";
        const selectedSizeId = sizeSelect ? String(sizeSelect.value || "").trim() : "";
        const selectedMauOption = mauSelect ? mauSelect.options[mauSelect.selectedIndex] : null;
        const mauName = selectedMauOption ? (selectedMauOption.dataset.mauName || selectedMauOption.textContent) : "";
        const colorSlug = toColorSlug(mauName);
        const defaultImg = (card.dataset.defaultImg || "AH9.png").trim();
        const { base, ext } = splitBaseAndExt(defaultImg);
        const exts = [ext, ".jpg", ".png", ".webp", ".jpeg"].filter((v, i, arr) => v && arr.indexOf(v) === i);
        const candidates = [];
        if (spId && selectedMauId) {
            exts.forEach(e => candidates.push("sp_" + spId + "_mau_" + selectedMauId + e));
        }
        if (colorSlug) {
            exts.forEach(e => candidates.push(base + "_" + colorSlug + e));
        }
        candidates.push(defaultImg);
        const cacheBust = "?t=" + Date.now();
        tryLoadImageCandidates(
            candidates, 0,
            function (foundFile) {
                if (imgEl) imgEl.src = ctxPath + "/img/" + encodeURIComponent(foundFile) + cacheBust;
                if (anhMauInput) anhMauInput.value = foundFile;
            },
            function () {
                if (imgEl) imgEl.src = ctxPath + "/img/" + encodeURIComponent(defaultImg) + cacheBust;
                if (anhMauInput) anhMauInput.value = defaultImg;
            }
        );
        const spans = card.querySelectorAll(".js-variants-data span");
        let matched = null;
        spans.forEach(sp => {
            if (sp.dataset.mau === selectedMauId && sp.dataset.size === selectedSizeId) matched = sp;
        });
        if (!matched) {
            spans.forEach(sp => {
                if (!matched && sp.dataset.mau === selectedMauId) matched = sp;
            });
        }
        if (matched) {
            const gia = Number(matched.dataset.gia || 0);
            const ton = parseInt(matched.dataset.ton || "0", 10);
            if (priceEl) priceEl.textContent = gia.toLocaleString("vi-VN") + "₫";
            if (statusEl) {
                if (ton <= 0) {
                    statusEl.textContent = "Sold Out";
                    statusEl.className = "js-status-text shoe-status-out";
                } else {
                    statusEl.textContent = "Còn " + ton + " đôi";
                    statusEl.className = "js-status-text shoe-status-in";
                }
            }
            if (qtyInput) {
                qtyInput.max = ton;
                qtyInput.min = ton > 0 ? 1 : 0;
                qtyInput.value = ton > 0 ? 1 : 0;
            }
            const disabled = ton <= 0;
            if (minusBtn) minusBtn.disabled = disabled;
            if (plusBtn) plusBtn.disabled = disabled;
            if (addBtn) addBtn.disabled = disabled;
        }
    }
    document.querySelectorAll(".shoe-card").forEach(card => {
        const mauSelect = card.querySelector(".js-mau-select");
        if (mauSelect) syncCardVariant(mauSelect);
    });
    const ITEMS_PER_PAGE = 5;
    const PAGE_STORAGE_KEY = "ah9_banhang_product_page";
    let currentProductPage = parseInt(sessionStorage.getItem(PAGE_STORAGE_KEY) || "1", 10);
    if (!Number.isFinite(currentProductPage) || currentProductPage < 1) {
        currentProductPage = 1;
    }
    function getCardSearchBlob(card) {
        const base = card.dataset.searchBase || "";
        const statusText = (card.querySelector(".js-status-text") || {}).textContent || "";
        const priceText = (card.querySelector(".js-price-text") || {}).textContent || "";
        return normalizeSearchText(base + " " + statusText + " " + priceText);
    }
    function getFilteredCards() {
        const inputEl = document.getElementById("realtimeSearchInput");
        const queryNorm = normalizeSearchText(inputEl ? inputEl.value : "");
        const allCards = Array.from(document.querySelectorAll("#shoeListContainer .shoe-card"));
        if (!queryNorm) {
            return { allCards, matchedCards: allCards, queryNorm: "" };
        }
        const matchedCards = allCards.filter(card => getCardSearchBlob(card).includes(queryNorm));
        return { allCards, matchedCards, queryNorm };
    }
    function renderProductPagination() {
        const { allCards, matchedCards, queryNorm } = getFilteredCards();
        const bar = document.getElementById("productPaginationBar");
        const infoEl = document.getElementById("paginationInfoText");
        const ctrlEl = document.getElementById("paginationControls");
        const emptyEl = document.getElementById("realtimeEmptyMsg");
        if (!bar || !infoEl || !ctrlEl) return;
        const totalItems = matchedCards.length;
        allCards.forEach(card => { card.style.display = "none"; });
        if (totalItems === 0) {
            bar.style.display = "none";
            if (emptyEl) {
                emptyEl.textContent = queryNorm
                    ? "Không tìm thấy sản phẩm khớp với \"" + document.getElementById("realtimeSearchInput").value.trim() + "\"."
                    : "Không tìm thấy sản phẩm phù hợp.";
                emptyEl.style.display = "block";
            }
            return;
        }
        if (emptyEl) emptyEl.style.display = "none";
        const totalPages = Math.max(1, Math.ceil(totalItems / ITEMS_PER_PAGE));
        if (currentProductPage < 1) currentProductPage = 1;
        if (currentProductPage > totalPages) currentProductPage = totalPages;
        if (!queryNorm) {
            sessionStorage.setItem(PAGE_STORAGE_KEY, String(currentProductPage));
        }
        const startIdx = (currentProductPage - 1) * ITEMS_PER_PAGE;
        const endIdx = Math.min(startIdx + ITEMS_PER_PAGE, totalItems);
        matchedCards.slice(startIdx, endIdx).forEach(card => {
            card.style.display = "block";
        });
        bar.style.display = "flex";
        infoEl.textContent = "Hiển thị " + (startIdx + 1) + "–" + endIdx + " / " + totalItems + " sản phẩm (Trang " + currentProductPage + "/" + totalPages + ")";
        if (totalPages <= 1) {
            ctrlEl.innerHTML = "";
            return;
        }
        let html = "";
        html += "<button type='button' class='page-btn' onclick='goToProductPage(" + (currentProductPage - 1) + ")' " + (currentProductPage === 1 ? "disabled" : "") + ">‹ Trước</button>";
        for (let p = 1; p <= totalPages; p++) {
            if (p === 1 || p === totalPages || Math.abs(p - currentProductPage) <= 1) {
                html += "<button type='button' class='page-btn" + (p === currentProductPage ? " active" : "") + "' onclick='goToProductPage(" + p + ")'>" + p + "</button>";
            } else if (p === currentProductPage - 2 || p === currentProductPage + 2) {
                html += "<span style='padding:0 4px;color:#52736f;font-weight:700;'>...</span>";
            }
        }
        html += "<button type='button' class='page-btn' onclick='goToProductPage(" + (currentProductPage + 1) + ")' " + (currentProductPage === totalPages ? "disabled" : "") + ">Sau ›</button>";
        ctrlEl.innerHTML = html;
    }
    function goToProductPage(page) {
        currentProductPage = page;
        const inputEl = document.getElementById("realtimeSearchInput");
        if (!inputEl || !inputEl.value.trim()) {
            sessionStorage.setItem(PAGE_STORAGE_KEY, String(currentProductPage));
        }
        renderProductPagination();
    }
    function syncClearSearchButton() {
        const inputEl = document.getElementById("realtimeSearchInput");
        const clearBtn = document.getElementById("clearSearchBtn");
        if (!inputEl || !clearBtn) return;
        if (inputEl.value.length > 0) {
            clearBtn.classList.add("show");
        } else {
            clearBtn.classList.remove("show");
        }
    }
    function handleRealtimeSearch() {
        currentProductPage = 1;
        syncClearSearchButton();
        renderProductPagination();
    }
    function clearRealtimeSearch() {
        const inputEl = document.getElementById("realtimeSearchInput");
        if (!inputEl) return;
        inputEl.value = "";
        currentProductPage = 1;
        sessionStorage.setItem(PAGE_STORAGE_KEY, "1");
        syncClearSearchButton();
        renderProductPagination();
        inputEl.focus();
    }
    const searchForm = document.getElementById("productSearchForm");
    if (searchForm) {
        searchForm.addEventListener("submit", function (e) {
            e.preventDefault();
            handleRealtimeSearch();
        });
    }
    document.querySelectorAll(".js-add-cart-form").forEach(form => {
        form.addEventListener("submit", function () {
            const inputEl = document.getElementById("realtimeSearchInput");
            if (!inputEl || !inputEl.value.trim()) {
                sessionStorage.setItem(PAGE_STORAGE_KEY, String(currentProductPage));
            }
        });
    });
    syncClearSearchButton();
    renderProductPagination();
    function changeCardQty(btn, delta) {
        const form = btn.closest("form");
        const input = form.querySelector(".js-qty-input");
        const maxTon = parseInt(input.max || "0", 10);
        if (maxTon <= 0) return;
        let next = parseInt(input.value || "1", 10) + delta;
        if (next < 1) next = 1;
        if (next > maxTon) next = maxTon;
        input.value = next;
    }
    function adjustCartQty(btn, delta) {
        const form = btn.closest("form");
        const input = form.querySelector('input[name="soLuong"]');
        const minVal = parseInt(input.min || "0", 10);
        const maxVal = parseInt(input.max || "9999", 10);
        let next = parseInt(input.value || "0", 10) + delta;
        if (next < minVal) next = minVal;
        if (next > maxVal) next = maxVal;
        input.value = next;
        form.submit();
    }
    const KHACH_HANG_LIST = [
        <c:forEach items="${listKhachHang}" var="kh" varStatus="st">
        {
            maKH: "${fn:escapeXml(kh.maKH)}",
            sdt: "${fn:escapeXml(kh.sdt)}",
            ten: "${fn:escapeXml(kh.hoTen)}",
            diaChi: "${fn:escapeXml(kh.diaChi)}"
        }<c:if test="${!st.last}">,</c:if>
        </c:forEach>
    ];
    const EXISTING_ORDER_PHONES = [
        <c:forEach items="${daTungMuaKhachList}" var="p" varStatus="st">
        "${fn:escapeXml(p)}"<c:if test="${!st.last}">,</c:if>
        </c:forEach>
    ];
    const CART_ITEM_COUNT = Number("${fn:length(gioHang)}") || 0;
    const rawTamTinh = Number("${not empty tongTien ? tongTien : 0}") || 0;
    let currentThanhToan = rawTamTinh;
    let lastMatchedSdt = "";
    let isTransferConfirmed = false;
    let lastQrAmount = null;
    function normalizePhone(raw) {
        return String(raw || "").replace(/\D+/g, "").trim();
    }
    function escapeHtml(raw) {
        return String(raw || "")
            .replace(/&/g, "&amp;")
            .replace(/</g, "&lt;")
            .replace(/>/g, "&gt;")
            .replace(/"/g, "&quot;");
    }
    function formatVnd(num) {
        const safe = Number(num);
        return Math.max(0, Math.round(Number.isFinite(safe) ? safe : 0)).toLocaleString("vi-VN") + "₫";
    }
    function renderSdtSuggestions() {
        const listEl = document.getElementById("sdtSuggestList");
        const inputEl = document.getElementById("sdtKhInput");
        if (!listEl || !inputEl) return;
        const rawQuery = inputEl.value.trim().toLowerCase();
        const digitsQuery = normalizePhone(rawQuery);
        const activeNorm = normalizePhone(rawQuery);
        const filtered = KHACH_HANG_LIST.filter(kh => {
            if (!rawQuery) return true;
            const khDigits = normalizePhone(kh.sdt);
            const khTen = String(kh.ten || "").toLowerCase();
            return (digitsQuery && khDigits.includes(digitsQuery))
                || String(kh.sdt || "").toLowerCase().includes(rawQuery)
                || khTen.includes(rawQuery);
        });
        if (filtered.length === 0) {
            listEl.innerHTML = "<div class='sdt-suggest-empty'>Không có khách hàng khớp — sẽ tạo khách mới nếu nhập tên.</div>";
            listEl.classList.add("open");
            return;
        }
        listEl.innerHTML = filtered.map(kh => {
            const isSel = activeNorm && normalizePhone(kh.sdt) === activeNorm;
            return "<div class='sdt-suggest-item" + (isSel ? " selected" : "") + "' "
                + "onmousedown=\"pickKhachHangSuggestion('" + escapeHtml(kh.sdt) + "')\">"
                + "<div>"
                + "<div class='sdt-suggest-phone'>" + escapeHtml(kh.sdt) + "</div>"
                + (kh.diaChi ? "<div class='sdt-suggest-addr'>" + escapeHtml(kh.diaChi) + "</div>" : "")
                + "</div>"
                + "<div class='sdt-suggest-name'>" + escapeHtml(kh.ten || "") + "</div>"
                + "</div>";
        }).join("");
        listEl.classList.add("open");
    }
    function openSdtSuggestions() { renderSdtSuggestions(); }
    function closeSdtSuggestions() {
        const listEl = document.getElementById("sdtSuggestList");
        if (listEl) listEl.classList.remove("open");
    }
    function pickKhachHangSuggestion(sdt) {
        const inputEl = document.getElementById("sdtKhInput");
        if (!inputEl) return;
        inputEl.value = sdt || "";
        lastMatchedSdt = "";
        updateKhachHangInfo();
        closeSdtSuggestions();
    }
    function handleSdtInputChange() {
        updateKhachHangInfo();
        renderSdtSuggestions();
    }
    document.addEventListener("click", function (e) {
        const combo = document.getElementById("sdtCombobox");
        if (combo && !combo.contains(e.target)) {
            closeSdtSuggestions();
        }
        const invoiceModal = document.getElementById("invoicePopupModal");
        if (invoiceModal && e.target === invoiceModal) {
            closeInvoicePopup();
        }
    });
    function updateTienThua() {
        const khachDuaInput = document.getElementById("tienKhachDuaInput");
        const tienThuaEl = document.getElementById("tienThuaText");
        const ptttEl = document.getElementById("phuongThucSelect");
        const cashSection = document.getElementById("cashPaymentSection");
        const isTransfer = ptttEl && ptttEl.value === "Chuyển khoản";
        if (cashSection) {
            cashSection.style.display = isTransfer ? "none" : "block";
        }
        if (!tienThuaEl) return;
        if (isTransfer) {
            tienThuaEl.style.color = "#475569";
            tienThuaEl.textContent = "0₫";
            return;
        }
        const rawKhachDua = khachDuaInput ? Number(khachDuaInput.value || 0) : 0;
        const khachDua = Number.isFinite(rawKhachDua) ? Math.max(0, rawKhachDua) : 0;
        const canTra = Math.max(0, Number(currentThanhToan) || 0);
        if (khachDua > 0 && khachDua < canTra) {
            tienThuaEl.style.color = "#b91c1c";
            tienThuaEl.textContent = "Thiếu " + formatVnd(canTra - khachDua);
        } else {
            tienThuaEl.style.color = "#0F766E";
            tienThuaEl.textContent = formatVnd(khachDua > 0 ? khachDua - canTra : 0);
        }
    }
    function syncWelcomeVoucherAvailability(isReturningCustomer) {
        const voucherSelect = document.getElementById("maGiamGiaSelect");
        if (!voucherSelect) return;
        Array.from(voucherSelect.options).forEach(opt => {
            if (!opt.value) return;
            const codeUpper = (opt.dataset.code || opt.value || "").toUpperCase();
            const ton = Number(opt.dataset.ton || 0);
            const percent = Number(opt.dataset.percent || 0);
            const trangThai = (opt.dataset.trangthai || "").trim();
            const activeStatus = trangThai === "Đang diễn ra" || trangThai === "Đang áp dụng";
            const baseInvalid = !activeStatus || ton <= 0 || percent <= 0 || !Number.isFinite(percent);
            if (codeUpper.startsWith("WELCOME")) {
                opt.disabled = baseInvalid || isReturningCustomer;
            } else {
                opt.disabled = baseInvalid;
            }
        });
    }
    function toggleAddKhButton(showBtn) {
        const btn = document.getElementById("btnAddKhachHang");
        const statusEl = document.getElementById("addKhStatus");
        if (!btn) return;
        btn.style.display = showBtn ? "inline-block" : "none";
        btn.disabled = false;
        if (showBtn && statusEl) {
            statusEl.textContent = "";
        }
    }
    async function addCustomerAjax() {
        const sdtEl = document.getElementById("sdtKhInput");
        const tenEl = document.getElementById("tenKhInput");
        const diaChiEl = document.getElementById("diaChiKhInput");
        const maKhEl = document.getElementById("maKhInput");
        const btn = document.getElementById("btnAddKhachHang");
        const statusEl = document.getElementById("addKhStatus");

        const sdt = sdtEl ? sdtEl.value.trim() : "";
        const tenKH = tenEl ? tenEl.value.trim() : "";
        const diaChiKH = diaChiEl ? diaChiEl.value.trim() : "";

        if (!sdt) {
            if (statusEl) {
                statusEl.style.color = "#b91c1c";
                statusEl.textContent = "Vui lòng nhập SĐT khách hàng.";
            }
            if (sdtEl) sdtEl.focus();
            return;
        }
        if (!tenKH) {
            if (statusEl) {
                statusEl.style.color = "#b91c1c";
                statusEl.textContent = "Vui lòng nhập tên khách hàng.";
            }
            if (tenEl) tenEl.focus();
            return;
        }

        if (btn) btn.disabled = true;
        if (statusEl) {
            statusEl.style.color = "#475569";
            statusEl.textContent = "Đang lưu khách hàng...";
        }

        try {
            const body = new URLSearchParams({
                action: "addCustomer",
                sdtKH: sdt,
                tenKH: tenKH,
                diaChiKH: diaChiKH
            });

            const res = await fetch(ctxPath + "/BanHang", {
                method: "POST",
                headers: {
                    "Content-Type": "application/x-www-form-urlencoded; charset=UTF-8"
                },
                body: body.toString()
            });

            const rawText = await res.text();
            let data = null;
            try {
                data = rawText ? JSON.parse(rawText) : null;
            } catch (parseErr) {
                throw new Error("Phản hồi từ server không phải JSON hợp lệ (HTTP " + res.status + ").");
            }

            if (!res.ok || !data || !data.ok) {
                const errMsg = (data && data.message)
                    ? String(data.message)
                    : ("Không lưu được khách hàng (HTTP " + res.status + ").");
                throw new Error(errMsg);
            }

            if (maKhEl && data.maKH) {
                maKhEl.value = String(data.maKH);
            }
            if (tenEl && data.tenKH) {
                tenEl.value = data.tenKH;
            }
            if (diaChiEl && typeof data.diaChiKH === "string") {
                diaChiEl.value = data.diaChiKH;
            }

            const normPhone = normalizePhone(sdt);
            lastMatchedSdt = normPhone;
            const existingIdx = KHACH_HANG_LIST.findIndex(k => normalizePhone(k.sdt) === normPhone);
            const khObj = {
                maKH: String(data.maKH || ""),
                sdt: data.sdtKH || sdt,
                ten: data.tenKH || tenKH,
                diaChi: data.diaChiKH != null ? data.diaChiKH : diaChiKH
            };
            if (existingIdx >= 0) {
                KHACH_HANG_LIST[existingIdx] = khObj;
            } else {
                KHACH_HANG_LIST.push(khObj);
            }

            updateKhachHangInfo();
            toggleAddKhButton(false);

            if (statusEl) {
                statusEl.style.color = "#15803d";
                statusEl.textContent = "Đã lưu khách hàng #" + data.maKH;
            }
        } catch (err) {
            if (btn) btn.disabled = false;
            const msg = (err && err.message)
                ? String(err.message)
                : (typeof err === "string" && err ? err : "Lỗi khi thêm khách hàng.");
            if (statusEl) {
                statusEl.style.color = "#b91c1c";
                statusEl.textContent = msg;
            }
        }
    }
    function updateKhachHangInfo() {
        const inputEl = document.getElementById("sdtKhInput");
        const infoEl = document.getElementById("khachHangInfo");
        const extraBox = document.getElementById("extraKhFields");
        const tenInput = document.getElementById("tenKhInput");
        const diaChiInput = document.getElementById("diaChiKhInput");
        const maKhInput = document.getElementById("maKhInput");
        if (!inputEl || !infoEl) return;
        const rawSdt = inputEl.value.trim();
        const normSdt = normalizePhone(rawSdt);
        if (!normSdt) {
            lastMatchedSdt = "";
            if (maKhInput) maKhInput.value = "";
            if (tenInput) tenInput.value = "";
            if (diaChiInput) diaChiInput.value = "";
            if (extraBox) extraBox.style.display = "none";
            toggleAddKhButton(true);
            infoEl.style.color = "#475569";
            infoEl.textContent = "Khách hàng: Khách lẻ";
            syncWelcomeVoucherAvailability(false);
            applyVoucher();
            return;
        }
        if (extraBox) extraBox.style.display = "block";
        const matched = KHACH_HANG_LIST.find(k => normalizePhone(k.sdt) === normSdt);
        if (matched) {
            if (maKhInput) maKhInput.value = matched.maKH || "";
            if (tenInput && lastMatchedSdt !== normSdt) {
                tenInput.value = matched.ten || "";
            }
            if (diaChiInput && lastMatchedSdt !== normSdt) {
                diaChiInput.value = matched.diaChi || "";
            }
            lastMatchedSdt = normSdt;
            const isReturning = EXISTING_ORDER_PHONES.includes(normSdt);
            infoEl.style.color = "#15803d";
            infoEl.textContent = "Khách quen: " + (matched.ten || "") + " (" + matched.sdt + ")"
                + (isReturning ? " — Đã có đơn trước đó" : " — Chưa có đơn");
            syncWelcomeVoucherAvailability(isReturning);
        } else {
            if (lastMatchedSdt) {
                if (tenInput) tenInput.value = "";
                if (diaChiInput) diaChiInput.value = "";
                lastMatchedSdt = "";
            }
            if (maKhInput) maKhInput.value = "";
            toggleAddKhButton(true);
            const isReturningPhone = EXISTING_ORDER_PHONES.includes(normSdt);
            infoEl.style.color = "#b45309";
            infoEl.textContent = "SĐT mới — nhập tên & địa chỉ để lưu khách hàng mới";
            syncWelcomeVoucherAvailability(isReturningPhone);
        }
        applyVoucher();
    }
    function buildVietQrUrl(amount) {
        const cleanAmount = Math.max(0, Math.round(Number(amount) || 0));
        const addInfo = encodeURIComponent("AH9 SHOES " + cleanAmount);
        const accName = encodeURIComponent(QR_CONFIG.accountName);
        return "https://img.vietqr.io/image/"
            + encodeURIComponent(QR_CONFIG.bankId) + "-"
            + encodeURIComponent(QR_CONFIG.accountNo) + "-"
            + encodeURIComponent(QR_CONFIG.template) + ".png"
            + "?amount=" + cleanAmount
            + "&addInfo=" + addInfo
            + "&accountName=" + accName;
    }
    function syncTransferHiddenField() {
        const hiddenEl = document.getElementById("chuyenKhoanThanhCongInput");
        if (hiddenEl) {
            hiddenEl.value = isTransferConfirmed ? "true" : "false";
        }
    }
    function updateCheckoutButtonAvailability() {
        const btn = document.getElementById("btnCheckout");
        const ptttEl = document.getElementById("phuongThucSelect");
        if (!btn) return;
        if (CART_ITEM_COUNT <= 0) {
            btn.disabled = true;
            return;
        }
        const isTransfer = ptttEl && ptttEl.value === "Chuyển khoản";
        btn.disabled = isTransfer ? !isTransferConfirmed : false;
    }
    function renderTransferStatusUi() {
        const statusEl = document.getElementById("qrTransferStatus");
        if (!statusEl) return;
        if (isTransferConfirmed) {
            statusEl.style.background = "#dcfce7";
            statusEl.style.color = "#166534";
            statusEl.style.borderColor = "#86efac";
            statusEl.textContent = "Chuyển khoản thành công! Bạn có thể bấm nút Thanh toán.";
        } else {
            statusEl.style.background = "#fef3c7";
            statusEl.style.color = "#92400e";
            statusEl.style.borderColor = "#fcd34d";
            statusEl.textContent = "Trạng thái: Chờ quét mã và xác nhận chuyển khoản...";
        }
    }
    function confirmTransferSuccess() {
        const ptttEl = document.getElementById("phuongThucSelect");
        if (!ptttEl || ptttEl.value !== "Chuyển khoản") return;
        isTransferConfirmed = true;
        syncTransferHiddenField();
        renderTransferStatusUi();
        updateCheckoutButtonAvailability();
    }
    function resetTransferConfirmation() {
        isTransferConfirmed = false;
        syncTransferHiddenField();
        renderTransferStatusUi();
        updateCheckoutButtonAvailability();
    }
    function toggleQrBox() {
        const selectEl = document.getElementById("phuongThucSelect");
        const qrBox = document.getElementById("qrPaymentBox");
        const qrImg = document.getElementById("qrCodeImg");
        const qrFallback = document.getElementById("qrFallbackText");
        const qrAmountText = document.getElementById("qrAmountText");
        const qrContentText = document.getElementById("qrContentText");
        if (!selectEl || !qrBox) return;
        const isTransfer = selectEl.value === "Chuyển khoản";
        qrBox.style.display = isTransfer ? "block" : "none";
        if (isTransfer) {
            const amountInt = Math.max(0, Math.round(Number(currentThanhToan) || 0));
            if (lastQrAmount !== null && lastQrAmount !== amountInt) {
                isTransferConfirmed = false;
            }
            lastQrAmount = amountInt;
            if (qrImg) {
                if (qrFallback) qrFallback.style.display = "none";
                qrImg.style.display = "inline-block";
                qrImg.src = buildVietQrUrl(amountInt);
            }
            if (qrAmountText) {
                qrAmountText.textContent = "Số tiền chuyển khoản: " + formatVnd(amountInt);
            }
            if (qrContentText) {
                qrContentText.textContent = "Nội dung: AH9 SHOES " + amountInt;
            }
            syncTransferHiddenField();
            renderTransferStatusUi();
        } else {
            isTransferConfirmed = false;
            lastQrAmount = null;
            syncTransferHiddenField();
        }
        updateTienThua();
        updateCheckoutButtonAvailability();
    }
    function applyVoucher() {
        const selectEl = document.getElementById("maGiamGiaSelect");
        const msgEl = document.getElementById("voucherMsg");
        const giamEl = document.getElementById("tienGiamText");
        const tongEl = document.getElementById("tongThanhToanText");
        if (!selectEl || !giamEl || !tongEl) return;
        let selectedOpt = selectEl.options[selectEl.selectedIndex];
        let code = (selectEl.value || "").trim();
        if (selectedOpt && (selectedOpt.disabled || !code)) {
            const wasDisabled = Boolean(selectedOpt.disabled && code);
            selectEl.value = "";
            code = "";
            selectedOpt = selectEl.options[0];
            currentThanhToan = rawTamTinh;
            giamEl.textContent = "-0₫";
            tongEl.textContent = formatVnd(rawTamTinh);
            if (msgEl) {
                if (wasDisabled) {
                    msgEl.style.color = "#b91c1c";
                    msgEl.textContent = "Mã giảm giá này không áp dụng được cho khách hàng/đơn hàng hiện tại.";
                } else {
                    msgEl.style.color = "#64748b";
                    msgEl.textContent = "Chưa áp dụng mã giảm giá.";
                }
            }
            toggleQrBox();
            return;
        }
        if (!code || !selectedOpt) {
            currentThanhToan = rawTamTinh;
            giamEl.textContent = "-0₫";
            tongEl.textContent = formatVnd(rawTamTinh);
            if (msgEl) {
                msgEl.style.color = "#64748b";
                msgEl.textContent = "Chưa áp dụng mã giảm giá.";
            }
            toggleQrBox();
            return;
        }
        const trangThai = (selectedOpt.dataset.trangthai || "").trim();
        if (trangThai !== "Đang diễn ra" && trangThai !== "Đang áp dụng") {
            selectedOpt.disabled = true;
            selectEl.value = "";
            currentThanhToan = rawTamTinh;
            giamEl.textContent = "-0₫";
            tongEl.textContent = formatVnd(rawTamTinh);
            if (msgEl) {
                msgEl.style.color = "#b91c1c";
                msgEl.textContent = "Mã giảm giá này đã hết hạn hoặc ngừng áp dụng.";
            }
            toggleQrBox();
            return;
        }
        const ton = Number(selectedOpt.dataset.ton || 0);
        const percent = Number(selectedOpt.dataset.percent || 0);
        if (ton <= 0 || percent <= 0 || !Number.isFinite(percent)) {
            selectedOpt.disabled = true;
            selectEl.value = "";
            currentThanhToan = rawTamTinh;
            giamEl.textContent = "-0₫";
            tongEl.textContent = formatVnd(rawTamTinh);
            if (msgEl) {
                msgEl.style.color = "#b91c1c";
                msgEl.textContent = "Mã giảm giá này không thể sử dụng.";
            }
            toggleQrBox();
            return;
        }
        const giam = Math.max(0, Math.min(rawTamTinh, (rawTamTinh * Math.min(100, percent)) / 100));
        const thanhToan = Math.max(0, rawTamTinh - giam);
        currentThanhToan = thanhToan;
        giamEl.textContent = "-" + formatVnd(giam);
        tongEl.textContent = formatVnd(thanhToan);
        if (msgEl) {
            msgEl.style.color = "#166534";
            msgEl.textContent = "Đã áp dụng mã " + code + " (giảm " + formatVnd(giam) + ").";
        }
        toggleQrBox();
    }
    function validateCheckoutForm() {
        if (CART_ITEM_COUNT <= 0) {
            alert("Giỏ hàng đang trống, vui lòng thêm sản phẩm trước khi thanh toán.");
            return false;
        }
        applyVoucher();
        syncTransferHiddenField();
        const ptttEl = document.getElementById("phuongThucSelect");
        const isTransfer = ptttEl && ptttEl.value === "Chuyển khoản";
        if (isTransfer && !isTransferConfirmed) {
            alert("Vui lòng quét mã QR và xác nhận chuyển khoản thành công trước khi bấm Thanh toán.");
            updateCheckoutButtonAvailability();
            return false;
        }
        const khachDuaInput = document.getElementById("tienKhachDuaInput");
        const rawVal = khachDuaInput ? khachDuaInput.value.trim() : "";
        const khachDua = rawVal === "" ? 0 : Number(rawVal);
        if (!isTransfer && currentThanhToan > 0) {
            if (rawVal === "" || !Number.isFinite(khachDua) || khachDua < currentThanhToan) {
                alert("Vui lòng nhập tiền khách đưa ít nhất bằng tổng tiền thanh toán (" + formatVnd(currentThanhToan) + ").");
                if (khachDuaInput) khachDuaInput.focus();
                return false;
            }
        }
        const btn = document.getElementById("btnCheckout");
        if (btn) {
            btn.disabled = true;
            btn.textContent = "Đang xử lý thanh toán...";
        }
        return true;
    }
    function openInvoicePopup() {
        const modal = document.getElementById("invoicePopupModal");
        if (modal) modal.classList.add("show");
    }
    function closeInvoicePopup() {
        const modal = document.getElementById("invoicePopupModal");
        if (modal) modal.classList.remove("show");
    }
    function inHoaDon() {
        window.print();
    }
    updateKhachHangInfo();
    applyVoucher();
    toggleQrBox();
</script>
</body>
</html>
