package org.example.quanlybangiay.Repository;

import jakarta.persistence.Query;
import org.example.quanlybangiay.Model.ChiTietHoaDon;
import org.example.quanlybangiay.Model.HoaDon;
import org.example.quanlybangiay.Model.KhachHang;
import org.example.quanlybangiay.Model.MaGiamGia;
import org.example.quanlybangiay.Model.NhanVien;
import org.example.quanlybangiay.Model.SanPhamChiTiet;
import org.example.quanlybangiay.Util.HibernateConfig;
import org.hibernate.Session;
import org.hibernate.Transaction;
import org.hibernate.resource.transaction.spi.TransactionStatus;

import java.time.LocalDateTime;
import java.util.ArrayList;
import java.util.Collections;
import java.util.List;

public class BanHangRepo {

    public List<SanPhamChiTiet> getAllBienThe() {
        try (Session session = HibernateConfig.getFACTORY().openSession()) {
            Query query = session.createQuery("SELECT spct FROM SanPhamChiTiet spct ORDER BY spct.maSPCT DESC");
            return query.getResultList();
        } catch (Exception e) {
            e.printStackTrace();
            return Collections.emptyList();
        }
    }

    public List<SanPhamChiTiet> searchBienThe(String keyword) {
        try (Session session = HibernateConfig.getFACTORY().openSession()) {
            String hql = "SELECT spct FROM SanPhamChiTiet spct WHERE LOWER(spct.sanPham.tenSP) LIKE :kw "
                    + "OR LOWER(spct.mauSac.tenMau) LIKE :kw "
                    + "OR LOWER(spct.size.tenSize) LIKE :kw";
            Query query = session.createQuery(hql);
            query.setParameter("kw", "%" + keyword.trim().toLowerCase() + "%");
            return query.getResultList();
        } catch (Exception e) {
            e.printStackTrace();
            return Collections.emptyList();
        }
    }

    public SanPhamChiTiet getBienTheById(int maSPCT) {
        try (Session session = HibernateConfig.getFACTORY().openSession()) {
            return session.get(SanPhamChiTiet.class, maSPCT);
        } catch (Exception e) {
            e.printStackTrace();
            return null;
        }
    }

    public SanPhamChiTiet findBienTheByAttributes(int maSP, int maMau, int maSize) {
        try (Session session = HibernateConfig.getFACTORY().openSession()) {
            StringBuilder hql = new StringBuilder("SELECT spct FROM SanPhamChiTiet spct WHERE spct.sanPham.maSP = :maSP");
            if (maMau > 0) {
                hql.append(" AND spct.mauSac.maMau = :maMau");
            }
            if (maSize > 0) {
                hql.append(" AND spct.size.maSize = :maSize");
            }
            Query query = session.createQuery(hql.toString());
            query.setParameter("maSP", maSP);
            if (maMau > 0) {
                query.setParameter("maMau", maMau);
            }
            if (maSize > 0) {
                query.setParameter("maSize", maSize);
            }
            query.setMaxResults(1);
            List<?> list = query.getResultList();
            return list.isEmpty() ? null : (SanPhamChiTiet) list.get(0);
        } catch (Exception e) {
            e.printStackTrace();
            return null;
        }
    }

    public boolean dieuChinhTonKhoKhiGioHang(int maSPCT, int deltaSoLuong) {
        if (maSPCT <= 0) {
            return false;
        }
        if (deltaSoLuong == 0) {
            return true;
        }
        Transaction transaction = null;
        try (Session session = HibernateConfig.getFACTORY().openSession()) {
            transaction = session.beginTransaction();
            SanPhamChiTiet spct = session.get(SanPhamChiTiet.class, maSPCT);
            if (spct == null) {
                return false;
            }
            int tonHienTai = spct.getSoLuongTon() != null ? spct.getSoLuongTon() : 0;
            if (deltaSoLuong > 0 && tonHienTai < deltaSoLuong) {
                return false;
            }
            int tonMoi = tonHienTai - deltaSoLuong;
            if (tonMoi < 0) {
                return false;
            }
            spct.setSoLuongTon(tonMoi);
            if (tonMoi == 0) {
                spct.setTrangThai("Hết hàng");
            } else if ("Hết hàng".equalsIgnoreCase(spct.getTrangThai())
                    || "Het hang".equalsIgnoreCase(spct.getTrangThai())) {
                spct.setTrangThai("Còn hàng");
            }
            session.merge(spct);
            transaction.commit();
            return true;
        } catch (Exception e) {
            e.printStackTrace();
            try {
                if (transaction != null && transaction.isActive()
                        && transaction.getStatus() != TransactionStatus.MARKED_ROLLBACK) {
                    transaction.rollback();
                }
            } catch (Exception rbEx) {
                rbEx.printStackTrace();
            }
            return false;
        }
    }

    private String normalizeDigits(String raw) {
        if (raw == null) return "";
        return raw.replaceAll("\\D+", "").trim();
    }

    public KhachHang findKhachHangBySdt(String sdt) {
        String targetDigits = normalizeDigits(sdt);
        if (targetDigits.isEmpty()) {
            return null;
        }
        try (Session session = HibernateConfig.getFACTORY().openSession()) {
            List<KhachHang> all = session.createQuery("SELECT kh FROM KhachHang kh", KhachHang.class).getResultList();
            for (KhachHang kh : all) {
                if (kh != null && targetDigits.equals(normalizeDigits(kh.getSdt()))) {
                    return kh;
                }
            }
            return null;
        } catch (Exception e) {
            e.printStackTrace();
            return null;
        }
    }

    public List<MaGiamGia> getAllMaGiamGia() {
        try (Session session = HibernateConfig.getFACTORY().openSession()) {
            return session.createQuery("SELECT mgg FROM MaGiamGia mgg", MaGiamGia.class).getResultList();
        } catch (Exception e) {
            e.printStackTrace();
            return Collections.emptyList();
        }
    }

    public List<KhachHang> getAllKhachHang() {
        try (Session session = HibernateConfig.getFACTORY().openSession()) {
            return session.createQuery("SELECT kh FROM KhachHang kh", KhachHang.class).getResultList();
        } catch (Exception e) {
            e.printStackTrace();
            return Collections.emptyList();
        }
    }

    private MaGiamGia findVoucherInSession(Session session, String maCode) {
        if (maCode == null || maCode.trim().isEmpty()) {
            return null;
        }
        String target = maCode.trim().toUpperCase();
        List<MaGiamGia> all = session.createQuery("SELECT mgg FROM MaGiamGia mgg", MaGiamGia.class).getResultList();
        for (MaGiamGia mgg : all) {
            if (mgg != null && mgg.getMaCode() != null) {
                String codeDb = mgg.getMaCode().trim().toUpperCase();
                if (target.equals(codeDb)) {
                    return mgg;
                }
            }
        }
        return null;
    }

    public MaGiamGia findMaGiamGiaByCode(String maCode) {
        if (maCode == null || maCode.trim().isEmpty()) {
            return null;
        }
        try (Session session = HibernateConfig.getFACTORY().openSession()) {
            return findVoucherInSession(session, maCode);
        } catch (Exception e) {
            e.printStackTrace();
            return null;
        }
    }

    private boolean isWelcomeCode(MaGiamGia voucher) {
        if (voucher == null || voucher.getMaCode() == null) return false;
        return voucher.getMaCode().trim().toUpperCase().startsWith("WELCOME");
    }

    private boolean isVoucherUsable(MaGiamGia voucher) {
        if (voucher == null) return false;
        String tt = voucher.getTrangThai() != null ? voucher.getTrangThai().trim() : "";
        return "Đang diễn ra".equalsIgnoreCase(tt) || "Đang áp dụng".equalsIgnoreCase(tt);
    }

    /**
     * Lấy danh sách SĐT (đã chuẩn hóa) của các khách hàng đã từng có đơn hợp lệ trong 1 lần query duy nhất.
     */
    public List<String> getReturningCustomerPhones() {
        List<String> result = new ArrayList<>();
        try (Session session = HibernateConfig.getFACTORY().openSession()) {
            List<HoaDon> allHd = session.createQuery("SELECT hd FROM HoaDon hd", HoaDon.class).getResultList();
            for (HoaDon hd : allHd) {
                if (hd == null) continue;
                String tt = hd.getTrangThaiHoaDon();
                if (tt != null && (tt.equalsIgnoreCase("Đã hủy") || tt.equalsIgnoreCase("Hủy"))) {
                    continue;
                }
                String rawSdt = (hd.getSdt() != null && !hd.getSdt().isBlank())
                        ? hd.getSdt()
                        : (hd.getKhachHang() != null ? hd.getKhachHang().getSdt() : "");
                String digits = normalizeDigits(rawSdt);
                if (!digits.isEmpty() && !result.contains(digits)) {
                    result.add(digits);
                }
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
        return result;
    }

    public boolean hasPreviousOrders(Integer maKH, String sdt) {
        String digits = normalizeDigits(sdt);
        if ((maKH == null || maKH <= 0) && digits.isEmpty()) {
            return false;
        }
        try (Session session = HibernateConfig.getFACTORY().openSession()) {
            return hasPreviousOrdersInSession(session, maKH, digits, null);
        } catch (Exception e) {
            e.printStackTrace();
            return false;
        }
    }

    private boolean hasPreviousOrdersInSession(Session session, Integer maKH, String digits, Integer excludeMaHD) {
        if ((maKH == null || maKH <= 0) && (digits == null || digits.isEmpty())) {
            return false;
        }
        List<HoaDon> allHd = session.createQuery("SELECT hd FROM HoaDon hd", HoaDon.class).getResultList();
        for (HoaDon hd : allHd) {
            if (hd == null) continue;
            if (excludeMaHD != null && hd.getMaHD() != null && hd.getMaHD().equals(excludeMaHD)) {
                continue;
            }
            String tt = hd.getTrangThaiHoaDon();
            if (tt != null && (tt.equalsIgnoreCase("Đã hủy") || tt.equalsIgnoreCase("Hủy"))) {
                continue;
            }
            if (maKH != null && maKH > 0 && hd.getKhachHang() != null
                    && hd.getKhachHang().getMaKH() != null && hd.getKhachHang().getMaKH().equals(maKH)) {
                return true;
            }
            if (digits != null && !digits.isEmpty()) {
                String hdSdt = hd.getSdt() != null ? hd.getSdt()
                        : (hd.getKhachHang() != null ? hd.getKhachHang().getSdt() : "");
                if (digits.equals(normalizeDigits(hdSdt))) {
                    return true;
                }
            }
        }
        return false;
    }

    public double tinhTienGiam(MaGiamGia voucher, double tamTinh, boolean daTungMua) {
        if (voucher == null || tamTinh <= 0) {
            return 0.0;
        }
        if (!isVoucherUsable(voucher)) {
            return 0.0;
        }
        if (voucher.getSoLuongTon() != null && voucher.getSoLuongTon() <= 0) {
            return 0.0;
        }
        if (isWelcomeCode(voucher) && daTungMua) {
            return 0.0;
        }

        double phanTram = (voucher.getPhanTramGiam() != null) ? voucher.getPhanTramGiam() : 0.0;
        if (phanTram <= 0) {
            return 0.0;
        }

        double giam = (tamTinh * Math.min(100.0, phanTram)) / 100.0;
        return Math.min(Math.max(0.0, giam), tamTinh);
    }

    public boolean thanhToan(HoaDon hoaDon, List<ChiTietHoaDon> chiTiets) {
        return thanhToan(hoaDon, chiTiets, null, true);
    }

    public boolean thanhToan(HoaDon hoaDon, List<ChiTietHoaDon> chiTiets, String maCodeGiamGia) {
        return thanhToan(hoaDon, chiTiets, maCodeGiamGia, true);
    }

    public boolean thanhToan(HoaDon hoaDon, List<ChiTietHoaDon> chiTiets, String maCodeGiamGia, boolean daTruTonKhiVaoGio) {
        if (hoaDon == null || chiTiets == null || chiTiets.isEmpty()) {
            System.out.println("[BanHangRepo][thanhToan] Dữ liệu đầu vào rỗng.");
            return false;
        }
        Transaction transaction = null;
        try (Session session = HibernateConfig.getFACTORY().openSession()) {
            transaction = session.beginTransaction();

            if (hoaDon.getNgayLap() == null) {
                hoaDon.setNgayLap(LocalDateTime.now());
            }
            if (hoaDon.getTrangThaiHoaDon() == null || hoaDon.getTrangThaiHoaDon().isBlank()) {
                hoaDon.setTrangThaiHoaDon("Đã thanh toán");
            }

            if (hoaDon.getNhanVien() != null && hoaDon.getNhanVien().getMaNV() != null
                    && hoaDon.getNhanVien().getMaNV() > 0) {
                NhanVien nvDB = session.get(NhanVien.class, hoaDon.getNhanVien().getMaNV());
                hoaDon.setNhanVien(nvDB);
            } else {
                hoaDon.setNhanVien(null);
            }

            KhachHang khInput = hoaDon.getKhachHang();
            String sdtClean = hoaDon.getSdt() != null ? hoaDon.getSdt().trim()
                    : (khInput != null && khInput.getSdt() != null ? khInput.getSdt().trim() : "");
            String tenClean = hoaDon.getHoTen() != null ? hoaDon.getHoTen().trim()
                    : (khInput != null && khInput.getHoTen() != null ? khInput.getHoTen().trim() : "");
            String diaChiClean = (khInput != null && khInput.getDiaChi() != null) ? khInput.getDiaChi().trim() : "";

            KhachHang khDB = null;
            if (khInput != null && khInput.getMaKH() != null && khInput.getMaKH() > 0) {
                khDB = session.get(KhachHang.class, khInput.getMaKH());
            }
            if (khDB == null && !sdtClean.isEmpty()) {
                String targetDigits = normalizeDigits(sdtClean);
                List<KhachHang> allKh = session.createQuery("SELECT kh FROM KhachHang kh", KhachHang.class).getResultList();
                for (KhachHang k : allKh) {
                    if (k != null && targetDigits.equals(normalizeDigits(k.getSdt()))) {
                        khDB = k;
                        break;
                    }
                }
            }

            if (khDB != null) {
                if (!tenClean.isEmpty()) {
                    khDB.setHoTen(tenClean);
                }
                if (!diaChiClean.isEmpty()) {
                    khDB.setDiaChi(diaChiClean);
                }
                session.merge(khDB);
                hoaDon.setKhachHang(khDB);
                if (hoaDon.getHoTen() == null || hoaDon.getHoTen().isBlank()) {
                    hoaDon.setHoTen(khDB.getHoTen());
                }
                if (hoaDon.getSdt() == null || hoaDon.getSdt().isBlank()) {
                    hoaDon.setSdt(khDB.getSdt());
                }
            } else if (!sdtClean.isEmpty()) {
                KhachHang newKh = new KhachHang();
                newKh.setSdt(sdtClean);
                newKh.setHoTen(!tenClean.isEmpty() ? tenClean : ("Khách hàng " + sdtClean));
                if (!diaChiClean.isEmpty()) {
                    newKh.setDiaChi(diaChiClean);
                }
                session.persist(newKh);
                hoaDon.setKhachHang(newKh);
                hoaDon.setSdt(sdtClean);
                hoaDon.setHoTen(newKh.getHoTen());
            } else {
                hoaDon.setKhachHang(null);
                if (hoaDon.getHoTen() == null || hoaDon.getHoTen().isBlank()) {
                    hoaDon.setHoTen("Khách lẻ");
                }
            }

            hoaDon.setTongTien(0.0);
            hoaDon.setTienGiam(0.0);
            session.persist(hoaDon);
            session.flush();

            double tamTinh = 0.0;
            for (ChiTietHoaDon item : chiTiets) {
                SanPhamChiTiet spctDB = session.get(SanPhamChiTiet.class, item.getSanPhamChiTiet().getMaSPCT());
                if (spctDB == null) {
                    throw new IllegalStateException("Không tìm thấy biến thể sản phẩm");
                }

                int soLuongMua = item.getSoLuong();
                if (soLuongMua <= 0) {
                    throw new IllegalStateException("Số lượng mua không hợp lệ cho SPCT #" + spctDB.getMaSPCT());
                }

                if (!daTruTonKhiVaoGio) {
                    int tonHienTai = spctDB.getSoLuongTon() != null ? spctDB.getSoLuongTon() : 0;
                    if (tonHienTai < soLuongMua) {
                        throw new IllegalStateException("Không đủ tồn kho cho SPCT #" + spctDB.getMaSPCT());
                    }
                    int tonMoi = tonHienTai - soLuongMua;
                    spctDB.setSoLuongTon(tonMoi);
                    if (tonMoi == 0) {
                        spctDB.setTrangThai("Hết hàng");
                    }
                    session.merge(spctDB);
                }

                double donGia = spctDB.getGiaBan() != null ? spctDB.getGiaBan() : 0.0;
                item.setHoaDon(hoaDon);
                item.setSanPhamChiTiet(spctDB);
                item.setDonGia(donGia);
                session.persist(item);

                tamTinh += donGia * soLuongMua;
            }

            boolean daTungMua = hasPreviousOrdersInSession(
                    session,
                    hoaDon.getKhachHang() != null ? hoaDon.getKhachHang().getMaKH() : null,
                    normalizeDigits(sdtClean),
                    hoaDon.getMaHD()
            );

            double tienGiam = 0.0;
            if (maCodeGiamGia != null && !maCodeGiamGia.trim().isEmpty()) {
                MaGiamGia voucherDB = findVoucherInSession(session, maCodeGiamGia);
                if (voucherDB == null) {
                    throw new IllegalStateException("Mã giảm giá không tồn tại: " + maCodeGiamGia);
                }
                if (!isVoucherUsable(voucherDB)) {
                    throw new IllegalStateException("Mã giảm giá không khả dụng: " + voucherDB.getTrangThai());
                }
                tienGiam = tinhTienGiam(voucherDB, tamTinh, daTungMua);
                if (tienGiam <= 0) {
                    throw new IllegalStateException("Tiền giảm <= 0 cho mã: " + maCodeGiamGia);
                }
                if (voucherDB.getSoLuongTon() != null && voucherDB.getSoLuongTon() > 0) {
                    int tonVoucherMoi = voucherDB.getSoLuongTon() - 1;
                    voucherDB.setSoLuongTon(tonVoucherMoi);
                    if (tonVoucherMoi == 0) {
                        voucherDB.setTrangThai("Hết hạn");
                    }
                    session.merge(voucherDB);
                }
                hoaDon.setMaGiamGia(voucherDB);
            }

            hoaDon.setTongTien(tamTinh);
            hoaDon.setTienGiam(tienGiam);
            session.merge(hoaDon);

            transaction.commit();
            return true;
        } catch (Exception e) {
            Throwable root = e;
            while (root.getCause() != null) {
                root = root.getCause();
            }
            System.out.println("[BanHangRepo][thanhToan] Lỗi: " + e.getClass().getName() + " - " + e.getMessage());
            System.out.println("[BanHangRepo][thanhToan] Nguyên nhân gốc: " + root.getClass().getName() + " - " + root.getMessage());
            e.printStackTrace();
            try {
                if (transaction != null && transaction.isActive()
                        && transaction.getStatus() != TransactionStatus.MARKED_ROLLBACK) {
                    transaction.rollback();
                }
            } catch (Exception rbEx) {
                System.out.println("[BanHangRepo][thanhToan] Lỗi rollback: " + rbEx.getMessage());
            }
            return false;
        }
    }
}
