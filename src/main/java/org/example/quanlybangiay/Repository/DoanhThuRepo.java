package org.example.quanlybangiay.Repository;

import jakarta.persistence.Query;
import org.example.quanlybangiay.Model.ChiTietHoaDon;
import org.example.quanlybangiay.Model.HoaDon;
import org.example.quanlybangiay.Model.NhanVien;
import org.example.quanlybangiay.Util.HibernateConfig;
import org.hibernate.Session;

import java.math.BigDecimal;
import java.time.LocalDate;
import java.time.LocalDateTime;
import java.time.LocalTime;
import java.util.ArrayList;
import java.util.Comparator;
import java.util.LinkedHashMap;
import java.util.List;
import java.util.Map;

public class DoanhThuRepo {

    public static class NhanVienDoanhThu {
        private final String tenNhanVien;
        private final int soHoaDon;
        private final double doanhThu;

        public NhanVienDoanhThu(String tenNhanVien, int soHoaDon, double doanhThu) {
            this.tenNhanVien = tenNhanVien;
            this.soHoaDon = soHoaDon;
            this.doanhThu = doanhThu;
        }

        public String getTenNhanVien() {
            return tenNhanVien;
        }

        public int getSoHoaDon() {
            return soHoaDon;
        }

        public double getDoanhThu() {
            return doanhThu;
        }
    }

    public static class SanPhamBanChay {
        private final String tenSanPham;
        private final int soLuongBan;
        private final double doanhThu;

        public SanPhamBanChay(String tenSanPham, int soLuongBan, double doanhThu) {
            this.tenSanPham = tenSanPham;
            this.soLuongBan = soLuongBan;
            this.doanhThu = doanhThu;
        }

        public String getTenSanPham() {
            return tenSanPham;
        }

        public int getSoLuongBan() {
            return soLuongBan;
        }

        public double getDoanhThu() {
            return doanhThu;
        }
    }

    public List<HoaDon> getHoaDonThongKe(LocalDate tuNgay, LocalDate denNgay, String phuongThuc) {
        try (Session session = HibernateConfig.getFACTORY().openSession()) {
            StringBuilder hql = new StringBuilder("FROM HoaDon WHERE 1=1 ");
            hql.append("AND (TrangThaiHoaDon IS NULL OR LOWER(TrangThaiHoaDon) NOT LIKE :huy) ");

            if (tuNgay != null) {
                hql.append("AND ngayLap >= :tuNgay ");
            }
            if (denNgay != null) {
                hql.append("AND ngayLap <= :denNgay ");
            }
            if (phuongThuc != null && !phuongThuc.isBlank()) {
                hql.append("AND LOWER(phuongThucThanhToan) LIKE :pttt ");
            }
            hql.append("ORDER BY ngayLap DESC, maHD DESC");

            Query query = session.createQuery(hql.toString());
            query.setParameter("huy", "%hủy%");

            if (tuNgay != null) {
                query.setParameter("tuNgay", tuNgay.atStartOfDay());
            }
            if (denNgay != null) {
                query.setParameter("denNgay", LocalDateTime.of(denNgay, LocalTime.MAX));
            }
            if (phuongThuc != null && !phuongThuc.isBlank()) {
                query.setParameter("pttt", "%" + phuongThuc.trim().toLowerCase() + "%");
            }

            @SuppressWarnings("unchecked")
            List<HoaDon> result = query.getResultList();
            return result;
        }
    }

    public List<SanPhamBanChay> getSanPhamBanChay(LocalDate tuNgay, LocalDate denNgay, String phuongThuc) {
        try (Session session = HibernateConfig.getFACTORY().openSession()) {
            StringBuilder hql = new StringBuilder(
                    "FROM ChiTietHoaDon ct WHERE ct.hoaDon IS NOT NULL " +
                            "AND (ct.hoaDon.TrangThaiHoaDon IS NULL OR LOWER(ct.hoaDon.TrangThaiHoaDon) NOT LIKE :huy) "
            );

            if (tuNgay != null) {
                hql.append("AND ct.hoaDon.ngayLap >= :tuNgay ");
            }
            if (denNgay != null) {
                hql.append("AND ct.hoaDon.ngayLap <= :denNgay ");
            }
            if (phuongThuc != null && !phuongThuc.isBlank()) {
                hql.append("AND LOWER(ct.hoaDon.phuongThucThanhToan) LIKE :pttt ");
            }

            Query query = session.createQuery(hql.toString());
            query.setParameter("huy", "%hủy%");

            if (tuNgay != null) {
                query.setParameter("tuNgay", tuNgay.atStartOfDay());
            }
            if (denNgay != null) {
                query.setParameter("denNgay", LocalDateTime.of(denNgay, LocalTime.MAX));
            }
            if (phuongThuc != null && !phuongThuc.isBlank()) {
                query.setParameter("pttt", "%" + phuongThuc.trim().toLowerCase() + "%");
            }

            @SuppressWarnings("unchecked")
            List<ChiTietHoaDon> chiTiets = query.getResultList();

            Map<String, int[]> qtyMap = new LinkedHashMap<>();
            Map<String, Double> revMap = new LinkedHashMap<>();

            for (ChiTietHoaDon ct : chiTiets) {
                if (ct == null) continue;
                String tenSP = "Sản phẩm";
                if (ct.getSanPhamChiTiet() != null && ct.getSanPhamChiTiet().getSanPham() != null) {
                    String rawName = ct.getSanPhamChiTiet().getSanPham().getTenSP();
                    if (rawName != null && !rawName.isBlank()) {
                        tenSP = rawName.trim();
                    }
                }
                int sl = (int) Math.round(toDouble(ct.getSoLuong()));
                double donGia = toDouble(ct.getDonGia());
                if (donGia <= 0 && ct.getSanPhamChiTiet() != null) {
                    donGia = toDouble(ct.getSanPhamChiTiet().getGiaBan());
                }
                double thanhTien = Math.max(0.0, sl * donGia);

                qtyMap.computeIfAbsent(tenSP, k -> new int[1])[0] += sl;
                revMap.put(tenSP, revMap.getOrDefault(tenSP, 0.0) + thanhTien);
            }

            List<SanPhamBanChay> result = new ArrayList<>();
            for (String tenSP : revMap.keySet()) {
                int sl = qtyMap.containsKey(tenSP) ? qtyMap.get(tenSP)[0] : 0;
                double dt = revMap.getOrDefault(tenSP, 0.0);
                result.add(new SanPhamBanChay(tenSP, sl, dt));
            }

            result.sort(Comparator.comparingDouble(SanPhamBanChay::getDoanhThu).reversed());
            return result;
        }
    }

    public List<NhanVienDoanhThu> tinhDoanhThuTheoNhanVien(List<HoaDon> danhSach) {
        if (danhSach == null || danhSach.isEmpty()) {
            return new ArrayList<>();
        }

        Map<String, int[]> countMap = new LinkedHashMap<>();
        Map<String, Double> revMap = new LinkedHashMap<>();

        for (HoaDon hd : danhSach) {
            if (hd == null) continue;
            NhanVien nv = hd.getNhanVien();
            String tenNV = "Chưa gán nhân viên";
            if (nv != null) {
                if (nv.getHoTen() != null && !nv.getHoTen().isBlank()) {
                    tenNV = nv.getHoTen().trim();
                } else {
                    tenNV = "NV #" + nv.getMaNV();
                }
            }

            countMap.computeIfAbsent(tenNV, k -> new int[1])[0] += 1;
            revMap.put(tenNV, revMap.getOrDefault(tenNV, 0.0) + tinhThucThuHoaDon(hd));
        }

        List<NhanVienDoanhThu> result = new ArrayList<>();
        for (String tenNV : revMap.keySet()) {
            int soHD = countMap.containsKey(tenNV) ? countMap.get(tenNV)[0] : 0;
            double dt = revMap.getOrDefault(tenNV, 0.0);
            result.add(new NhanVienDoanhThu(tenNV, soHD, dt));
        }

        result.sort(Comparator.comparingDouble(NhanVienDoanhThu::getDoanhThu).reversed());
        return result;
    }

    public double tinhThucThuHoaDon(HoaDon hd) {
        if (hd == null) return 0.0;
        double tong = toDouble(hd.getTongTien());
        double giam = toDouble(hd.getTienGiam());
        return Math.max(0.0, tong - giam);
    }

    public double tinhTongDoanhThu(List<HoaDon> danhSach) {
        if (danhSach == null) return 0.0;
        double sum = 0.0;
        for (HoaDon hd : danhSach) {
            sum += tinhThucThuHoaDon(hd);
        }
        return sum;
    }

    public double tinhTongTienGiam(List<HoaDon> danhSach) {
        if (danhSach == null) return 0.0;
        double sum = 0.0;
        for (HoaDon hd : danhSach) {
            if (hd == null) continue;
            sum += toDouble(hd.getTienGiam());
        }
        return sum;
    }

    public Map<LocalDate, Double> tinhDoanhThuTheoNgay(List<HoaDon> danhSach) {
        Map<LocalDate, Double> map = new LinkedHashMap<>();
        if (danhSach == null) return map;

        for (HoaDon hd : danhSach) {
            if (hd == null || hd.getNgayLap() == null) continue;
            LocalDate ngay = hd.getNgayLap().toLocalDate();
            map.put(ngay, map.getOrDefault(ngay, 0.0) + tinhThucThuHoaDon(hd));
        }
        return map;
    }

    public Map<String, Double> tinhDoanhThuTheoPhuongThuc(List<HoaDon> danhSach) {
        Map<String, Double> map = new LinkedHashMap<>();
        if (danhSach == null) return map;

        for (HoaDon hd : danhSach) {
            if (hd == null) continue;
            String pttt = hd.getPhuongThucThanhToan();
            String key = (pttt == null || pttt.isBlank()) ? "Khác" : pttt.trim();
            map.put(key, map.getOrDefault(key, 0.0) + tinhThucThuHoaDon(hd));
        }
        return map;
    }

    public static double toDouble(Object value) {
        if (value == null) return 0.0;
        if (value instanceof Number) {
            return ((Number) value).doubleValue();
        }
        if (value instanceof BigDecimal) {
            return ((BigDecimal) value).doubleValue();
        }
        try {
            return Double.parseDouble(value.toString().trim());
        } catch (NumberFormatException e) {
            return 0.0;
        }
    }
}