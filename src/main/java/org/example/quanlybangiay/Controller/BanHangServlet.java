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
import org.example.quanlybangiay.Util.HibernateConfig;
import org.hibernate.Session;
import org.hibernate.Transaction;

import java.io.IOException;
import java.nio.file.Files;
import java.nio.file.Path;
import java.time.LocalDate;
import java.time.LocalDateTime;
import java.time.format.DateTimeFormatter;
import java.util.ArrayList;
import java.util.Iterator;
import java.util.LinkedHashMap;
import java.util.List;
import java.util.Map;

@WebServlet(name = "BanHangServlet", value = "/BanHang")
public class BanHangServlet extends HttpServlet {
    private final BanHangRepo banHangRepo = new BanHangRepo();
    private final DoanhThuRepo doanhThuRepo = new DoanhThuRepo();

    public static class GioHangItem {
        private SanPhamChiTiet sanPhamChiTiet;
        private int soLuong;
        private String anhMau;

        public GioHangItem(SanPhamChiTiet sanPhamChiTiet, int soLuong, String anhMau) {
            this.sanPhamChiTiet = sanPhamChiTiet;
            this.soLuong = soLuong;
            this.anhMau = anhMau;
        }

        public SanPhamChiTiet getSanPhamChiTiet() { return sanPhamChiTiet; }
        public void setSanPhamChiTiet(SanPhamChiTiet sanPhamChiTiet) { this.sanPhamChiTiet = sanPhamChiTiet; }
        public int getSoLuong() { return soLuong; }
        public void setSoLuong(int soLuong) { this.soLuong = soLuong; }
        public String getAnhMau() { return anhMau; }
        public void setAnhMau(String anhMau) { this.anhMau = anhMau; }

        public double getThanhTien() {
            double gia = (sanPhamChiTiet != null && sanPhamChiTiet.getGiaBan() != null)
                    ? sanPhamChiTiet.getGiaBan() : 0.0;
            return gia * soLuong;
        }
    }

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
        response.setCharacterEncoding("UTF-8");
        response.setContentType("text/html;charset=UTF-8");
        String keyword = request.getParameter("keyword");
        List<SanPhamChiTiet> listBienThe = (keyword != null && !keyword.isBlank())
                ? banHangRepo.searchBienThe(keyword)
                : banHangRepo.getAllBienThe();
        List<SanPhamPosGroup> listNhomSanPham = groupBySanPham(listBienThe);
        HttpSession session = request.getSession();
        List<GioHangItem> gioHang = getOrCreateCart(session);
        double tongTien = tinhTongTien(gioHang);
        List<MaGiamGia> listMaGiamGia = banHangRepo.getAllMaGiamGia();
        List<KhachHang> listKhachHang = banHangRepo.getAllKhachHang();
        List<String> daTungMuaKhachList = new ArrayList<>();
        for (KhachHang kh : listKhachHang) {
            if (kh != null && banHangRepo.hasPreviousOrders(kh.getMaKH(), kh.getSdt())) {
                String digits = (kh.getSdt() != null) ? kh.getSdt().replaceAll("\\D+", "").trim() : "";
                if (!digits.isEmpty() && !daTungMuaKhachList.contains(digits)) {
                    daTungMuaKhachList.add(digits);
                }
            }
        }
        LocalDate today = LocalDate.now();
        List<HoaDon> dsHomNay = doanhThuRepo.getHoaDonThongKe(today, today, null);
        List<HoaDon> ds30Ngay = doanhThuRepo.getHoaDonThongKe(today.minusDays(29), today, null);
        double doanhThuHomNay = doanhThuRepo.tinhTongDoanhThu(dsHomNay);
        double tongDoanhThu30Ngay = doanhThuRepo.tinhTongDoanhThu(ds30Ngay);
        if ("1".equals(request.getParameter("paid"))) {
            String[] keys = {
                    "doanhThuVuaBan",
                    "tienThuaVuaBan",
                    "tienKhachDuaVuaBan",
                    "tienGiamVuaBan",
                    "maHoaDonVuaBan",
                    "hoaDonVuaBan",
                    "chiTietHoaDonVuaBan",
                    "ngayLapHoaDonVuaBan"
            };
            for (String key : keys) {
                Object val = session.getAttribute(key);
                if (val != null) {
                    request.setAttribute(key, val);
                    session.removeAttribute(key);
                }
            }
        }
        request.setAttribute("listBienThe", listBienThe);
        request.setAttribute("listNhomSanPham", listNhomSanPham);
        request.setAttribute("listMaGiamGia", listMaGiamGia);
        request.setAttribute("listKhachHang", listKhachHang);
        request.setAttribute("daTungMuaKhachList", daTungMuaKhachList);
        request.setAttribute("gioHang", gioHang);
        request.setAttribute("tongTien", tongTien);
        request.setAttribute("doanhThuHomNay", doanhThuHomNay);
        request.setAttribute("tongDoanhThu30Ngay", tongDoanhThu30Ngay);
        request.setAttribute("activeView", "banhang");
        request.getRequestDispatcher("/BanHang.jsp").forward(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        request.setCharacterEncoding("UTF-8");
        String action = request.getParameter("action");
        HttpSession session = request.getSession();
        List<GioHangItem> gioHang = getOrCreateCart(session);

        if ("addToCart".equals(action)) {
            int maSPCT = parseIntSafe(request.getParameter("maSPCT"));
            int maSP = parseIntSafe(request.getParameter("maSP"));
            int maMau = parseIntSafe(request.getParameter("maMau"));
            int maSize = parseIntSafe(request.getParameter("maSize"));
            int soLuongYeuCau = Math.max(1, parseIntSafe(request.getParameter("soLuong")));
            String anhChon = request.getParameter("anhMau");
            SanPhamChiTiet spct = (maSPCT > 0)
                    ? banHangRepo.getBienTheById(maSPCT)
                    : banHangRepo.findBienTheByAttributes(maSP, maMau, maSize);
            int tonKhoHienTai = (spct != null && spct.getSoLuongTon() != null) ? spct.getSoLuongTon() : 0;
            if (spct != null && tonKhoHienTai > 0) {
                int soLuongTru = Math.min(tonKhoHienTai, soLuongYeuCau);
                boolean truOk = banHangRepo.dieuChinhTonKhoKhiGioHang(spct.getMaSPCT(), soLuongTru);
                if (truOk) {
                    SanPhamChiTiet spctMoi = banHangRepo.getBienTheById(spct.getMaSPCT());
                    String anhFinal = (anhChon != null && !anhChon.isBlank())
                            ? anhChon.trim()
                            : resolveAnhByMau(request, spctMoi != null ? spctMoi : spct);
                    GioHangItem existing = findItem(gioHang, spct.getMaSPCT());
                    if (existing != null) {
                        existing.setSoLuong(existing.getSoLuong() + soLuongTru);
                        existing.setAnhMau(anhFinal);
                        if (spctMoi != null) {
                            existing.setSanPhamChiTiet(spctMoi);
                        }
                    } else {
                        gioHang.add(new GioHangItem(spctMoi != null ? spctMoi : spct, soLuongTru, anhFinal));
                    }
                } else {
                    response.sendRedirect(request.getContextPath() + "/BanHang?error=tonkho");
                    return;
                }
            }
            response.sendRedirect(request.getContextPath() + "/BanHang");
            return;
        }

        if ("updateQty".equals(action)) {
            int maSPCT = parseIntSafe(request.getParameter("maSPCT"));
            int soLuongMoiYeuCau = parseIntSafe(request.getParameter("soLuong"));
            Iterator<GioHangItem> it = gioHang.iterator();
            while (it.hasNext()) {
                GioHangItem item = it.next();
                if (item.getSanPhamChiTiet().getMaSPCT() == maSPCT) {
                    int slCu = item.getSoLuong();
                    if (soLuongMoiYeuCau <= 0) {
                        boolean hoanOk = banHangRepo.dieuChinhTonKhoKhiGioHang(maSPCT, -slCu);
                        if (!hoanOk) {
                            response.sendRedirect(request.getContextPath() + "/BanHang?error=tonkho");
                            return;
                        }
                        it.remove();
                    } else {
                        int delta = soLuongMoiYeuCau - slCu;
                        if (delta == 0) {
                            break;
                        }
                        if (delta > 0) {
                            SanPhamChiTiet spctDB = banHangRepo.getBienTheById(maSPCT);
                            int tonKhoConLai = (spctDB != null && spctDB.getSoLuongTon() != null)
                                    ? spctDB.getSoLuongTon() : 0;
                            int deltaThucTe = Math.min(tonKhoConLai, delta);
                            if (deltaThucTe <= 0) {
                                response.sendRedirect(request.getContextPath() + "/BanHang?error=tonkho");
                                return;
                            }
                            boolean truOk = banHangRepo.dieuChinhTonKhoKhiGioHang(maSPCT, deltaThucTe);
                            if (!truOk) {
                                response.sendRedirect(request.getContextPath() + "/BanHang?error=tonkho");
                                return;
                            }
                            item.setSoLuong(slCu + deltaThucTe);
                        } else {
                            boolean hoanOk = banHangRepo.dieuChinhTonKhoKhiGioHang(maSPCT, delta);
                            if (!hoanOk) {
                                response.sendRedirect(request.getContextPath() + "/BanHang?error=tonkho");
                                return;
                            }
                            item.setSoLuong(soLuongMoiYeuCau);
                        }
                        SanPhamChiTiet spctMoi = banHangRepo.getBienTheById(maSPCT);
                        if (spctMoi != null) {
                            item.setSanPhamChiTiet(spctMoi);
                        }
                    }
                    break;
                }
            }
            response.sendRedirect(request.getContextPath() + "/BanHang");
            return;
        }

        if ("removeItem".equals(action)) {
            int maSPCT = parseIntSafe(request.getParameter("maSPCT"));
            Iterator<GioHangItem> it = gioHang.iterator();
            while (it.hasNext()) {
                GioHangItem item = it.next();
                if (item.getSanPhamChiTiet().getMaSPCT() == maSPCT) {
                    boolean hoanOk = banHangRepo.dieuChinhTonKhoKhiGioHang(maSPCT, -item.getSoLuong());
                    if (!hoanOk) {
                        response.sendRedirect(request.getContextPath() + "/BanHang?error=tonkho");
                        return;
                    }
                    it.remove();
                    break;
                }
            }
            response.sendRedirect(request.getContextPath() + "/BanHang");
            return;
        }

        if ("addCustomer".equals(action)) {
            response.setContentType("application/json;charset=UTF-8");
            String sdtRaw = request.getParameter("sdtKH");
            String tenRaw = request.getParameter("tenKH");
            String diaChiRaw = request.getParameter("diaChiKH");

            String sdtClean = sdtRaw != null ? sdtRaw.trim() : "";
            String tenClean = tenRaw != null ? tenRaw.trim() : "";
            String diaChiClean = diaChiRaw != null ? diaChiRaw.trim() : "";

            if (sdtClean.isEmpty() || tenClean.isEmpty()) {
                response.setStatus(HttpServletResponse.SC_BAD_REQUEST);
                response.getWriter().write("{\"ok\":false,\"message\":\"Thiếu SĐT hoặc tên khách hàng.\"}");
                return;
            }

            try {
                KhachHang kh = banHangRepo.findKhachHangBySdt(sdtClean);
                if (kh == null) {
                    kh = new KhachHang();
                    kh.setSdt(sdtClean);
                    kh.setHoTen(tenClean);
                    if (!diaChiClean.isEmpty()) {
                        kh.setDiaChi(diaChiClean);
                    }
                    try (Session s = HibernateConfig.getFACTORY().openSession()) {
                        Transaction tx = s.beginTransaction();
                        s.persist(kh);
                        tx.commit();
                    }
                } else {
                    boolean changed = false;
                    if (!tenClean.isEmpty() && !tenClean.equals(kh.getHoTen())) {
                        kh.setHoTen(tenClean);
                        changed = true;
                    }
                    if (!diaChiClean.isEmpty() && !diaChiClean.equals(kh.getDiaChi())) {
                        kh.setDiaChi(diaChiClean);
                        changed = true;
                    }
                    if (changed) {
                        try (Session s = HibernateConfig.getFACTORY().openSession()) {
                            Transaction tx = s.beginTransaction();
                            s.merge(kh);
                            tx.commit();
                        }
                    }
                }

                String json = String.format(
                        "{\"ok\":true,\"maKH\":%s,\"sdtKH\":\"%s\",\"tenKH\":\"%s\",\"diaChiKH\":\"%s\"}",
                        kh.getMaKH() != null ? kh.getMaKH() : 0,
                        escapeJson(kh.getSdt()),
                        escapeJson(kh.getHoTen()),
                        escapeJson(kh.getDiaChi())
                );
                response.getWriter().write(json);
            } catch (Exception ex) {
                System.out.println("[BanHangServlet][addCustomer] Lỗi: " + ex.getClass().getName() + " - " + ex.getMessage());
                ex.printStackTrace();
                String detail = ex.getMessage() != null && !ex.getMessage().isBlank()
                        ? ex.getMessage()
                        : ex.getClass().getSimpleName();
                response.setStatus(HttpServletResponse.SC_INTERNAL_SERVER_ERROR);
                response.getWriter().write("{\"ok\":false,\"message\":\"" + escapeJson(detail) + "\"}");
            }
            return;
        }

        if ("checkout".equals(action) && !gioHang.isEmpty()) {
            HoaDon hd = new HoaDon();
            LocalDateTime now = LocalDateTime.now();
            hd.setNgayLap(now);
            hd.setTrangThaiHoaDon("Đã thanh toán");
            String phuongThuc = request.getParameter("phuongThucThanhToan");
            String phuongThucClean = (phuongThuc != null && !phuongThuc.isBlank()) ? phuongThuc.trim() : "Tiền mặt";
            hd.setPhuongThucThanhToan(phuongThucClean);
            Object userObj = session.getAttribute("userLogin");
            if (userObj instanceof NhanVien nv) {
                hd.setNhanVien(nv);
            }
            int maKH = parseIntSafe(request.getParameter("maKH"));
            String sdtKH = request.getParameter("sdtKH");
            String tenKH = request.getParameter("tenKH");
            String diaChiKH = request.getParameter("diaChiKH");
            String sdtClean = (sdtKH != null) ? sdtKH.trim() : "";
            String tenClean = (tenKH != null) ? tenKH.trim() : "";
            String diaChiClean = (diaChiKH != null) ? diaChiKH.trim() : "";
            if (!sdtClean.isEmpty()) {
                hd.setSdt(sdtClean);
            }
            if (!tenClean.isEmpty()) {
                hd.setHoTen(tenClean);
            }
            KhachHang kh = banHangRepo.findKhachHangBySdt(sdtClean);
            if (kh != null) {
                if (!tenClean.isEmpty()) kh.setHoTen(tenClean);
                if (!diaChiClean.isEmpty()) kh.setDiaChi(diaChiClean);
                hd.setKhachHang(kh);
                if (hd.getHoTen() == null || hd.getHoTen().isBlank()) {
                    hd.setHoTen(kh.getHoTen());
                }
            } else if (!sdtClean.isEmpty() && !tenClean.isEmpty()) {
                KhachHang newKh = new KhachHang();
                newKh.setSdt(sdtClean);
                newKh.setHoTen(tenClean);
                if (!diaChiClean.isEmpty()) newKh.setDiaChi(diaChiClean);
                hd.setKhachHang(newKh);
            }
            boolean daTungMua = banHangRepo.hasPreviousOrders(
                    kh != null ? kh.getMaKH() : (maKH > 0 ? maKH : null),
                    sdtClean
            );
            double tamTinh = tinhTongTien(gioHang);
            double tienGiam = 0.0;
            String maGiamGia = request.getParameter("maGiamGia");
            String maGiamGiaClean = (maGiamGia != null) ? maGiamGia.trim().toUpperCase() : "";
            if (!maGiamGiaClean.isEmpty()) {
                MaGiamGia voucher = banHangRepo.findMaGiamGiaByCode(maGiamGiaClean);
                tienGiam = (voucher != null) ? banHangRepo.tinhTienGiam(voucher, tamTinh, daTungMua) : 0.0;
                if (voucher == null || tienGiam <= 0) {
                    response.sendRedirect(request.getContextPath() + "/BanHang?error=voucher");
                    return;
                }
            }
            double giaTriDonHang = Math.max(0.0, tamTinh - tienGiam);
            String daXacNhanCk = request.getParameter("chuyenKhoanThanhCong");
            boolean ckThanhCong = "true".equalsIgnoreCase(daXacNhanCk != null ? daXacNhanCk.trim() : "");
            if ("Chuyển khoản".equalsIgnoreCase(phuongThucClean) && giaTriDonHang > 0 && !ckThanhCong) {
                response.sendRedirect(request.getContextPath() + "/BanHang?error=chuyenkhoan");
                return;
            }
            String rawTienKhachDua = request.getParameter("tienKhachDua");
            boolean daNhapTienKhach = rawTienKhachDua != null && !rawTienKhachDua.trim().isEmpty();
            double tienKhachDua = parseDoubleSafe(rawTienKhachDua);
            if ("Tiền mặt".equalsIgnoreCase(phuongThucClean) && giaTriDonHang > 0) {
                if (!daNhapTienKhach || tienKhachDua < giaTriDonHang) {
                    response.sendRedirect(request.getContextPath() + "/BanHang?error=tienkhach");
                    return;
                }
            }
            double tienThua = "Tiền mặt".equalsIgnoreCase(phuongThucClean)
                    ? Math.max(0.0, tienKhachDua - giaTriDonHang)
                    : 0.0;
            hd.setTienThua(tienThua);
            List<ChiTietHoaDon> chiTiets = new ArrayList<>();
            for (GioHangItem item : gioHang) {
                ChiTietHoaDon hdct = new ChiTietHoaDon();
                hdct.setSanPhamChiTiet(item.getSanPhamChiTiet());
                hdct.setSoLuong(item.getSoLuong());
                hdct.setDonGia(item.getSanPhamChiTiet().getGiaBan());
                chiTiets.add(hdct);
            }
            boolean ok = banHangRepo.thanhToan(hd, chiTiets, maGiamGiaClean, true);
            if (ok) {
                gioHang.clear();
                session.setAttribute("doanhThuVuaBan", giaTriDonHang);
                session.setAttribute("tienThuaVuaBan", tienThua);
                session.setAttribute("tienKhachDuaVuaBan", tienKhachDua);
                session.setAttribute("tienGiamVuaBan", tienGiam);
                session.setAttribute("maHoaDonVuaBan", hd.getMaHD());
                session.setAttribute("hoaDonVuaBan", hd);
                session.setAttribute("chiTietHoaDonVuaBan", chiTiets);
                session.setAttribute("ngayLapHoaDonVuaBan", now.format(DateTimeFormatter.ofPattern("dd/MM/yyyy HH:mm")));
                response.sendRedirect(request.getContextPath() + "/BanHang?paid=1");
                return;
            } else {
                System.out.println("[BanHangServlet][checkout] thanhToan() trả về false -> redirect error=1 (voucher=" + maGiamGiaClean + ", sdt=" + sdtClean + ")");
                response.sendRedirect(request.getContextPath() + "/BanHang?error=1");
                return;
            }
        }
        response.sendRedirect(request.getContextPath() + "/BanHang");
    }

    private String escapeJson(String raw) {
        if (raw == null) return "";
        return raw.replace("\\", "\\\\")
                .replace("\"", "\\\"")
                .replace("\n", "\\n")
                .replace("\r", "\\r");
    }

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

    private String resolveAnhByMau(HttpServletRequest request, SanPhamChiTiet spct) {
        if (spct != null && spct.getSanPham() != null) {
            int maSP = spct.getSanPham().getMaSP();
            int maMau = (spct.getMauSac() != null) ? spct.getMauSac().getMaMau() : 0;
            if (maSP > 0 && maMau > 0) {
                String found = findSavedColorImage(request, maSP, maMau);
                if (found != null) {
                    return found;
                }
            }
            if (spct.getSanPham().getAnh() != null && !spct.getSanPham().getAnh().isBlank()) {
                return spct.getSanPham().getAnh().trim();
            }
        }
        return "AH9.png";
    }

    private String findSavedColorImage(HttpServletRequest request, int maSP, int maMau) {
        String baseName = "sp_" + maSP + "_mau_" + maMau;
        String[] exts = {".jpg", ".jpeg", ".png", ".webp", ".gif"};
        List<Path> dirs = new ArrayList<>();
        String realImgDir = request.getServletContext().getRealPath("/img");
        if (realImgDir != null && !realImgDir.isBlank()) {
            dirs.add(Path.of(realImgDir));
        }
        dirs.add(Path.of("src", "main", "webapp", "img"));
        dirs.add(Path.of("webapp", "img"));
        for (String ext : exts) {
            String fileName = baseName + ext;
            for (Path dir : dirs) {
                if (Files.isRegularFile(dir.resolve(fileName))) {
                    return fileName;
                }
            }
        }
        return null;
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

    private double parseDoubleSafe(String raw) {
        if (raw == null || raw.isBlank()) return 0.0;
        try {
            return Double.parseDouble(raw.trim());
        } catch (NumberFormatException e) {
            return 0.0;
        }
    }
}
