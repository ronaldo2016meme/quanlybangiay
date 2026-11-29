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
        body {
            font-family: Arial, sans-serif;
            margin: 0;
            background-color: #eef2f6;
            color: #132232;
            display: flex;
            min-height: 100vh;
        }
        .main-wrapper { flex: 1; display: flex; flex-direction: column; min-width: 0; }
        .topbar {
            background-color: #ffffff; padding: 14px 28px; border-bottom: 1px solid #dce3ec;
            display: flex; justify-content: space-between; align-items: center; gap: 12px; flex-wrap: wrap;
        }
        .topbar h2 { margin: 0; font-size: 18px; color: #132232; }
        .revenue-pill {
            background: #eff6ff; border: 1px solid #bfdbfe; color: #1e40af;
            padding: 7px 14px; border-radius: 999px; font-size: 13px; font-weight: 700;
        }
        .container { max-width: 1420px; width: 100%; margin: 20px auto; padding: 0 24px; }

        .pos-grid {
            display: grid;
            grid-template-columns: 1.85fr 1fr;
            gap: 22px;
            align-items: start;
        }
        .card-box {
            background: #ffffff;
            border-radius: 12px;
            padding: 20px;
            box-shadow: 0 4px 14px rgba(19, 34, 50, 0.06);
        }
        .search-bar { display: flex; gap: 8px; margin-bottom: 16px; }
        .search-bar input {
            flex: 1; padding: 9px 12px; border: 1px solid #cbd5e1; border-radius: 8px; font-size: 13px;
        }

        .shoe-grid {
            display: grid;
            grid-template-columns: repeat(auto-fill, minmax(235px, 1fr));
            gap: 18px;
        }
        .shoe-card {
            background: #ffffff;
            border: 1px solid #e2e8f0;
            border-radius: 10px;
            padding: 12px;
            display: flex;
            flex-direction: column;
            justify-content: space-between;
        }
        .shoe-img-wrap {
            width: 100%;
            aspect-ratio: 1 / 1;
            background-color: #f4f4f4;
            border-radius: 8px;
            display: flex;
            align-items: center;
            justify-content: center;
            overflow: hidden;
            margin-bottom: 10px;
        }
        .shoe-img-wrap img {
            width: 100%;
            height: 100%;
            object-fit: contain;
            padding: 10px;
            display: block;
        }
        .shoe-status-out { color: #d9381e; font-size: 12px; font-weight: 700; margin-bottom: 4px; }
        .shoe-status-in { color: #15803d; font-size: 12px; font-weight: 700; margin-bottom: 4px; }
        .shoe-title { font-size: 14px; font-weight: 700; color: #111111; margin: 0 0 6px; line-height: 1.35; }
        .shoe-price { font-size: 14px; font-weight: 700; color: #111111; margin: 8px 0 10px; }

        .variant-selectors { display: grid; grid-template-columns: 1fr 1fr; gap: 6px; margin-bottom: 6px; }
        .variant-select {
            width: 100%; padding: 6px 8px; border: 1px solid #cbd5e1; border-radius: 6px;
            font-size: 12px; background-color: #ffffff; color: #132232;
        }

        .stepper-box { display: flex; align-items: center; gap: 6px; }
        .stepper-btn {
            width: 30px; height: 30px; border: 1px solid #cbd5e1; background-color: #f8fafc;
            color: #132232; border-radius: 6px; font-size: 15px; font-weight: 700; cursor: pointer; line-height: 1;
        }
        .stepper-btn:hover:not(:disabled) { background-color: #e2e8f0; }
        .stepper-btn:disabled { opacity: 0.45; cursor: not-allowed; }
        .stepper-qty {
            width: 42px; height: 30px; text-align: center; border: 1px solid #cbd5e1;
            border-radius: 6px; font-size: 13px; font-weight: 600;
        }

        table { width: 100%; border-collapse: collapse; font-size: 13px; }
        th, td { padding: 10px 8px; border-bottom: 1px solid #e2e8f0; text-align: left; }
        th { background-color: #132232; color: #ffffff; font-weight: 600; }
        .cart-thumb {
            width: 46px; height: 46px; object-fit: contain; background: #f4f4f4;
            border-radius: 6px; border: 1px solid #e2e8f0; display: block;
        }
        .btn-primary {
            padding: 7px 12px; background-color: #2563eb; color: #ffffff; border: none;
            border-radius: 8px; cursor: pointer; font-weight: bold; font-size: 12px;
        }
        .btn-primary:hover:not(:disabled) { background-color: #1d4ed8; }
        .btn-primary:disabled { background-color: #94a3b8; cursor: not-allowed; }
        .btn-danger {
            padding: 5px 10px; background-color: #dc2626; color: #ffffff; border: none;
            border-radius: 6px; cursor: pointer; font-size: 12px;
        }
        .qty-input { width: 52px; padding: 5px 6px; border: 1px solid #cbd5e1; border-radius: 6px; font-size: 12px; }
        .summary-box { margin-top: 12px; padding-top: 12px; border-top: 1px solid #e2e8f0; font-size: 13px; }
        .summary-line { display: flex; justify-content: space-between; align-items: center; margin-bottom: 7px; }
        .total-row {
            margin-top: 8px; padding-top: 10px; border-top: 1px solid #e2e8f0;
            display: flex; justify-content: space-between; align-items: center;
            font-size: 16px; font-weight: 700; color: #132232;
        }
        .qr-box {
            display: none;
            margin-bottom: 12px;
            padding: 12px;
            border: 1px dashed #2563eb;
            border-radius: 10px;
            background: #f8fafc;
            text-align: center;
        }
        .qr-box img {
            width: 176px;
            height: 176px;
            object-fit: contain;
            background: #ffffff;
            padding: 6px;
            border-radius: 8px;
            border: 1px solid #e2e8f0;
            display: inline-block;
        }
        .alert-ok {
            background: #dcfce7; border: 1px solid #86efac; color: #166534;
            padding: 12px 16px; border-radius: 10px; margin-bottom: 16px;
            display: flex; justify-content: space-between; align-items: center; flex-wrap: wrap; gap: 8px;
            font-size: 13px; font-weight: 600;
        }
        .alert-err {
            background: #fee2e2; border: 1px solid #fca5a5; color: #991b1b;
            padding: 12px 16px; border-radius: 10px; margin-bottom: 16px;
            font-size: 13px; font-weight: 600;
        }
        @media (max-width: 1024px) { .pos-grid { grid-template-columns: 1fr; } }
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
                    Thanh toán thành công, đã tạo hóa đơn và cập nhật tồn kho!
                    <c:if test="${not empty doanhThuVuaBan}">
                        Đơn hàng: <strong><fmt:formatNumber value="${doanhThuVuaBan}" pattern="#,##0"/> đ</strong>
                    </c:if>
                </div>
                <a href="${pageContext.request.contextPath}/DoanhThu" style="color:#166534; font-weight:bold; text-decoration:underline;">Xem thống kê doanh thu →</a>
            </div>
        </c:if>

        <c:if test="${not empty param.error}">
            <div class="alert-err">
                <c:choose>
                    <c:when test="${param.error == 'kh'}">Không tìm thấy khách hàng với số điện thoại vừa nhập!</c:when>
                    <c:when test="${param.error == 'voucher'}">Mã giảm giá không tồn tại, đã hết hạn hoặc hết lượt sử dụng!</c:when>
                    <c:otherwise>Thanh toán thất bại (kiểm tra lại tồn kho, SĐT khách hàng, mã giảm giá hoặc dữ liệu hóa đơn).</c:otherwise>
                </c:choose>
            </div>
        </c:if>

        <div class="pos-grid">
            <div class="card-box">
                <form action="${pageContext.request.contextPath}/BanHang" method="GET" class="search-bar">
                    <input type="text" name="keyword" value="${param.keyword}" placeholder="Tìm tên giày, màu sắc, size...">
                    <button type="submit" class="btn-primary">Tìm</button>
                </form>

                <div class="shoe-grid">
                    <c:forEach items="${listNhomSanPham}" var="grp">
                        <c:set var="firstBt" value="${grp.bienThes[0]}" />
                        <c:set var="defaultImg" value="${not empty grp.anhMacDinh ? grp.anhMacDinh : 'AH9.png'}" />

                        <div class="shoe-card" data-sp-id="${grp.maSP}" data-default-img="${defaultImg}">
                            <form action="${pageContext.request.contextPath}/BanHang" method="POST">
                                <input type="hidden" name="action" value="addToCart">
                                <input type="hidden" name="maSP" value="${grp.maSP}">
                                <input type="hidden" name="anhMau" class="js-anh-mau-input" value="${defaultImg}">

                                <div class="shoe-img-wrap">
                                    <img class="js-card-img"
                                         src="${pageContext.request.contextPath}/img/${defaultImg}"
                                         alt="${grp.tenSP}"
                                         onerror="this.src='${pageContext.request.contextPath}/img/AH9.png';">
                                </div>

                                <div class="js-status-text ${firstBt.soLuongTon <= 0 ? 'shoe-status-out' : 'shoe-status-in'}">
                                    <c:choose>
                                        <c:when test="${firstBt.soLuongTon <= 0}">Sold Out</c:when>
                                        <c:otherwise>Còn ${firstBt.soLuongTon} đôi</c:otherwise>
                                    </c:choose>
                                </div>

                                <div class="shoe-title">${grp.tenSP}</div>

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
                                    <button type="submit" class="btn-primary js-add-btn" style="flex:1;height:30px;padding:0 8px;" ${firstBt.soLuongTon <= 0 ? 'disabled' : ''}>Thêm</button>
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
                </div>
            </div>

            <div class="card-box">
                <h3 style="margin-top:0;">Giỏ Hàng (${fn:length(gioHang)})</h3>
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
                                <strong>${item.sanPhamChiTiet.sanPham.tenSP}</strong><br>
                                <small>Size ${item.sanPhamChiTiet.size.tenSize} - ${item.sanPhamChiTiet.mauSac.tenMau}</small>
                            </td>
                            <td>
                                <form action="${pageContext.request.contextPath}/BanHang" method="POST" class="stepper-box" style="gap:3px;">
                                    <input type="hidden" name="action" value="updateQty">
                                    <input type="hidden" name="maSPCT" value="${item.sanPhamChiTiet.maSPCT}">
                                    <button type="button" class="stepper-btn" style="width:24px;height:24px;font-size:13px;" onclick="adjustCartQty(this, -1)">-</button>
                                    <input type="number" name="soLuong" value="${item.soLuong}" min="0"
                                           max="${item.sanPhamChiTiet.soLuongTon}" class="qty-input"
                                           onchange="this.form.submit()">
                                    <button type="button" class="stepper-btn" style="width:24px;height:24px;font-size:13px;" onclick="adjustCartQty(this, 1)">+</button>
                                </form>
                            </td>
                            <td><fmt:formatNumber value="${item.thanhTien}" type="number" groupingUsed="true"/>₫</td>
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
                        <tr><td colspan="5" style="text-align:center;color:#64748b;">Giỏ hàng đang trống</td></tr>
                    </c:if>
                    </tbody>
                </table>

                <form action="${pageContext.request.contextPath}/BanHang" method="POST" style="margin-top:14px;">
                    <input type="hidden" name="action" value="checkout">

                    <div style="margin-bottom:10px;">
                        <label style="font-size:12px;font-weight:600;display:block;margin-bottom:4px;">SĐT khách hàng (tùy chọn)</label>
                        <input type="text" id="sdtKhInput" name="sdtKH" value="${param.sdtKH}"
                               placeholder="Nhập SĐT khách hàng (để trống nếu khách lẻ)"
                               oninput="updateKhachHangInfo()"
                               style="width:100%;padding:8px;border:1px solid #cbd5e1;border-radius:8px;font-size:13px;">
                        <div id="khachHangInfo" style="font-size:12px;margin-top:4px;font-weight:600;color:#475569;">
                            Khách hàng: Khách lẻ
                        </div>
                    </div>

                    <div style="margin-bottom:10px;">
                        <label style="font-size:12px;font-weight:600;display:block;margin-bottom:4px;">Mã giảm giá</label>
                        <select id="maGiamGiaSelect" name="maGiamGia" onchange="applyVoucher()"
                                style="width:100%;padding:8px;border:1px solid #cbd5e1;border-radius:8px;font-size:13px;background:#ffffff;color:#132232;">
                            <option value="">-- Không áp dụng mã giảm giá --</option>
                            <c:forEach items="${listMaGiamGia}" var="v">
                                <option value="${v.maCode}"
                                        data-percent="${not empty v.phanTramGiam ? v.phanTramGiam : 0}"
                                        data-ton="${not empty v.soLuongTon ? v.soLuongTon : 0}"
                                    ${maGiamGiaCode == v.maCode ? 'selected' : ''}>
                                        ${v.maCode} - Giảm ${v.phanTramGiam}%
                                    <c:if test="${not empty v.tenMGG}"> (${v.tenMGG})</c:if>
                                </option>
                            </c:forEach>
                        </select>
                        <div id="voucherMsg" style="font-size:12px;margin-top:4px;color:#64748b;">Chưa áp dụng mã giảm giá.</div>
                    </div>

                    <div style="margin-bottom:10px;">
                        <label style="font-size:12px;font-weight:600;display:block;margin-bottom:4px;">Phương thức thanh toán</label>
                        <select id="phuongThucSelect" name="phuongThucThanhToan" onchange="toggleQrBox()"
                                style="width:100%;padding:8px;border:1px solid #cbd5e1;border-radius:8px;font-size:13px;background:#ffffff;color:#132232;">
                            <option value="Tiền mặt">Tiền mặt</option>
                            <option value="Chuyển khoản">Chuyển khoản</option>
                        </select>
                    </div>

                    <div id="qrPaymentBox" class="qr-box">
                        <div style="font-size:12px;font-weight:700;color:#1e40af;margin-bottom:8px;">Quét mã QR chuyển khoản</div>
                        <img id="qrCodeImg"
                             src=""
                             alt="Mã QR chuyển khoản"
                             onerror="this.style.display='none'; document.getElementById('qrFallbackText').style.display='block';">
                        <div id="qrFallbackText" style="display:none;font-size:12px;color:#991b1b;margin-top:6px;">
                            Không tải được ảnh QR. Kiểm tra lại kết nối hoặc cấu hình tài khoản ngân hàng.
                        </div>
                        <div id="qrAmountText" style="font-size:12px;color:#132232;margin-top:8px;font-weight:600;"></div>
                        <div id="qrContentText" style="font-size:11px;color:#475569;margin-top:2px;"></div>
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
                            <span id="tongThanhToanText" style="color:#2563eb;">
                                <fmt:formatNumber value="${not empty tongThanhToan ? tongThanhToan : tongTien}" type="number" groupingUsed="true"/>₫
                            </span>
                        </div>
                    </div>

                    <button type="submit" class="btn-primary" style="width:100%;padding:11px;margin-top:14px;font-size:14px;" ${empty gioHang ? 'disabled' : ''}>
                        Thanh Toán &amp; Xuất Hóa Đơn
                    </button>
                </form>
            </div>
        </div>
    </div>
</div>

<script>
    const ctxPath = "${pageContext.request.contextPath}";

    // Đổi các giá trị này thành tài khoản ngân hàng nhận tiền của cửa hàng
    const QR_CONFIG = {
        bankId: "MB",
        accountNo: "0123456789",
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

        const selectedMauId = mauSelect ? mauSelect.value : "";
        const selectedSizeId = sizeSelect ? sizeSelect.value : "";
        const selectedMauOption = mauSelect ? mauSelect.options[mauSelect.selectedIndex] : null;
        const mauName = selectedMauOption ? (selectedMauOption.dataset.mauName || selectedMauOption.textContent) : "";
        const colorSlug = toColorSlug(mauName);

        const defaultImg = (card.dataset.defaultImg || "AH9.png").trim();
        const { base, ext } = splitBaseAndExt(defaultImg);
        const exts = [ext, ".jpg", ".png", ".webp", ".jpeg"].filter((v, i, arr) => v && arr.indexOf(v) === i);

        const candidates = [];
        if (colorSlug) {
            exts.forEach(e => candidates.push(base + "_" + colorSlug + e));
        }
        candidates.push(defaultImg);

        tryLoadImageCandidates(
            candidates, 0,
            function (foundFile) {
                imgEl.src = ctxPath + "/img/" + encodeURIComponent(foundFile);
                if (anhMauInput) anhMauInput.value = foundFile;
            },
            function () {
                imgEl.src = ctxPath + "/img/" + encodeURIComponent(defaultImg);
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
            sdt: "${fn:escapeXml(kh.sdt)}",
            ten: "${fn:escapeXml(kh.hoTen)}"
        }<c:if test="${!st.last}">,</c:if>
        </c:forEach>
    ];

    const rawTamTinh = Number("${not empty tongTien ? tongTien : 0}");
    let currentThanhToan = Number("${not empty tongThanhToan ? tongThanhToan : tongTien}");

    function formatVnd(num) {
        return Math.max(0, Math.round(num)).toLocaleString("vi-VN") + "₫";
    }

    function updateKhachHangInfo() {
        const inputEl = document.getElementById("sdtKhInput");
        const infoEl = document.getElementById("khachHangInfo");
        if (!inputEl || !infoEl) return;

        const sdt = inputEl.value.trim();
        if (!sdt) {
            infoEl.style.color = "#475569";
            infoEl.textContent = "Khách hàng: Khách lẻ";
            return;
        }

        const matched = KHACH_HANG_LIST.find(k => (k.sdt || "").trim() === sdt);
        if (matched) {
            infoEl.style.color = "#15803d";
            infoEl.textContent = "Khách hàng: " + matched.ten + " (" + matched.sdt + ")";
        } else {
            infoEl.style.color = "#b45309";
            infoEl.textContent = "Chưa tìm thấy khách hàng với SĐT này";
        }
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
        }
    }

    function applyVoucher() {
        const selectEl = document.getElementById("maGiamGiaSelect");
        const msgEl = document.getElementById("voucherMsg");
        const giamEl = document.getElementById("tienGiamText");
        const tongEl = document.getElementById("tongThanhToanText");
        if (!selectEl || !giamEl || !tongEl) return;

        const selectedOpt = selectEl.options[selectEl.selectedIndex];
        const code = (selectEl.value || "").trim();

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

        const percent = Number(selectedOpt.dataset.percent || 0);
        const giam = Math.min(rawTamTinh, (rawTamTinh * percent) / 100);
        const thanhToan = rawTamTinh - giam;
        currentThanhToan = thanhToan;

        giamEl.textContent = "-" + formatVnd(giam);
        tongEl.textContent = formatVnd(thanhToan);
        if (msgEl) {
            msgEl.style.color = "#166534";
            msgEl.textContent = "Đã áp dụng mã " + code + " (giảm " + formatVnd(giam) + ").";
        }
        toggleQrBox();
    }

    updateKhachHangInfo();
    applyVoucher();
    toggleQrBox();
</script>
</body>
</html>