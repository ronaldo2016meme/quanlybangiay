package org.example.quanlybangiay.Repository;

import jakarta.persistence.Query;
import org.example.quanlybangiay.Model.MauSac;
import org.example.quanlybangiay.Model.SanPham;
import org.example.quanlybangiay.Model.SanPhamChiTiet;
import org.example.quanlybangiay.Model.Size;
import org.example.quanlybangiay.Util.HibernateConfig;
import org.hibernate.Session;
import org.hibernate.Transaction;
import org.hibernate.resource.transaction.spi.TransactionStatus;

import java.util.Collections;
import java.util.List;

public class SanPhamChiTietRepo {

    public List<SanPhamChiTiet> getAllSanPhamChiTiet() {
        try (Session session = HibernateConfig.getFACTORY().openSession()) {
            Query query = session.createQuery("FROM SanPhamChiTiet ORDER BY maSPCT DESC", SanPhamChiTiet.class);
            return query.getResultList();
        } catch (Exception e) {
            e.printStackTrace();
            return Collections.emptyList();
        }
    }

    public SanPham getSanPhamById(Object id) {
        if (id == null) {
            return null;
        }
        String rawId = id.toString().trim();
        if (rawId.isEmpty()) {
            return null;
        }
        try (Session session = HibernateConfig.getFACTORY().openSession()) {
            try {
                Integer intId = Integer.parseInt(rawId);
                return session.get(SanPham.class, intId);
            } catch (NumberFormatException e) {
                return session.get(SanPham.class, rawId);
            }
        } catch (Exception e) {
            e.printStackTrace();
            return null;
        }
    }

    public SanPhamChiTiet getSanPhamChiTietById(Object id) {
        if (id == null) {
            return null;
        }
        String rawId = id.toString().trim();
        if (rawId.isEmpty()) {
            return null;
        }
        try (Session session = HibernateConfig.getFACTORY().openSession()) {
            try {
                Integer intId = Integer.parseInt(rawId);
                return session.get(SanPhamChiTiet.class, intId);
            } catch (NumberFormatException e) {
                return session.get(SanPhamChiTiet.class, rawId);
            }
        } catch (Exception e) {
            e.printStackTrace();
            return null;
        }
    }

    public boolean addSanPhamChiTiet(SanPhamChiTiet spct) {
        if (spct == null) {
            return false;
        }
        Transaction transaction = null;
        try (Session session = HibernateConfig.getFACTORY().openSession()) {
            transaction = session.beginTransaction();

            if (spct.getSanPham() != null) {
                SanPham managedSp = session.get(SanPham.class, spct.getSanPham().getMaSP());
                if (managedSp == null) {
                    throw new IllegalArgumentException("Không tìm thấy SanPham với maSP = " + spct.getSanPham().getMaSP());
                }
                spct.setSanPham(managedSp);
            }
            if (spct.getMauSac() != null) {
                MauSac managedMau = session.get(MauSac.class, spct.getMauSac().getMaMau());
                if (managedMau == null) {
                    throw new IllegalArgumentException("Không tìm thấy MauSac với maMau = " + spct.getMauSac().getMaMau());
                }
                spct.setMauSac(managedMau);
            }
            if (spct.getSize() != null) {
                Size managedSize = session.get(Size.class, spct.getSize().getMaSize());
                if (managedSize == null) {
                    throw new IllegalArgumentException("Không tìm thấy Size với maSize = " + spct.getSize().getMaSize());
                }
                spct.setSize(managedSize);
            }

            session.persist(spct);
            transaction.commit();
            return true;
        } catch (Exception e) {
            e.printStackTrace();
            try {
                if (transaction != null && transaction.isActive()
                        && transaction.getStatus() != TransactionStatus.MARKED_ROLLBACK) {
                    transaction.rollback();
                }
            } catch (Exception ignored) {
            }
            return false;
        }
    }

    public boolean updateSanPhamChiTiet(SanPhamChiTiet spct) {
        if (spct == null) {
            return false;
        }
        Transaction transaction = null;
        try (Session session = HibernateConfig.getFACTORY().openSession()) {
            transaction = session.beginTransaction();

            if (spct.getSanPham() != null) {
                SanPham managedSp = session.get(SanPham.class, spct.getSanPham().getMaSP());
                if (managedSp != null) {
                    spct.setSanPham(managedSp);
                }
            }
            if (spct.getMauSac() != null) {
                MauSac managedMau = session.get(MauSac.class, spct.getMauSac().getMaMau());
                if (managedMau != null) {
                    spct.setMauSac(managedMau);
                }
            }
            if (spct.getSize() != null) {
                Size managedSize = session.get(Size.class, spct.getSize().getMaSize());
                if (managedSize != null) {
                    spct.setSize(managedSize);
                }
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
            } catch (Exception ignored) {
            }
            return false;
        }
    }
}
