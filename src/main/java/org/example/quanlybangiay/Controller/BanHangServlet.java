package org.example.quanlybangiay.Controller;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import org.example.quanlybangiay.Model.*;
import org.example.quanlybangiay.Repository.BanHangRepo;
import org.example.quanlybangiay.Repository.DoanhThuRepo;

import java.io.IOException;
import java.time.LocalDate;
import java.time.LocalDateTime;
import java.util.ArrayList;
import java.util.Iterator;
import java.util.LinkedHashMap;
import java.util.List;
import java.util.Map;

@WebServlet(name = "BanHangServlet", value = "/BanHang")
public class BanHangServlet extends HttpServlet {

    private final BanHangRepo banHangRepo = new BanHangRepo();
    private final DoanhThuRepo doanhThuRepo = new DoanhThuRepo();

    // Đại diện cho 1 dòng trong giỏ hàng, kèm tên file ảnh theo màu đã chọn
    public static class GioHangItem {
        private SanPhamChiTiet sanPhamChiTiet;
        private int soLuong;
        private String anhMau;

        public GioHangItem(SanPhamChiTiet sanPhamChiTiet, int soLuong, String anhMau) {
            this.sanPhamChiTiet = sanPhamChiTiet;
            this.soLuong = soLuong;
            this.anhMau = anhMau;
        }

        public SanPhamChiTiet getSanPhamChiTiet() {
            return sanPhamChiTiet;
        }

        public void setSanPhamChiTiet(SanPhamChiTiet sanPhamChiTiet) {
            this.sanPhamChiTiet = sanPhamChiTiet;
        }

        public int getSoLuong() {
            return soLuong;
        }

        public void setSoLuong(int soLuong) {
            this.soLuong = soLuong;
        }

        public String getAnhMau() {
            return anhMau;
        }

        public void setAnhMau(String anhMau) {
            this.anhMau = anhMau;
        }

        // Tính thành tiền của 1 dòng theo giá bán biến thể * số lượng
        public double getThanhTien() {
            double gia = (sanPhamChiTiet != null && sanPhamChiTiet.getGiaBan() != null)
                    ? sanPhamChiTiet.getGiaBan() : 0.0;
            return gia * soLuong;
        }
    }

    // Nhóm các biến thể theo từng sản phẩm để mỗi sản phẩm render thành 1 ô có đủ chọn Màu + Size
    public static class SanPhamPosGroup {
        private int maSP;
        private String tenSP;
        private String anhMacDinh;
        private List<SanPhamChiTiet> bienThes = new ArrayList<>();
        private Map<Integer, MauSac> mauSacMap = new LinkedHashMap<>();
        private Map<Integer, Size> sizeMap = new LinkedHashMap<>();

        public int getMaSP() { return maSP; }
        public void setMaSP(int maSP) { this.maSP = maSP; }
        public String getTenSP() { return tenSP; }
        public void setTenSP(String tenSP) { this.tenSP = tenSP; }
        public String getAnhMacDinh() { return anhMacDinh; }
        public void setAnhMacDinh(String anhMacDinh) { this.anhMacDinh = anhMacDinh; }
        public List<SanPhamChiTiet> getBienThes() { return bienThes; }
        public List<MauSac> getListMau() { return new ArrayList<>(mauSacMap.values()); }
        public List<Size> getListSize() { return new ArrayList<>(sizeMap.values()); }
    }

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        request.setCharacterEncoding("UTF-8");
        String keyword = request.getParameter("keyword");

        List<SanPhamChiTiet> listBienThe = (keyword != null && !keyword.isBlank())
                ? banHangRepo.searchBienThe(keyword)
                : banHangRepo.getAllBienThe();

        // Gom biến thể theo từng sản phẩm để hiển thị 1 ô / 1 sản phẩm có chọn Màu + Size
        List<SanPhamPosGroup> listNhomSanPham = groupBySanPham(listBienThe);

        HttpSession session = request.getSession();
        List<GioHangItem> gioHang = getOrCreateCart(session);
        double tongTien = tinhTongTien(gioHang);

        // Truyền danh sách mã giảm giá để dropdown trên BanHang.jsp chọn và tính tiền tức thì
        List<MaGiamGia> listMaGiamGia = banHangRepo.getAllMaGiamGia();

        // Truyền danh sách khách hàng để tra cứu tên theo SĐT ngay trên giao diện POS
        List<KhachHang> listKhachHang = banHangRepo.getAllKhachHang();

        // Lấy doanh thu hôm nay và 30 ngày để hiển thị kèm trên trang bán hàng
        LocalDate today = LocalDate.now();
        List<HoaDon> dsHomNay = doanhThuRepo.getHoaDonThongKe(today, today, null);
        List<HoaDon> ds30Ngay = doanhThuRepo.getHoaDonThongKe(today.minusDays(29), today, null);
        double doanhThuHomNay = doanhThuRepo.tinhTongDoanhThu(dsHomNay);
        double tongDoanhThu30Ngay = doanhThuRepo.tinhTongDoanhThu(ds30Ngay);

        // Nếu vừa thanh toán xong thì lấy thông báo doanh thu từ session rồi xóa đi
        Object dtVuaBan = session.getAttribute("doanhThuVuaBan");
        if ("1".equals(request.getParameter("paid")) && dtVuaBan != null) {
            request.setAttribute("doanhThuVuaBan", dtVuaBan);
        }
        session.removeAttribute("doanhThuVuaBan");
        session.removeAttribute("doanhThuHomNayCapNhat");

        request.setAttribute("listBienThe", listBienThe);
        request.setAttribute("listNhomSanPham", listNhomSanPham);
        request.setAttribute("listMaGiamGia", listMaGiamGia);
        request.setAttribute("listKhachHang", listKhachHang);
        request.setAttribute("gioHang", gioHang);
        request.setAttribute("tongTien", tongTien);
        request.setAttribute("doanhThuHomNay", doanhThuHomNay);
        request.setAttribute("tongDoanhThu30Ngay", tongDoanhThu30Ngay);
        request.setAttribute("activeView", "banhang");

        request.getRequestDispatcher("BanHang.jsp").forward(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        request.setCharacterEncoding("UTF-8");
        String action = request.getParameter("action");
        HttpSession session = request.getSession();
        List<GioHangItem> gioHang = getOrCreateCart(session);

        // 1. Thêm biến thể vào giỏ: ưu tiên tìm theo maSP + maMau + maSize, hoặc trực tiếp theo maSPCT
        if ("addToCart".equals(action)) {
            int maSPCT = parseIntSafe(request.getParameter("maSPCT"));
            int maSP = parseIntSafe(request.getParameter("maSP"));
            int maMau = parseIntSafe(request.getParameter("maMau"));
            int maSize = parseIntSafe(request.getParameter("maSize"));
            int soLuong = Math.max(1, parseIntSafe(request.getParameter("soLuong")));
            String anhChon = request.getParameter("anhMau");

            SanPhamChiTiet spct = (maSPCT > 0)
                    ? banHangRepo.getBienTheById(maSPCT)
                    : banHangRepo.findBienTheByAttributes(maSP, maMau, maSize);

            int tonKho = (spct != null && spct.getSoLuongTon() != null) ? spct.getSoLuongTon() : 0;
            if (spct != null && tonKho > 0) {
                String anhFinal = (anhChon != null && !anhChon.isBlank())
                        ? anhChon.trim()
                        : resolveAnhByMau(spct);

                GioHangItem existing = findItem(gioHang, spct.getMaSPCT());
                if (existing != null) {
                    existing.setSoLuong(Math.min(tonKho, existing.getSoLuong() + soLuong));
                    existing.setAnhMau(anhFinal);
                } else {
                    gioHang.add(new GioHangItem(spct, Math.min(tonKho, soLuong), anhFinal));
                }
            }
            response.sendRedirect(request.getContextPath() + "/BanHang");
            return;
        }

        // 2. Cập nhật số lượng trong giỏ hàng
        if ("updateQty".equals(action)) {
            int maSPCT = parseIntSafe(request.getParameter("maSPCT"));
            int soLuong = parseIntSafe(request.getParameter("soLuong"));
            Iterator<GioHangItem> it = gioHang.iterator();
            while (it.hasNext()) {
                GioHangItem item = it.next();
                if (item.getSanPhamChiTiet().getMaSPCT() == maSPCT) {
                    if (soLuong <= 0) {
                        it.remove();
                    } else {
                        int tonKho = item.getSanPhamChiTiet().getSoLuongTon() != null
                                ? item.getSanPhamChiTiet().getSoLuongTon() : 0;
                        item.setSoLuong(Math.min(Math.max(1, tonKho), soLuong));
                    }
                    break;
                }
            }
            response.sendRedirect(request.getContextPath() + "/BanHang");
            return;
        }

        // 3. Xóa mặt hàng khỏi giỏ
        if ("removeItem".equals(action)) {
            int maSPCT = parseIntSafe(request.getParameter("maSPCT"));
            gioHang.removeIf(item -> item.getSanPhamChiTiet().getMaSPCT() == maSPCT);
            response.sendRedirect(request.getContextPath() + "/BanHang");
            return;
        }

        // 4. Thanh toán tạo hóa đơn (SĐT khách hàng + mã giảm giá + phương thức thanh toán) & trừ tồn kho
        if ("checkout".equals(action) && !gioHang.isEmpty()) {
            HoaDon hd = new HoaDon();
            hd.setNgayLap(LocalDateTime.now());
            hd.setTrangThaiHoaDon("Đã thanh toán");

            String phuongThuc = request.getParameter("phuongThucThanhToan");
            if (phuongThuc != null && !phuongThuc.isBlank()) {
                hd.setPhuongThucThanhToan(phuongThuc.trim());
            } else {
                hd.setPhuongThucThanhToan("Tiền mặt");
            }

            Object userObj = session.getAttribute("userLogin");
            if (userObj instanceof NhanVien nv) {
                hd.setNhanVien(nv);
            }

            // Tìm khách hàng theo SĐT (nếu để trống thì giữ null cho khách lẻ; nếu nhập SĐT mà không có thì báo lỗi)
            String sdtKH = request.getParameter("sdtKH");
            if (sdtKH != null && !sdtKH.trim().isEmpty()) {
                KhachHang kh = banHangRepo.findKhachHangBySdt(sdtKH.trim());
                if (kh == null) {
                    response.sendRedirect(request.getContextPath() + "/BanHang?error=kh");
                    return;
                }
                hd.setKhachHang(kh);
            }

            double tamTinh = tinhTongTien(gioHang);
            double tienGiam = 0.0;

            // Kiểm tra mã giảm giá (nếu có chọn)
            String maGiamGia = request.getParameter("maGiamGia");
            String maGiamGiaClean = (maGiamGia != null) ? maGiamGia.trim().toUpperCase() : "";
            if (!maGiamGiaClean.isEmpty()) {
                MaGiamGia voucher = banHangRepo.findMaGiamGiaByCode(maGiamGiaClean);
                tienGiam = (voucher != null) ? banHangRepo.tinhTienGiam(voucher, tamTinh) : 0.0;
                if (voucher == null || tienGiam <= 0) {
                    response.sendRedirect(request.getContextPath() + "/BanHang?error=voucher");
                    return;
                }
            }

            double giaTriDonHang = Math.max(0.0, tamTinh - tienGiam);

            List<ChiTietHoaDon> chiTiets = new ArrayList<>();
            for (GioHangItem item : gioHang) {
                ChiTietHoaDon hdct = new ChiTietHoaDon();
                hdct.setSanPhamChiTiet(item.getSanPhamChiTiet());
                hdct.setSoLuong(item.getSoLuong());
                hdct.setDonGia(item.getSanPhamChiTiet().getGiaBan());
                chiTiets.add(hdct);
            }

            boolean ok = banHangRepo.thanhToan(hd, chiTiets, maGiamGiaClean);
            if (ok) {
                gioHang.clear();
                session.setAttribute("doanhThuVuaBan", giaTriDonHang);
                response.sendRedirect(request.getContextPath() + "/BanHang?paid=1");
                return;
            } else {
                response.sendRedirect(request.getContextPath() + "/BanHang?error=1");
                return;
            }
        }

        response.sendRedirect(request.getContextPath() + "/BanHang");
    }

    // Gom danh sách SanPhamChiTiet theo từng sản phẩm
    private List<SanPhamPosGroup> groupBySanPham(List<SanPhamChiTiet> listBienThe) {
        Map<Integer, SanPhamPosGroup> map = new LinkedHashMap<>();
        for (SanPhamChiTiet bt : listBienThe) {
            if (bt == null || bt.getSanPham() == null) continue;
            int maSP = bt.getSanPham().getMaSP();
            SanPhamPosGroup group = map.computeIfAbsent(maSP, id -> {
                SanPhamPosGroup g = new SanPhamPosGroup();
                g.setMaSP(id);
                g.setTenSP(bt.getSanPham().getTenSP());
                g.setAnhMacDinh(bt.getSanPham().getAnh());
                return g;
            });
            group.getBienThes().add(bt);
            if (bt.getMauSac() != null) {
                group.mauSacMap.putIfAbsent(bt.getMauSac().getMaMau(), bt.getMauSac());
            }
            if (bt.getSize() != null) {
                group.sizeMap.putIfAbsent(bt.getSize().getMaSize(), bt.getSize());
            }
        }
        return new ArrayList<>(map.values());
    }

    // Xác định tên ảnh theo màu (nếu SanPhamChiTiet có getter ảnh riêng thì lấy, không thì fallback ảnh sản phẩm)
    private String resolveAnhByMau(SanPhamChiTiet spct) {
        if (spct != null && spct.getSanPham() != null && spct.getSanPham().getAnh() != null
                && !spct.getSanPham().getAnh().isBlank()) {
            return spct.getSanPham().getAnh();
        }
        return "AH9.png";
    }

    @SuppressWarnings("unchecked")
    private List<GioHangItem> getOrCreateCart(HttpSession session) {
        Object cartObj = session.getAttribute("gioHangBanHang");
        if (cartObj instanceof List<?> list) {
            return (List<GioHangItem>) list;
        }
        List<GioHangItem> newCart = new ArrayList<>();
        session.setAttribute("gioHangBanHang", newCart);
        return newCart;
    }

    private GioHangItem findItem(List<GioHangItem> gioHang, int maSPCT) {
        for (GioHangItem item : gioHang) {
            if (item.getSanPhamChiTiet().getMaSPCT() == maSPCT) {
                return item;
            }
        }
        return null;
    }

    private double tinhTongTien(List<GioHangItem> gioHang) {
        double sum = 0.0;
        for (GioHangItem item : gioHang) {
            sum += item.getThanhTien();
        }
        return sum;
    }

    private int parseIntSafe(String raw) {
        if (raw == null || raw.isBlank()) return 0;
        try {
            return Integer.parseInt(raw.trim());
        } catch (NumberFormatException e) {
            return 0;
        }
    }
}