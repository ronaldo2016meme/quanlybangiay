# PHẦN 4: THỰC THI

Tài liệu đặc tả Phần 4 của dự án **Xây dựng Website bán giày thể thao nam AH9 (`QuanLyBanGiay` / `SD22332`)**, đi kèm file sơ đồ Draw.io tại [Phan_4_SoDo.drawio](./Phan_4_SoDo.drawio).

---

## 4.1 Tổ chức mã nguồn

### 4.1.1 Sơ đồ tổ chức

Dự án được phát triển trên nền tảng **Java 21 (Jakarta EE / Servlet 6.0)** theo mô hình phân tầng **MVC + Repository** kết hợp **Hibernate 5.6** và cơ sở dữ liệu **Microsoft SQL Server (`QuanLyBanGiay_TheThao`)**.

- Mở file [Phan_4_SoDo.drawio](./Phan_4_SoDo.drawio) → tab **`4.1.1 So do to chuc`** để xem và xuất ảnh sơ đồ kiến trúc phân tầng và cây thư mục dự án.

```text
QuanLyBanGiay/
├── pom.xml
├── mvnw / mvnw.cmd
└── src/main/
    ├── java/org/example/quanlybangiay/
    │   ├── HelloServlet.java
    │   ├── Controller/
    │   │   ├── LoginServlet.java
    │   │   ├── BanHangServlet.java
    │   │   ├── DoanhThuServlet.java
    │   │   ├── HoaDonServlet.java
    │   │   ├── ChiTietHoaDonServlet.java
    │   │   ├── SanPhamServlet.java
    │   │   ├── SanPhamChiTietServlet.java
    │   │   ├── KhachHangServlet.java
    │   │   ├── NhanVienServlet.java
    │   │   ├── MaGiamGiaServlet.java
    │   │   ├── ChatLieuServlet.java
    │   │   ├── NhaCungCapServlet.java
    │   │   ├── SizeServlet.java
    │   │   ├── DanhMucSanPhamServlet.java
    │   │   └── MauSacServlet.java
    │   ├── Model/
    │   │   ├── NhanVien.java, KhachHang.java, MaGiamGia.java
    │   │   ├── HoaDon.java, ChiTietHoaDon.java
    │   │   ├── SanPham.java, SanPhamChiTiet.java
    │   │   └── DanhMucSanPham.java, ChatLieu.java, NhaCungCap.java, MauSac.java, Size.java
    │   ├── Repository/
    │   │   ├── BanHangRepo.java, DoanhThuRepo.java
    │   │   ├── HoaDonRepo.java, ChiTietHoaDonRepo.java
    │   │   ├── SanPhamRepo.java, SanPhamChiTietRepo.java
    │   │   ├── NhanVienRepo.java, KhachHangRepo.java, MaGiamGiaRepo.java
    │   │   └── ChatLieuRepo.java, NhaCungCapRepo.java, SizeRepo.java, DanhMucSanPhamRepo.java, MauSacRepo.java
    │   └── Util/
    │       └── HibernateConfig.java
    └── webapp/
        ├── WEB-INF/web.xml
        ├── slidebar.jspf
        ├── index.jsp, Login.jsp
        ├── BanHang.jsp, DoanhThu.jsp, Chart.jsp
        ├── HoaDon.jsp, ChiTietHoaDon.jsp
        ├── SanPham.jsp, SanPhamChiTiet.jsp
        ├── KhachHang.jsp, NhanVien.jsp, MaGiamGia.jsp
        ├── DanhMucSanPham.jsp, ChatLieu.jsp, NhaCungCap.jsp, MauSac.jsp, Size.jsp
        └── img/
```

---

### 4.1.2 Thư viện sử dụng

| STT | Tên thư viện | Phiên bản | Bản quyền / Nguồn |
|---|---|---|---|
| 1 | `jakarta.servlet-api` | `6.0.0` | EPL 2.0 / GPL v2 with Classpath Exception (`pom.xml`) |
| 2 | `junit-jupiter-api` | `5.10.2` | EPL 2.0 (`pom.xml`) |
| 3 | `junit-jupiter-engine` | `5.10.2` | EPL 2.0 (`pom.xml`) |
| 4 | `jakarta.servlet.jsp.jstl-api` | `3.0.0` | EPL 2.0 / GPL v2 with Classpath Exception (`pom.xml`) |
| 5 | `jakarta.servlet.jsp.jstl` (GlassFish Web) | `3.0.1` | EPL 2.0 / GPL v2 with Classpath Exception (`pom.xml`) |
| 6 | `hibernate-core-jakarta` | `5.6.10.Final` | LGPL v2.1 (`pom.xml`) |
| 7 | `mssql-jdbc` | `12.2.0.jre11` | MIT License (`pom.xml`) |
| 8 | `lombok` | `1.18.36` | MIT License (`pom.xml`) |
| 9 | `Bootstrap` & `Bootstrap Icons` | `5.3.2` / `1.11.1` | MIT License (CDN trong `Login.jsp`) |
| 10 | `Chart.js` | CDN | MIT License (CDN trong `DoanhThu.jsp` / `Chart.jsp`) |

---

## 4.2 Đặc tả chức năng

Các Sequence Diagram biểu diễn luồng chạy chính của hệ thống được thiết kế sẵn trong file [Phan_4_SoDo.drawio](./Phan_4_SoDo.drawio) với 3 sơ đồ tương ứng trực tiếp với phần đặc tả chức năng của báo cáo:

1. **Tab `4.2.1 MainFlow` (`sd QuanLyBanGiay_MainFlow`)**: Biểu diễn luồng chạy chính tổng quan giữa `:Nhân viên / Quản lý` và `:Hệ thống AH9 Shoes` (Đăng nhập → Vòng lặp bán hàng tại quầy `/BanHang` → Tham chiếu `ref` Checkout & Thống kê/Hóa đơn).
2. **Tab `4.2.2 DangNhap_PhanQuyen` (`sd DangNhap_PhanQuyen`)**: Đặc tả chi tiết luồng xác thực tài khoản qua `LoginServlet`, `NhanVienRepo.dangNhap()`, lưu `userLogin` vào `HttpSession` và điều hướng phân quyền tại `index.jsp` (`Quản lý` → `/DoanhThu`, `Nhân viên bán hàng` → `/BanHang`).
3. **Tab `4.2.3 BanHang_ThanhToan_POS` (`sd BanHang_ThanhToan_Transaction`)**: Đặc tả chi tiết luồng giữ/hoàn tồn kho khi thêm sản phẩm vào giỏ (`dieuChinhTonKhoKhiGioHang`) và giao dịch thanh toán (`BanHangRepo.thanhToan`) cùng vòng đời `Hibernate Session` / `Transaction` (`beginTransaction()`, `persist`/`merge`, `flush()`, `commit()` / `rollback()`).

### Hướng dẫn xuất ảnh từ Draw.io để chèn vào Word

1. Truy cập https://app.diagrams.net (hoặc mở bằng ứng dụng Draw.io Desktop / plugin Draw.io trong IDE).
2. Chọn **File → Open from → Device...** và mở file `docs/Phan_4_SoDo.drawio`.
3. Chuyển lần lượt qua từng tab ở thanh dưới cùng (`4.1.1 So do to chuc`, `4.2.1 MainFlow`, `4.2.2 DangNhap_PhanQuyen`, `4.2.3 BanHang_ThanhToan_POS`).
4. Chọn **File → Export as → PNG...** (nên đặt `Zoom: 200%` hoặc `300%`, tích `Transparent Background` hoặc nền trắng) để ảnh sắc nét khi dán vào báo cáo Word.
