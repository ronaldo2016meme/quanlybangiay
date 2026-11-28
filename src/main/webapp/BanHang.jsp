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
        .role-badge { color: #9fb3c8; font-size: 12px; }
        .logout-link { display: inline-block; margin-top: 8px; color: #60a5fa; text-decoration: none; font-weight: bold; }

        .main-wrapper { flex: 1; display: flex; flex-direction: column; min-width: 0; }
        .topbar {
            background-color: #ffffff; padding: 14px 28px; border-bottom: 1px solid #dce3ec;
            display: flex; justify-content: space-between; align-items: center; gap: 12px;
        }
        .topbar h2 { margin: 0; font-size: 18px; }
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
        .shoe-status-out {
            color: #d9381e;
            font-size: 12px;
            font-weight: 700;
            margin-bottom: 4px;
        }
        .shoe-status-in {
            color: #15803d;
            font-size: 12px;
            font-weight: 700;
            margin-bottom: 4px;
        }
        .shoe-title {
            font-size: 14px;
            font-weight: 700;
            color: #111111;
            margin: 0 0 6px;
            line-height: 1.35;
        }
        .shoe-price {
            font-size: 14px;
            font-weight: 700;
            color: #111111;
            margin: 8px 0 10px;
        }

        /* Bộ chọn Màu & Size ngay trong từng ô sản phẩm */
        .variant-selectors {
            display: grid;
            grid-template-columns: 1fr 1fr;
            gap: 6px;
            margin-bottom: 6px;
        }
        .variant-select {
            width: 100%;
            padding: 6px 8px;
            border: 1px solid #cbd5e1;
            border-radius: 6px;
            font-size: 12px;
            background-color: #ffffff;
            color: #132232;
        }

        .stepper-box {
            display: flex;
            align-items: center;
            gap: 6px;
        }
        .stepper-btn {
            width: 30px;
            height: 30px;
            border: 1px solid #cbd5e1;
            background-color: #f8fafc;
            color: #132232;
            border-radius: 6px;
            font-size: 15px;
            font-weight: 700;
            cursor: pointer;
            line-height: 1;
        }
        .stepper-btn:hover:not(:disabled) { background-color: #e2e8f0; }
        .stepper-btn:disabled { opacity: 0.45; cursor: not-allowed; }
        .stepper-qty {
            width: 42px;
            height: 30px;
            text-align: center;
            border: 1px solid #cbd5e1;
            border-radius: 6px;
            font-size: 13px;
            font-weight: 600;
        }

        table { width: 100%; border-collapse: collapse; font-size: 13px; }
        th, td { padding: 10px 8px; border-bottom: 1px solid #e2e8f0; text-align: left; }
        th { background-color: #132232; color: #ffffff; font-weight: 600; }
        .cart-thumb {
            width: 46px;
            height: 46px;
            object-fit: contain;
            background: #f4f4f4;
            border-radius: 6px;
            border: 1px solid #e2e8f0;
            display: block;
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
        .total-row {
            margin-top: 14px; padding-top: 12px; border-top: 1px solid #e2e8f0;
            display: flex; justify-content: space-between; align-items: center;
            font-size: 16px; font-weight: 700; color: #132232;
        }
        .alert-ok {
            background: #dcfce7; border: 1px solid #86efac; color: #166534;
            padding: 10px 14px; border-radius: 8px; margin-bottom: 14px; font-size: 13px; font-weight: 600;
        }
        .alert-err {
            background: #fee2e2; border: 1px solid #fca5a5; color: #991b1b;
            padding: 10px 14px; border-radius: 8px; margin-bottom: 14px; font-size: 13px; font-weight: 600;
        }
        @media (max-width: 1024px) { .pos-grid { grid-template-columns: 1fr; } }
    </style>
</head>
<body>
<c:set var="chucVu" value="${fn:toLowerCase(sessionScope.userLogin.tenChucVu)}" />
<c:set var="isQuanLy" value="${fn:contains(chucVu, 'quản lý') or fn:contains(chucVu, 'quan ly') or fn:contains(chucVu, 'admin')}" />

<div class="main-wrapper">
    <div class="topbar">
        <h2>Bán Hàng Tại Quầy</h2>
    </div>
    <div class="container">
        <c:if test="${param.paid == '1'}">
            <div class="alert-ok">Thanh toán thành công, đã tạo hóa đơn và cập nhật tồn kho!</div>
        </c:if>
        <c:if test="${param.error == '1'}">
            <div class="alert-err">Thanh toán thất bại (kiểm tra lại tồn kho hoặc dữ liệu hóa đơn).</div>
        </c:if>

        <div class="pos-grid">
            <%-- Vùng trái: mỗi ô sản phẩm có chọn Màu + Size và đổi ảnh theo màu --%>
            <div class="card-box">
                <form action="${pageContext.request.contextPath}/BanHang" method="GET" class="search-bar">
                    <input type="text" name="keyword" value="${param.keyword}" placeholder="Tìm tên giày, màu sắc, size...">
                    <button type="submit" class="btn-primary">Tìm</button>
                </form>

                <div class="shoe-grid">
                    <c:forEach items="${listNhomSanPham}" var="grp">
                        <%-- Lấy biến thể đầu tiên để hiển thị thông tin ban đầu --%>
                        <c:set var="firstBt" value="${grp.bienThes[0]}" />
                        <c:set var="defaultImg" value="${not empty grp.anhMacDinh ? grp.anhMacDinh : 'AH9.png'}" />

                        <div class="shoe-card" data-sp-id="${grp.maSP}" data-default-img="${defaultImg}">
                            <form action="${pageContext.request.contextPath}/BanHang" method="POST">
                                <input type="hidden" name="action" value="addToCart">
                                <input type="hidden" name="maSP" value="${grp.maSP}">
                                <input type="hidden" name="anhMau" class="js-anh-mau-input" value="${defaultImg}">

                                    <%-- Ảnh trên ô: đổi ngay khi chọn màu khác --%>
                                <div class="shoe-img-wrap">
                                    <img class="js-card-img"
                                         src="${pageContext.request.contextPath}/img/${defaultImg}"
                                         alt="${grp.tenSP}"
                                         onerror="this.src='${pageContext.request.contextPath}/img/AH9.png';">
                                </div>

                                    <%-- Trạng thái & giá theo biến thể đang chọn --%>
                                <div class="js-status-text ${firstBt.soLuongTon <= 0 ? 'shoe-status-out' : 'shoe-status-in'}">
                                    <c:choose>
                                        <c:when test="${firstBt.soLuongTon <= 0}">Sold Out</c:when>
                                        <c:otherwise>Còn ${firstBt.soLuongTon} đôi</c:otherwise>
                                    </c:choose>
                                </div>

                                <div class="shoe-title">${grp.tenSP}</div>

                                    <%-- Chọn Màu và Size ngay trên ô --%>
                                <div class="variant-selectors">
                                    <select name="maMau" class="variant-select js-mau-select" onchange="syncCardVariant(this)">
                                        <c:forEach items="${grp.listMau}" var="m">
                                            <c:set var="mauLower" value="${fn:toLowerCase(m.tenMau)}" />
                                            <%-- Map tên file ảnh theo màu: nếu có file <tên_không_dấu>.jpg / .png sẽ đổi theo màu, fallback về ảnh sản phẩm --%>
                                            <option value="${m.maMau}" data-mau-name="${mauLower}">
                                                    ${m.tenMau}
                                            </option>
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

                                    <%-- Tăng / giảm số lượng + nút Thêm vào giỏ --%>
                                <div class="stepper-box">
                                    <button type="button" class="stepper-btn js-minus-btn"
                                            onclick="changeCardQty(this, -1)"
                                        ${firstBt.soLuongTon <= 0 ? 'disabled' : ''}>-</button>

                                    <input type="number" name="soLuong"
                                           value="${firstBt.soLuongTon > 0 ? 1 : 0}"
                                           min="${firstBt.soLuongTon > 0 ? 1 : 0}"
                                           max="${firstBt.soLuongTon}"
                                           class="stepper-qty js-qty-input" readonly>

                                    <button type="button" class="stepper-btn js-plus-btn"
                                            onclick="changeCardQty(this, 1)"
                                        ${firstBt.soLuongTon <= 0 ? 'disabled' : ''}>+</button>

                                    <button type="submit" class="btn-primary js-add-btn"
                                            style="flex:1;height:30px;padding:0 8px;"
                                        ${firstBt.soLuongTon <= 0 ? 'disabled' : ''}>
                                        Thêm
                                    </button>
                                </div>
                            </form>

                                <%-- Lưu toàn bộ biến thể của sản phẩm dạng data-attributes để JS tra giá/tồn/ảnh khi đổi Màu hoặc Size --%>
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

            <%-- Vùng phải: giỏ hàng hiển thị ảnh màu đã chọn + tăng/giảm SL + thanh toán --%>
            <div class="card-box">
                <h3 style="margin-top:0;">Giỏ Hàng</h3>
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
                                    <button type="button" class="stepper-btn" style="width:24px;height:24px;font-size:13px;"
                                            onclick="adjustCartQty(this, -1)">-</button>
                                    <input type="number" name="soLuong" value="${item.soLuong}" min="0"
                                           max="${item.sanPhamChiTiet.soLuongTon}" class="qty-input"
                                           onchange="this.form.submit()">
                                    <button type="button" class="stepper-btn" style="width:24px;height:24px;font-size:13px;"
                                            onclick="adjustCartQty(this, 1)">+</button>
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
                        <label style="font-size:12px;font-weight:600;display:block;margin-bottom:4px;">Mã khách hàng (tùy chọn)</label>
                        <input type="number" name="maKH" min="1" placeholder="Để trống nếu khách lẻ" style="width:100%;padding:8px;border:1px solid #cbd5e1;border-radius:8px;font-size:13px;">
                    </div>
                    <div class="total-row">
                        <span>Tổng cộng:</span>
                        <span style="color:#2563eb;"><fmt:formatNumber value="${tongTien}" type="number" groupingUsed="true"/>₫</span>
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

    // Mở/đóng menu con Thuộc tính sản phẩm
    const thuocTinhToggle = document.getElementById("thuocTinhToggle");
    const thuocTinhSubmenu = document.getElementById("thuocTinhSubmenu");
    if (thuocTinhToggle && thuocTinhSubmenu) {
        thuocTinhToggle.addEventListener("click", function () {
            thuocTinhToggle.classList.toggle("open");
            thuocTinhSubmenu.classList.toggle("open");
        });
    }

    // Quy đổi tên màu tiếng Việt / phổ biến sang tên tiếng Anh khớp file trong webapp/img
    const COLOR_EN_MAP = {
        "den": "black",
        "black": "black",
        "trang": "white",
        "white": "white",
        "do": "red",
        "red": "red",
        "vang": "gold",
        "vang_gold": "gold",
        "gold": "gold",
        "xanh": "blue",
        "xanh_duong": "blue",
        "blue": "blue",
        "xam": "grey",
        "gray": "grey",
        "grey": "grey"
    };

    // Chuyển tên màu thành slug không dấu và ánh xạ sang tên tiếng Anh nếu có
    function toColorSlug(str) {
        const rawSlug = (str || "")
            .normalize("NFD")
            .replace(/[\u0300-\u036f]/g, "")
            .replace(/đ/g, "d").replace(/Đ/g, "D")
            .toLowerCase()
            .trim()
            .replace(/[^a-z0-9]+/g, "_")
            .replace(/^_|_$/g, "");

        return COLOR_EN_MAP[rawSlug] || rawSlug;
    }

    // Tách tên gốc và đuôi ảnh; nếu tên ảnh gốc có hậu tố màu cũ thì cắt bỏ để ghép màu mới
    function splitBaseAndExt(fileName) {
        const clean = (fileName || "AH9.png").trim();
        const dotIdx = clean.lastIndexOf(".");
        const ext = dotIdx >= 0 ? clean.slice(dotIdx) : ".jpg";
        let base = dotIdx >= 0 ? clean.slice(0, dotIdx) : clean;

        const knownSuffixes = [
            "_black", "_white", "_red", "_gold", "_blue", "_grey", "_gray",
            "_den", "_trang", "_do", "_vang", "_xanh", "_xam"
        ];
        for (const suf of knownSuffixes) {
            if (base.toLowerCase().endsWith(suf)) {
                base = base.slice(0, base.length - suf.length);
                break;
            }
        }
        return { base, ext };
    }

    // Dò lần lượt các tên file ứng viên để đảm bảo ảnh tải thành công trước khi gán
    function tryLoadImageCandidates(candidates, index, onSuccess, onAllFail) {
        if (index >= candidates.length) {
            if (onAllFail) onAllFail();
            return;
        }
        const fileName = candidates[index];
        const testImg = new Image();
        testImg.onload = function () {
            onSuccess(fileName);
        };
        testImg.onerror = function () {
            tryLoadImageCandidates(candidates, index + 1, onSuccess, onAllFail);
        };
        testImg.src = ctxPath + "/img/" + encodeURIComponent(fileName);
    }

    // Đồng bộ ảnh theo màu, giá bán, tồn kho khi đổi Màu hoặc Size trên ô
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
            exts.forEach(e => {
                candidates.push(base + "_" + colorSlug + e);
            });
        }
        candidates.push(defaultImg);

        tryLoadImageCandidates(
            candidates,
            0,
            function (foundFile) {
                imgEl.src = ctxPath + "/img/" + encodeURIComponent(foundFile);
                if (anhMauInput) anhMauInput.value = foundFile;
            },
            function () {
                imgEl.src = ctxPath + "/img/" + encodeURIComponent(defaultImg);
                if (anhMauInput) anhMauInput.value = defaultImg;
            }
        );

        // Tìm biến thể khớp đúng cả màu và size để cập nhật giá & tồn kho
        const spans = card.querySelectorAll(".js-variants-data span");
        let matched = null;
        spans.forEach(sp => {
            if (sp.dataset.mau === selectedMauId && sp.dataset.size === selectedSizeId) {
                matched = sp;
            }
        });
        if (!matched) {
            spans.forEach(sp => {
                if (!matched && sp.dataset.mau === selectedMauId) {
                    matched = sp;
                }
            });
        }

        if (matched) {
            const gia = Number(matched.dataset.gia || 0);
            const ton = parseInt(matched.dataset.ton || "0", 10);

            if (priceEl) {
                priceEl.textContent = gia.toLocaleString("vi-VN") + "₫";
            }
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

    // Khởi tạo đồng bộ lần đầu cho tất cả các ô khi vừa load trang
    document.querySelectorAll(".shoe-card").forEach(card => {
        const mauSelect = card.querySelector(".js-mau-select");
        if (mauSelect) syncCardVariant(mauSelect);
    });

    // Tăng/giảm số lượng ngay trên ô sản phẩm trước khi bấm Thêm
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

    // Tăng/giảm trực tiếp số lượng món trong giỏ hàng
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
</script>
</body>
</html>