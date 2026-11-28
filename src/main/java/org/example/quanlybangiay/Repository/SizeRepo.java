package org.example.quanlybangiay.Repository;

import jakarta.persistence.Query;
import org.example.quanlybangiay.Model.Size;
import org.example.quanlybangiay.Util.HibernateConfig;
import org.hibernate.Session;
import org.hibernate.Transaction;

import java.util.Collections;
import java.util.List;

public class SizeRepo {
    public List<Size> getAllSize(){
        Session session = HibernateConfig.getFACTORY().openSession();
        Query query = session.createQuery("FROM Size");
        List<Size> ListSize = query.getResultList();
        return ListSize;
    }
    // Tìm kiếm Size theo tên hoặc mô tả/trạng thái
    public List<Size> search(String keyword) {
        try (Session session = HibernateConfig.getFACTORY().openSession()) {
            String hql = "FROM Size s WHERE LOWER(s.tenSize) LIKE :kw";
            Query query = session.createQuery(hql);
            query.setParameter("kw", "%" + keyword.trim().toLowerCase() + "%");
            return query.getResultList();
        } catch (Exception e) {
            e.printStackTrace();
            return Collections.emptyList();
        }
    }

    // Kiểm tra tên Size đã tồn tại chưa (không phân biệt hoa/thường, khoảng trắng)
    public boolean isTrungTenSize(String tenSize) {
        if (tenSize == null || tenSize.isBlank()) {
            return false;
        }
        try (Session session = HibernateConfig.getFACTORY().openSession()) {
            Query query = session.createQuery("SELECT COUNT(s.maSize) FROM Size s WHERE LOWER(TRIM(s.tenSize)) = :ten");
            query.setParameter("ten", tenSize.trim().toLowerCase());
            Long count = (Long) query.getSingleResult();
            return count != null && count > 0;
        } catch (Exception e) {
            e.printStackTrace();
            return false;
        }
    }

    // Thêm mới một Size vào database bằng Transaction
    public boolean add(Size size) {
        if (size == null || size.getTenSize() == null || size.getTenSize().isBlank()) {
            return false;
        }
        Transaction transaction = null;
        try (Session session = HibernateConfig.getFACTORY().openSession()) {
            transaction = session.beginTransaction();
            session.persist(size);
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
//    an
