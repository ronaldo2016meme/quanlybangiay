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

    // Tìm khách hàng theo SĐT (trả về null nếu để trống hoặc không tồn tại)
    public KhachHang findKhachHangBySdt(String sdt) {
        if (sdt == null || sdt.trim().isEmpty()) {
            return null;
        }
        try (Session session = HibernateConfig.getFACTORY().openSession()) {
            Query query = session.createQuery("FROM KhachHang kh WHERE TRIM(kh.sdt) = :sdt");
            query.setParameter("sdt", sdt.trim());
            query.setMaxResults(1);
            List<?> list = query.getResultList();
            return list.isEmpty() ? null : (KhachHang) list.get(0);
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
            Query query = session.createQuery("FROM KhachHang");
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

    // Tính số tiền giảm hợp lệ dựa trên tạm tính và mã giảm giá
    public double tinhTienGiam(MaGiamGia voucher, double tamTinh) {
        if (voucher == null || tamTinh <= 0) {
            return 0.0;
        }
        LocalDateTime now = LocalDateTime.now();
        if (voucher.getNgayBatDau() != null && now.isBefore(voucher.getNgayBatDau())) {
            return 0.0;
        }
        if (voucher.getNgayKetThuc() != null && now.isAfter(voucher.getNgayKetThuc())) {
            return 0.0;
        }
        if (voucher.getSoLuongTon() != null && voucher.getSoLuongTon() <= 0) {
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
            if (hoaDon.getKhachHang() != null && hoaDon.getKhachHang().getMaKH() > 0) {
                KhachHang khDB = session.get(KhachHang.class, hoaDon.getKhachHang().getMaKH());
                if (khDB != null) {
                    hoaDon.setKhachHang(khDB);
                }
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
                tienGiam = tinhTienGiam(voucherDB, tamTinh);
                if (tienGiam <= 0) {
                    throw new IllegalStateException("Mã giảm giá không hợp lệ, hết hạn hoặc hết lượt sử dụng");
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