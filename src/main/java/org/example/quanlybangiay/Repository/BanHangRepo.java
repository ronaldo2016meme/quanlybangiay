package org.example.quanlybangiay.Repository;

import jakarta.persistence.Query;
import org.example.quanlybangiay.Model.ChiTietHoaDon;
import org.example.quanlybangiay.Model.HoaDon;
import org.example.quanlybangiay.Model.KhachHang;
import org.example.quanlybangiay.Model.MaGiamGia;
import org.example.quanlybangiay.Model.SanPhamChiTiet;
import org.example.quanlybangiay.Util.HibernateConfig;
import org.hibernate.Session;
import org.hibernate.Transaction;
import org.hibernate.resource.transaction.spi.TransactionStatus;

import java.time.LocalDate;
import java.time.LocalDateTime;
import java.util.Collections;
import java.util.List;

public class BanHangRepo {

    // Lấy toàn bộ biến thể giày để hiển thị và nhóm theo sản phẩm trên POS
    public List<SanPhamChiTiet> getAllBienThe() {
        try (Session session = HibernateConfig.getFACTORY().openSession()) {
            Query query = session.createQuery("FROM SanPhamChiTiet ORDER BY maSPCT DESC");
            return query.getResultList();
        } catch (Exception e) {
            e.printStackTrace();
            return Collections.emptyList();
        }
    }

    // Tìm biến thể theo tên sản phẩm, tên màu hoặc tên size
    public List<SanPhamChiTiet> searchBienThe(String keyword) {
        try (Session session = HibernateConfig.getFACTORY().openSession()) {
            String hql = "FROM SanPhamChiTiet spct WHERE LOWER(spct.sanPham.tenSP) LIKE :kw "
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

    // Lấy biến thể theo mã khóa chính maSPCT
    public SanPhamChiTiet getBienTheById(int maSPCT) {
        try (Session session = HibernateConfig.getFACTORY().openSession()) {
            return session.get(SanPhamChiTiet.class, maSPCT);
        } catch (Exception e) {
            e.printStackTrace();
            return null;
        }
    }

    // Tìm biến thể đúng theo mã sản phẩm + mã màu + mã size khi bấm Thêm từ ô sản phẩm
    public SanPhamChiTiet findBienTheByAttributes(int maSP, int maMau, int maSize) {
        try (Session session = HibernateConfig.getFACTORY().openSession()) {
            StringBuilder hql = new StringBuilder("FROM SanPhamChiTiet spct WHERE spct.sanPham.maSP = :maSP");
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

    private String normalizeDigits(String raw) {
        if (raw == null) return "";
        return raw.replaceAll("\\D+", "").trim();
    }

    // Tìm khách hàng theo SĐT (chuẩn hóa chữ số, trả về null nếu để trống hoặc không tồn tại)
    public KhachHang findKhachHangBySdt(String sdt) {
        String targetDigits = normalizeDigits(sdt);
        if (targetDigits.isEmpty()) {
            return null;
        }
        try (Session session = HibernateConfig.getFACTORY().openSession()) {
            List<KhachHang> all = session.createQuery("FROM KhachHang", KhachHang.class).getResultList();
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

    // Lấy danh sách mã giảm giá để đổ ra POS tính tiền trước khi thanh toán
    public List<MaGiamGia> getAllMaGiamGia() {
        try (Session session = HibernateConfig.getFACTORY().openSession()) {
            Query query = session.createQuery("FROM MaGiamGia ORDER BY MaMGG DESC");
            return query.getResultList();
        } catch (Exception e) {
            e.printStackTrace();
            return Collections.emptyList();
        }
    }

    public List<KhachHang> getAllKhachHang() {
        try (Session session = HibernateConfig.getFACTORY().openSession()) {
            Query query = session.createQuery("FROM KhachHang ORDER BY maKH DESC");
            return query.getResultList();
        } catch (Exception e) {
            e.printStackTrace();
            return Collections.emptyList();
        }
    }

    // Tìm mã giảm giá theo mã code (không phân biệt hoa/thường)
    public MaGiamGia findMaGiamGiaByCode(String maCode) {
        if (maCode == null || maCode.trim().isEmpty()) {
            return null;
        }
        try (Session session = HibernateConfig.getFACTORY().openSession()) {
            Query query = session.createQuery("FROM MaGiamGia m WHERE UPPER(TRIM(m.maCode)) = :code");
            query.setParameter("code", maCode.trim().toUpperCase());
            query.setMaxResults(1);
            List<?> list = query.getResultList();
            return list.isEmpty() ? null : (MaGiamGia) list.get(0);
        } catch (Exception e) {
            e.printStackTrace();
            return null;
        }
    }

    private boolean isWelcomeCode(MaGiamGia voucher) {
        if (voucher == null || voucher.getMaCode() == null) return false;
        return voucher.getMaCode().trim().toUpperCase().startsWith("WELCOME");
    }

    public boolean hasPreviousOrders(Integer maKH, String sdt) {
        String digits = normalizeDigits(sdt);
        if ((maKH == null || maKH <= 0) && digits.isEmpty()) {
            return false;
        }
        try (Session session = HibernateConfig.getFACTORY().openSession()) {
            return hasPreviousOrdersInSession(session, maKH, digits);
        } catch (Exception e) {
            e.printStackTrace();
            return false;
        }
    }

    private boolean hasPreviousOrdersInSession(Session session, Integer maKH, String digits) {
        if ((maKH == null || maKH <= 0) && (digits == null || digits.isEmpty())) {
            return false;
        }
        List<HoaDon> allHd = session.createQuery("FROM HoaDon", HoaDon.class).getResultList();
        for (HoaDon hd : allHd) {
            if (hd == null) continue;
            String tt = hd.getTrangThaiHoaDon();
            if (tt != null && (tt.equalsIgnoreCase("Đã hủy") || tt.equalsIgnoreCase("Hủy"))) {
                continue;
            }
            if (maKH != null && maKH > 0 && hd.getKhachHang() != null && hd.getKhachHang().getMaKH() == maKH) {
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

    public double tinhTienGiam(MaGiamGia voucher, double tamTinh) {
        return tinhTienGiam(voucher, tamTinh, false);
    }

    // Tính số tiền giảm hợp lệ dựa trên tạm tính, ngày hiệu lực, lượt tồn và điều kiện đơn đầu tiên
    public double tinhTienGiam(MaGiamGia voucher, double tamTinh, boolean daTungMua) {
        if (voucher == null || tamTinh <= 0) {
            return 0.0;
        }
        if (voucher.getSoLuongTon() != null && voucher.getSoLuongTon() <= 0) {
            return 0.0;
        }
        if (voucher.getTrangThai() != null && voucher.getTrangThai().toLowerCase().contains("hết")) {
            return 0.0;
        }

        LocalDate today = LocalDate.now();
        if (voucher.getNgayBatDau() != null && today.isBefore(voucher.getNgayBatDau().toLocalDate())) {
            return 0.0;
        }
        if (voucher.getNgayKetThuc() != null && today.isAfter(voucher.getNgayKetThuc().toLocalDate())) {
            return 0.0;
        }
        if (isWelcomeCode(voucher) && daTungMua) {
            return 0.0;
        }

        double giam = 0.0;
        if (voucher.getPhanTramGiam() != null && voucher.getPhanTramGiam() > 0) {
            giam = (tamTinh * voucher.getPhanTramGiam()) / 100.0;
        }
        return Math.min(Math.max(0.0, giam), tamTinh);
    }

    // Lưu HoaDon + ChiTietHoaDon, trừ tồn kho SPCT & mã giảm giá trong cùng 1 transaction
    public boolean thanhToan(HoaDon hoaDon, List<ChiTietHoaDon> chiTiets) {
        return thanhToan(hoaDon, chiTiets, null);
    }

    public boolean thanhToan(HoaDon hoaDon, List<ChiTietHoaDon> chiTiets, String maCodeGiamGia) {
        if (hoaDon == null || chiTiets == null || chiTiets.isEmpty()) {
            return false;
        }
        Transaction transaction = null;
        try (Session session = HibernateConfig.getFACTORY().openSession()) {
            transaction = session.beginTransaction();

            if (hoaDon.getNgayLap() == null) {
                hoaDon.setNgayLap(LocalDateTime.now());
            }

            KhachHang khInput = hoaDon.getKhachHang();
            String sdtClean = hoaDon.getSdt() != null ? hoaDon.getSdt().trim()
                    : (khInput != null && khInput.getSdt() != null ? khInput.getSdt().trim() : "");
            String tenClean = hoaDon.getHoTen() != null ? hoaDon.getHoTen().trim()
                    : (khInput != null && khInput.getHoTen() != null ? khInput.getHoTen().trim() : "");
            String diaChiClean = (khInput != null && khInput.getDiaChi() != null) ? khInput.getDiaChi().trim() : "";

            KhachHang khDB = null;
            if (khInput != null && khInput.getMaKH() > 0) {
                khDB = session.get(KhachHang.class, khInput.getMaKH());
            }
            if (khDB == null && !sdtClean.isEmpty()) {
                String targetDigits = normalizeDigits(sdtClean);
                List<KhachHang> allKh = session.createQuery("FROM KhachHang", KhachHang.class).getResultList();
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
            }

            session.persist(hoaDon);
            session.flush();

            double tamTinh = 0.0;
            for (ChiTietHoaDon item : chiTiets) {
                SanPhamChiTiet spctDB = session.get(SanPhamChiTiet.class, item.getSanPhamChiTiet().getMaSPCT());
                if (spctDB == null) {
                    throw new IllegalStateException("Không tìm thấy biến thể sản phẩm");
                }

                int tonHienTai = spctDB.getSoLuongTon() != null ? spctDB.getSoLuongTon() : 0;
                int soLuongMua = item.getSoLuong();
                if (soLuongMua <= 0 || tonHienTai < soLuongMua) {
                    throw new IllegalStateException("Không đủ tồn kho cho SPCT #" + spctDB.getMaSPCT());
                }

                int tonMoi = tonHienTai - soLuongMua;
                spctDB.setSoLuongTon(tonMoi);
                if (tonMoi == 0) {
                    spctDB.setTrangThai("Hết hàng");
                }
                session.merge(spctDB);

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
                    normalizeDigits(sdtClean)
            );

            double tienGiam = 0.0;
            if (maCodeGiamGia != null && !maCodeGiamGia.trim().isEmpty()) {
                Query qVoucher = session.createQuery("FROM MaGiamGia m WHERE UPPER(TRIM(m.maCode)) = :code");
                qVoucher.setParameter("code", maCodeGiamGia.trim().toUpperCase());
                qVoucher.setMaxResults(1);
                List<?> vList = qVoucher.getResultList();
                MaGiamGia voucherDB = vList.isEmpty() ? null : (MaGiamGia) vList.get(0);

                if (voucherDB == null) {
                    throw new IllegalStateException("Mã giảm giá không tồn tại: " + maCodeGiamGia);
                }
                tienGiam = tinhTienGiam(voucherDB, tamTinh, daTungMua);
                if (tienGiam <= 0) {
                    throw new IllegalStateException("Mã giảm giá không hợp lệ, hết hạn, hết lượt hoặc không áp dụng cho khách hàng này");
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

            double tongThanhToan = Math.max(0.0, tamTinh - tienGiam);
            hoaDon.setTienGiam(tienGiam);
            hoaDon.setTongTien(tongThanhToan);
            session.merge(hoaDon);

            transaction.commit();
            return true;
        } catch (Exception e) {
            System.err.println("Lỗi thanh toán POS: " + e.getMessage());
            e.printStackTrace();
            try {
                if (transaction != null && transaction.isActive()
                        && transaction.getStatus() != TransactionStatus.MARKED_ROLLBACK) {
                    transaction.rollback();
                }
            } catch (Exception rbEx) {
                System.err.println("Bỏ qua lỗi rollback khi connection đã đóng: " + rbEx.getMessage());
            }
            return false;
        }
    }
}