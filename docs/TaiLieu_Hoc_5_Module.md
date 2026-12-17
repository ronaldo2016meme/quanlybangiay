# TÀI LIỆU HỌC CODE DỰ ÁN QUẢN LÝ BÁN GIÀY (AH9 SHOES)
**Phạm vi:** 5 module trọng tâm — `DanhMucSanPham`, `Size`, `SanPham`, `SanPhamChiTiet`, `BanHang`

---

## 1. Nguyên lý chung & Quy tắc khớp tên (JSP ↔ Servlet ↔ Repo ↔ SQL)

Mỗi thao tác trong dự án đều chạy theo luồng chuẩn:
`JSP (<form>, <select>)` → `Servlet (doGet / doPost)` → `Repository (Hibernate Session / HQL)` → `Model (@Entity)` → `SQL Server`

| Chặng | Viết ở đâu | Quy tắc khớp tên | Ví dụ thực tế |
|---|---|---|---|
| **URL / Form** | `slidebar.jspf`, `*.jsp` | `action=".../TenServlet"` khớp `@WebServlet(value = "/TenServlet")` | `action="${pageContext.request.contextPath}/SanPham"` ↔ `SanPhamServlet` |
| **Input → Servlet** | `<input name="X">` ↔ `req.getParameter("X")` | Chuỗi `"X"` phải giống hệt nhau | `<select name="maDanhMuc">` ↔ `request.getParameter("maDanhMuc")` |
| **Servlet → JSP** | `req.setAttribute("Y", data)` ↔ `${Y}` | Tên `"Y"` khớp biến JSTL `${Y}` | `request.setAttribute("listSize", listSize)` ↔ `${listSize}` |
| **Repo (HQL) → Model** | `*Repo.java` ↔ `Model/*.java` | HQL dùng **tên Class và tên biến Java** | `FROM Size s WHERE LOWER(s.tenSize)...` |
| **Model → SQL** | `@Table`, `@Column` | Ánh xạ biến Java sang cột SQL Server | `@Column(name = "TenSP") String tenSP;` |

### Tại sao tách `doGet` / `doPost` và `forward` / `sendRedirect`?
- **`doGet`** (mở trang, tìm kiếm, bấm *Sửa*): kết thúc bằng `forward(...)` để mang theo dữ liệu trong `request.setAttribute(...)` sang JSP hiển thị.
- **`doPost`** (thêm, sửa, xóa, thanh toán): kết thúc bằng `sendRedirect(...)` (**mẫu PRG: Post → Redirect → Get**) để quay về `doGet`, tránh việc người dùng bấm **F5** bị gửi lại form (thêm trùng hoặc trừ kho lần nữa).

---

## 2. Module `DanhMucSanPham` (Chỉ đọc & làm nguồn `<select>` cho `SanPham`)

- **Gọi từ đâu:** Menu **Danh mục** trong `slidebar.jspf` (`href=".../DanhMucSanPham"`).
- **Liên kết:** `SanPhamServlet` cũng gọi `DanhMucSanPhamRepo.getAllDanhMucSanPham()` để đổ vào `<select name="maDanhMuc">` trong `SanPham.jsp`.

### Code minh họa (`DanhMucSanPhamServlet.java` dòng 12–21 & `DanhMucSanPhamRepo.java` dòng 12–17)
```java
// DanhMucSanPhamServlet.java (dòng 12-21)
@WebServlet(name = "DanhMucSanPhamServletServlet", value = "/DanhMucSanPham")
public class DanhMucSanPhamServlet extends HttpServlet {
    DanhMucSanPhamRepo danhMucSanPhamRepo = new DanhMucSanPhamRepo();

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        List<DanhMucSanPham> listDanhMuc = danhMucSanPhamRepo.getAllDanhMucSanPham();
        request.setAttribute("listDanhMuc", listDanhMuc);
        request.getRequestDispatcher("DanhMucSanPham.jsp").forward(request, response);
    }
}
```

```java
// DanhMucSanPhamRepo.java (dòng 12-17: dùng try-with-resources tự đóng Session)
public List<DanhMucSanPham> getAllDanhMucSanPham() {
    try (Session session = HibernateConfig.getFACTORY().openSession()) {
        Query query = session.createQuery("FROM DanhMucSanPham");
        return query.getResultList();
    }
}
```

---

## 3. Module `Size` (Xem, Tìm kiếm, Thêm + Kiểm tra trùng)

- **Gọi từ đâu:** Menu **Size** (`GET /Size`), form tìm kiếm (`GET /Size?keyword=...`), form thêm mới (`POST /Size`, `action=add`).
- **Tại sao dùng `isTrungTenSize` & `URLEncoder`?**
  - `isTrungTenSize()` chạy `SELECT COUNT(s.maSize)` không phân biệt hoa thường/khoảng trắng để không tạo 2 size giống nhau.
  - `URLEncoder.encode(msg, UTF_8)` giúp truyền thông báo tiếng Việt trên URL `?ok=...` hoặc `?err=...` sau `sendRedirect` không bị lỗi font.
- **Liên kết:** Được `SanPhamChiTietServlet` dùng để hiển thị checkbox/select Size; được `SanPhamRepo.addSanPham()` lấy Size đầu tiên làm biến thể mặc định.

### Code minh họa (`SizeServlet.java` dòng 19–66 & `SizeRepo.java` dòng 33–46)
```java
// SizeServlet.java (dòng 19-66)
@Override
protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
    request.setCharacterEncoding("UTF-8");
    String keyword = request.getParameter("keyword");

    List<Size> listSize = (keyword != null && !keyword.isBlank())
            ? sizeRepo.search(keyword)
            : sizeRepo.getAllSize();

    request.setAttribute("listSize", listSize);
    request.setAttribute("activeView", "size"); // Đánh dấu active trên slidebar.jspf
    request.getRequestDispatcher("Size.jsp").forward(request, response);
}

@Override
protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
    request.setCharacterEncoding("UTF-8");
    String action = request.getParameter("action");

    if ("add".equals(action)) {
        String cleanTenSize = request.getParameter("tenSize").trim();
        if (sizeRepo.isTrungTenSize(cleanTenSize)) {
            redirectWithMsg(response, request.getContextPath(), "err", "Size \"" + cleanTenSize + "\" đã tồn tại.");
            return;
        }
        Size newSize = new Size();
        newSize.setTenSize(cleanTenSize);
        boolean ok = sizeRepo.add(newSize);
        redirectWithMsg(response, request.getContextPath(), ok ? "ok" : "err",
                ok ? "Thêm Size thành công!" : "Không thể thêm Size.");
        return;
    }
    response.sendRedirect(request.getContextPath() + "/Size");
}
```

```java
// SizeRepo.java (dòng 33-46)
public boolean isTrungTenSize(String tenSize) {
    try (Session session = HibernateConfig.getFACTORY().openSession()) {
        Query query = session.createQuery(
            "SELECT COUNT(s.maSize) FROM Size s WHERE LOWER(TRIM(s.tenSize)) = :ten");
        query.setParameter("ten", tenSize.trim().toLowerCase());
        Long count = (Long) query.getSingleResult();
        return count != null && count > 0;
    }
}
```

---

## 4. Module `SanPham` (Sản phẩm gốc, Upload ảnh & 3 thẻ `<select>`)

- **Gọi từ đâu:** Menu **Sản phẩm** (`/SanPham`), tìm kiếm (`GET`), nút **Sửa** (`?action=edit&id=...`), popup Thêm/Sửa (`POST` multipart).
- **Điểm cần nhớ:**
  1. **`@MultipartConfig`**: Bắt buộc phải có trên `SanPhamServlet` vì form `SanPham.jsp` có `enctype="multipart/form-data"` để upload `anhFile`.
  2. **3 thẻ `<select>` (`maDanhMuc`, `maChatLieu`, `maNCC`)**: `doGet` lấy 3 list từ 3 Repo gửi sang JSP; khi `doPost`, chỉ cần tạo object rỗng và set ID (`danhMuc.setMaDanhMuc(...)`) là Hibernate tự nối khóa ngoại `@ManyToOne`.
  3. **Lưu ảnh 2 nơi**: Lưu vào `getRealPath("/img")` (Tomcat hiển thị ngay) và `src/main/webapp/img` (giữ file khi rebuild).
  4. **Tự tạo biến thể mặc định**: `SanPhamRepo.addSanPham(sp)` sau khi `persist(sp); flush();` sẽ lấy `MauSac` & `Size` đầu tiên tạo 1 `SanPhamChiTiet` mặc định.
- **Liên kết:** Nút **Chi tiết** trên `SanPham.jsp` gọi `GET /SanPhamChiTiet?maSP=${sp.maSP}`.

### Code minh họa (`SanPham.jsp` dòng 510–560 & `SanPhamServlet.java` dòng 22–97)
```jsp
<!-- SanPham.jsp (dòng 510-560): Form multipart + thẻ select Danh mục -->
<form action="${pageContext.request.contextPath}/SanPham" method="POST" enctype="multipart/form-data">
    <input type="hidden" name="action" id="formAction" value="add">
    <input type="file" name="anhFile" accept=".png,.jpg,.jpeg">
    <select name="maDanhMuc" id="formMaDanhMuc">
        <c:forEach items="${listDanhMuc}" var="dm">
            <option value="${dm.maDanhMuc}">${dm.tenDanhMuc}</option>
        </c:forEach>
    </select>
    <!-- Tương tự cho maChatLieu (listChatLieu) và maNCC (listNCC) -->
</form>
```

```java
// SanPhamServlet.java (dòng 22-97)
@WebServlet(name = "SanPhamServlet", value = "/SanPham")
@MultipartConfig(fileSizeThreshold = 1024 * 1024, maxFileSize = 1024 * 1024 * 10, maxRequestSize = 1024 * 1024 * 15)
public class SanPhamServlet extends HttpServlet {
    // doGet: truyền listSanPham, listDanhMuc, listChatLieu, listNCC sang SanPham.jsp
    // doPost:
    //   DanhMucSanPham danhMuc = new DanhMucSanPham();
    //   danhMuc.setMaDanhMuc(parseIntSafe(request.getParameter("maDanhMuc")));
    //   Part filePart = request.getPart("anhFile");
    //   String tenFileAnh = saveUploadedImage(request, filePart, "mercurial_cr7_gold.jpg");
}
```

---

## 5. Module `SanPhamChiTiet` (Biến thể Màu × Size, Ma trận & Ảnh theo màu)

- **Tại sao tách bảng `SanPhamChiTiet`?** 1 `SanPham` có nhiều biến thể (`MauSac` + `Size` + `GiaBan` + `GiaNhap` + `SoLuongTon`). Khóa chính `maSPCT` là đối tượng trực tiếp được bán và trừ tồn kho.
- **Điểm cần nhớ:**
  1. **`request.getParameterValues(...)`**: Dùng khi form ma trận trong `SanPhamChiTiet.jsp` gửi lên mảng nhiều tổ hợp Màu × Size cùng lúc.
  2. **`upsertVariant(...)`**: Dùng key `"maMau_maSize"` để kiểm tra; nếu biến thể đã có thì **cộng dồn tồn kho**, chưa có thì **thêm mới**.
  3. **Quy ước tên ảnh `sp_{maSP}_mau_{maMau}.{ext}`**: Giúp bên `BanHang.jsp` tự đổi ảnh theo màu đang chọn.

### Code minh họa (`SanPhamChiTietServlet.java` dòng 61–63, 268–320 & `SanPhamChiTiet.jsp` dòng 661–674)
```java
// SanPhamChiTietServlet.java (dòng 61-63 và 268-320: nhận mảng ma trận & upsert)
String[] comboKeys = request.getParameterValues("variantComboKey");
String[] rowMauArr = request.getParameterValues("variantMaMau");
String[] rowSizeArr = request.getParameterValues("variantMaSize");

Map<String, SanPhamChiTiet> existingMap = buildExistingVariantMap(maSpInt);
// Trong upsertVariant():
String key = maMauInt + "_" + maSizeInt;
SanPhamChiTiet existing = existingMap.get(key);
if (existing != null) {
    existing.setSoLuongTon(Math.max(0, existing.getSoLuongTon() + Math.max(0, tonKhoVal)));
    sanPhamChiTietRepo.updateSanPhamChiTiet(existing);
} else {
    // Tạo SanPhamChiTiet mới và gọi sanPhamChiTietRepo.addSanPhamChiTiet(spct)
}
```

```jsp
<!-- SanPhamChiTiet.jsp (dòng 661-674): các thẻ <select> trong form sửa biến thể -->
<select name="maSize" id="editMaSize">
    <c:forEach items="${listSize}" var="sz">
        <option value="${sz.maSize}">Size ${sz.tenSize}</option>
    </c:forEach>
</select>
<select name="maMau" id="editMaMau" onchange="syncFormColorPreview('edit')">
    <c:forEach items="${listMauSac}" var="ms">
        <option value="${ms.maMau}">${ms.tenMau}</option>
    </c:forEach>
</select>
```

---

## 6. Module `BanHang` (POS, Giỏ hàng giữ kho & Thanh toán Transaction)

- **Gọi từ đâu:** Menu **Bán hàng** (`/BanHang`) hoặc sau khi nhân viên đăng nhập (`index.jsp` redirect sang `/BanHang`).
- **Điểm cần nhớ:**
  1. **`SanPhamPosGroup`**: Gom nhiều `SanPhamChiTiet` cùng `maSP` lại thành 1 dòng sản phẩm trên UI kèm 2 `<select>` (`maMau`, `maSize`).
  2. **`getReturningCustomerPhones()`**: Lấy danh sách SĐT từng mua hàng trong **1 lần query** (thay vì lặp N+1) để JS khóa mã `WELCOME*` đối với khách cũ.
  3. **Giữ tồn kho ngay khi thêm giỏ (`dieuChinhTonKhoKhiGioHang`)**:
     - `addToCart`: trừ kho ngay trong DB.
     - `updateQty`: tính `delta = soLuongMoi - slCu` để trừ thêm hoặc hoàn kho.
     - `removeItem`: hoàn lại toàn bộ số lượng về DB.
  4. **`thanhToan(..., excludeMaHD)` trong 1 Transaction**: Lưu `KhachHang` (nếu mới) → `persist(hoaDon); flush();` → `persist` từng `ChiTietHoaDon` → kiểm tra lại voucher bằng `hasPreviousOrdersInSession(..., hoaDon.getMaHD())` (bỏ qua chính `MaHD` vừa tạo) → trừ 1 lượt `MaGiamGia` → `commit()` (hoặc `rollback()` nếu có lỗi).

### Code minh họa (`BanHang.jsp` dòng 714–724, 852–885 & `BanHangServlet.java` dòng 92, 137–180, 318–380)
```jsp
<!-- BanHang.jsp (dòng 714-724 và 852-885): Chọn màu/size & phương thức thanh toán -->
<select name="maMau" class="variant-select js-mau-select" onchange="syncCardVariant(this)">...</select>
<select name="maSize" class="variant-select js-size-select" onchange="syncCardVariant(this)">...</select>

<select id="maGiamGiaSelect" name="maGiamGia" onchange="applyVoucher()">...</select>
<select id="phuongThucSelect" name="phuongThucThanhToan" onchange="toggleQrBox()">
    <option value="Tiền mặt">Tiền mặt</option>
    <option value="Chuyển khoản">Chuyển khoản</option>
</select>
```

```java
// BanHangServlet.java (dòng 92, 137-180 và 318-380: xử lý addToCart & checkout)
if ("addToCart".equals(action)) {
    SanPhamChiTiet spct = (maSPCT > 0)
            ? banHangRepo.getBienTheById(maSPCT)
            : banHangRepo.findBienTheByAttributes(maSP, maMau, maSize);
    int tonKhoHienTai = (spct != null && spct.getSoLuongTon() != null) ? spct.getSoLuongTon() : 0;
    if (spct != null && tonKhoHienTai > 0) {
        int soLuongTru = Math.min(tonKhoHienTai, soLuongYeuCau);
        if (banHangRepo.dieuChinhTonKhoKhiGioHang(spct.getMaSPCT(), soLuongTru)) {
            // Thêm/cộng dồn vào gioHang trong HttpSession
        }
    }
    response.sendRedirect(request.getContextPath() + "/BanHang");
    return;
}

if ("checkout".equals(action) && !gioHang.isEmpty()) {
    // ... kiểm tra KH, voucher, tiền mặt / chuyenKhoanThanhCong ...
    boolean ok = banHangRepo.thanhToan(hd, chiTiets, maGiamGiaClean, true);
    if (ok) {
        gioHang.clear();
        session.setAttribute("maHoaDonVuaBan", hd.getMaHD());
        response.sendRedirect(request.getContextPath() + "/BanHang?paid=1");
        return;
    }
}
```
