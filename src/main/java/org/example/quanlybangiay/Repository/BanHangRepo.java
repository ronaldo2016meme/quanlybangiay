package org.example.quanlybangiay.Repository;

import jakarta.persistence.Query;
import org.example.quanlybangiay.Model.ChiTietHoaDon;
import org.example.quanlybangiay.Model.HoaDon;
import org.example.quanlybangiay.Model.SanPhamChiTiet;
import org.example.quanlybangiay.Util.HibernateConfig;
import org.hibernate.Session;
import org.hibernate.Transaction;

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

    // Lưu HoaDon + HoaDonChiTiet và trừ tồn kho SanPhamChiTiet trong cùng 1 transaction
    public boolean thanhToan(HoaDon hoaDon, List<ChiTietHoaDon> chiTiets) {
        if (hoaDon == null || chiTiets == null || chiTiets.isEmpty()) {
            return false;
        }
        Transaction transaction = null;
        try (Session session = HibernateConfig.getFACTORY().openSession()) {
            transaction = session.beginTransaction();

            if (hoaDon.getNgayLap() == null) {
                hoaDon.setNgayLap(LocalDateTime.now());
            }
            session.persist(hoaDon);
            session.flush();

            double tongTien = 0.0;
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

                tongTien += donGia * soLuongMua;
            }

            hoaDon.setTongTien(tongTien);
            session.merge(hoaDon);

            transaction.commit();
            return true;
        } catch (Exception e) {
            if (transaction != null && transaction.isActive()) {
                transaction.rollback();
            }
            e.printStackTrace();
            return false;
        }
    }
}