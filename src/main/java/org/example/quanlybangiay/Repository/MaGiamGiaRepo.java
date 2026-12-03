package org.example.quanlybangiay.Repository;

import jakarta.persistence.Query;
import org.example.quanlybangiay.Model.MaGiamGia;
import org.example.quanlybangiay.Util.HibernateConfig;
import org.hibernate.Session;
import org.hibernate.Transaction;

import java.time.LocalDateTime;
import java.util.List;

public class MaGiamGiaRepo {

    // Tu dong doi trang thai thanh "Het han" neu NgayKetThuc da qua thoi diem hien tai
    public void capNhatTrangThaiHetHan() {
        Session session = HibernateConfig.getFACTORY().openSession();
        Transaction tx = session.beginTransaction();

        List<MaGiamGia> list = session.createQuery("FROM MaGiamGia").getResultList();
        LocalDateTime now = LocalDateTime.now();

        for (MaGiamGia mgg : list) {
            if (mgg.getNgayKetThuc() != null && mgg.getNgayKetThuc().isBefore(now)) {
                if (!"Hết hạn".equals(mgg.getTrangThai())) {
                    mgg.setTrangThai("Hết hạn");
                    session.update(mgg);
                }
            }
        }

        tx.commit();
        session.close();
    }

    // Lay tat ca ma giam gia
    public List<MaGiamGia> getAllMaGiamGia() {
        Session session = HibernateConfig.getFACTORY().openSession();
        Query query = session.createQuery("FROM MaGiamGia ORDER BY MaMGG DESC");
        List<MaGiamGia> list = query.getResultList();
        session.close();
        return list;
    }

    // Tim kiem theo ma code hoac ten
    public List<MaGiamGia> searchMaGiamGia(String keyword) {
        Session session = HibernateConfig.getFACTORY().openSession();
        Query query = session.createQuery("FROM MaGiamGia WHERE MaCode LIKE :kw OR TenMGG LIKE :kw ORDER BY MaMGG DESC");
        query.setParameter("kw", "%" + keyword + "%");
        List<MaGiamGia> list = query.getResultList();
        session.close();
        return list;
    }

    // Them moi ma giam gia
    public void addMaGiamGia(MaGiamGia mgg) {
        Session session = HibernateConfig.getFACTORY().openSession();
        Transaction tx = session.beginTransaction();
        session.save(mgg);
        tx.commit();
        session.close();
    }

    // Sua ma giam gia
    public void updateMaGiamGia(MaGiamGia mgg) {
        Session session = HibernateConfig.getFACTORY().openSession();
        Transaction tx = session.beginTransaction();
        MaGiamGia cu = session.get(MaGiamGia.class, mgg.getMaMGG());
        if (cu != null) {
            cu.setMaCode(mgg.getMaCode());
            cu.setTenMGG(mgg.getTenMGG());
            cu.setPhanTramGiam(mgg.getPhanTramGiam());
            if (mgg.getNgayBatDau() != null) {
                cu.setNgayBatDau(mgg.getNgayBatDau());
            }
            if (mgg.getNgayKetThuc() != null) {
                cu.setNgayKetThuc(mgg.getNgayKetThuc());
            }
            cu.setSoLuongTon(mgg.getSoLuongTon());
            cu.setTrangThai(mgg.getTrangThai());
            cu.setDieuKien(mgg.getDieuKien());
            session.update(cu);
        }
        tx.commit();
        session.close();
    }
}

// Hung