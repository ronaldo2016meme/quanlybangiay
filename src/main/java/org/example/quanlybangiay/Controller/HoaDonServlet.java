package org.example.quanlybangiay.Controller;

import jakarta.persistence.criteria.CriteriaBuilder;
import jakarta.persistence.criteria.CriteriaQuery;
import jakarta.persistence.criteria.Root;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import org.example.quanlybangiay.Model.ChiTietHoaDon;
import org.example.quanlybangiay.Model.HoaDon;
import org.example.quanlybangiay.Model.SanPhamChiTiet;
import org.example.quanlybangiay.Util.HibernateConfig;
import org.hibernate.Session;
import org.hibernate.Transaction;

import java.io.IOException;
import java.util.ArrayList;
import java.util.List;
import java.util.Objects;

@WebServlet(name = "HoaDonServlet", value = "/HoaDon")
public class HoaDonServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        req.setCharacterEncoding("UTF-8");
        resp.setCharacterEncoding("UTF-8");
        resp.setContentType("text/html;charset=UTF-8");

        String keyword = req.getParameter("keyword");
        String trangThai = req.getParameter("trangThai");
        int detailId = parseIntSafe(req.getParameter("detailId"));

        Session session = HibernateConfig.getFACTORY().openSession();
        try {
            CriteriaBuilder cb = session.getCriteriaBuilder();
            CriteriaQuery<HoaDon> cq = cb.createQuery(HoaDon.class);
            Root<HoaDon> root = cq.from(HoaDon.class);
            cq.select(root);

            List<HoaDon> allHoaDon = session.createQuery(cq).getResultList();
            List<HoaDon> listHoaDon = new ArrayList<>();

            String kwLower = (keyword != null && !keyword.isBlank()) ? keyword.trim().toLowerCase() : null;
            String ttTrim = (trangThai != null && !trangThai.isBlank()) ? trangThai.trim() : null;

            for (HoaDon hd : allHoaDon) {
                if (hd == null) continue;

                boolean matchKw = true;
                if (kwLower != null) {
                    String maStr = hd.getMaHD() != null ? String.valueOf(hd.getMaHD()).toLowerCase() : "";
                    String tenKhHd = (hd.getHoTen() != null) ? hd.getHoTen().toLowerCase() : "";
                    String tenKhEntity = (hd.getKhachHang() != null && hd.getKhachHang().getHoTen() != null)
                            ? hd.getKhachHang().getHoTen().toLowerCase() : "";
                    String tenNv = (hd.getNhanVien() != null && hd.getNhanVien().getHoTen() != null)
                            ? hd.getNhanVien().getHoTen().toLowerCase() : "";
                    String sdtStr = (hd.getSdt() != null) ? hd.getSdt().toLowerCase() : "";
                    matchKw = maStr.contains(kwLower)
                            || tenKhHd.contains(kwLower)
                            || tenKhEntity.contains(kwLower)
                            || tenNv.contains(kwLower)
                            || sdtStr.contains(kwLower);
                }

                boolean matchTt = true;
                if (ttTrim != null) {
                    matchTt = ttTrim.equals(hd.getTrangThaiHoaDon());
                }

                if (matchKw && matchTt) {
                    listHoaDon.add(hd);
                }
            }

            listHoaDon.sort((a, b) -> {
                int maA = (a != null && a.getMaHD() != null) ? a.getMaHD() : 0;
                int maB = (b != null && b.getMaHD() != null) ? b.getMaHD() : 0;
                return Integer.compare(maB, maA);
            });
            req.setAttribute("listHoaDon", listHoaDon);

            if (detailId > 0) {
                HoaDon hdDetail = session.get(HoaDon.class, detailId);
                if (hdDetail != null) {
                    CriteriaQuery<ChiTietHoaDon> ctCq = cb.createQuery(ChiTietHoaDon.class);
                    Root<ChiTietHoaDon> ctRoot = ctCq.from(ChiTietHoaDon.class);
                    ctCq.select(ctRoot);

                    List<ChiTietHoaDon> allChiTiet = session.createQuery(ctCq).getResultList();
                    List<ChiTietHoaDon> listChiTietHD = new ArrayList<>();
                    for (ChiTietHoaDon ct : allChiTiet) {
                        if (ct != null && ct.getHoaDon() != null
                                && Objects.equals(ct.getHoaDon().getMaHD(), detailId)) {
                            listChiTietHD.add(ct);
                        }
                    }

                    CriteriaQuery<SanPhamChiTiet> spctCq = cb.createQuery(SanPhamChiTiet.class);
                    Root<SanPhamChiTiet> spctRoot = spctCq.from(SanPhamChiTiet.class);
                    spctCq.select(spctRoot);
                    List<SanPhamChiTiet> listSPCT = session.createQuery(spctCq).getResultList();

                    req.setAttribute("hdDetail", hdDetail);
                    req.setAttribute("listChiTietHD", listChiTietHD);
                    req.setAttribute("listSPCT", listSPCT);
                }
            }
        } finally {
            session.close();
        }

        req.getRequestDispatcher("/HoaDon.jsp").forward(req, resp);
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        req.setCharacterEncoding("UTF-8");
        resp.setCharacterEncoding("UTF-8");

        String action = req.getParameter("action");
        int maHD = parseIntSafe(req.getParameter("maHD"));

        if ("addChiTiet".equals(action)) {
            int maSPCT = parseIntSafe(req.getParameter("maSPCT"));
            int soLuong = Math.max(1, parseIntSafe(req.getParameter("soLuong")));
            double donGiaInput = parseDoubleSafe(req.getParameter("donGia"));

            Session session = HibernateConfig.getFACTORY().openSession();
            Transaction tx = session.beginTransaction();
            try {
                HoaDon hd = session.get(HoaDon.class, maHD);
                SanPhamChiTiet spct = session.get(SanPhamChiTiet.class, maSPCT);
                if (hd != null && spct != null) {
                    double donGia = (donGiaInput > 0)
                            ? donGiaInput
                            : (spct.getGiaBan() != null ? spct.getGiaBan() : 0.0);

                    ChiTietHoaDon ctMoi = new ChiTietHoaDon();
                    ctMoi.setHoaDon(hd);
                    ctMoi.setSanPhamChiTiet(spct);
                    ctMoi.setSoLuong(soLuong);
                    ctMoi.setDonGia(donGia);
                    session.persist(ctMoi);
                    session.flush();

                    recalculateHoaDonTongTien(session, hd);
                }
                tx.commit();
            } catch (Exception e) {
                rollbackQuietly(tx);
                throw new ServletException("Lỗi thêm chi tiết hóa đơn", e);
            } finally {
                session.close();
            }

            resp.sendRedirect(req.getContextPath() + "/HoaDon?detailId=" + maHD);
            return;
        }

        if ("editChiTiet".equals(action)) {
            int maCTHD = parseIntSafe(req.getParameter("maCTHD"));
            int soLuongMoi = Math.max(0, parseIntSafe(req.getParameter("soLuong")));
            double donGiaMoi = Math.max(0.0, parseDoubleSafe(req.getParameter("donGia")));

            Session session = HibernateConfig.getFACTORY().openSession();
            Transaction tx = session.beginTransaction();
            try {
                ChiTietHoaDon ct = session.get(ChiTietHoaDon.class, maCTHD);
                if (ct != null) {
                    HoaDon hd = (ct.getHoaDon() != null)
                            ? session.get(HoaDon.class, ct.getHoaDon().getMaHD())
                            : session.get(HoaDon.class, maHD);

                    if (soLuongMoi <= 0) {
                        session.remove(ct);
                    } else {
                        ct.setSoLuong(soLuongMoi);
                        ct.setDonGia(donGiaMoi);
                        session.merge(ct);
                    }
                    session.flush();

                    if (hd != null) {
                        recalculateHoaDonTongTien(session, hd);
                    }
                }
                tx.commit();
            } catch (Exception e) {
                rollbackQuietly(tx);
                throw new ServletException("Lỗi sửa chi tiết hóa đơn", e);
            } finally {
                session.close();
            }

            resp.sendRedirect(req.getContextPath() + "/HoaDon?detailId=" + maHD);
            return;
        }

        resp.sendRedirect(req.getContextPath() + "/HoaDon");
    }

    private void recalculateHoaDonTongTien(Session session, HoaDon hd) {
        if (hd == null || hd.getMaHD() == null) return;
        CriteriaBuilder cb = session.getCriteriaBuilder();
        CriteriaQuery<ChiTietHoaDon> cq = cb.createQuery(ChiTietHoaDon.class);
        Root<ChiTietHoaDon> root = cq.from(ChiTietHoaDon.class);
        cq.select(root);

        double tongMoi = 0.0;
        for (ChiTietHoaDon item : session.createQuery(cq).getResultList()) {
            if (item != null && item.getHoaDon() != null
                    && Objects.equals(item.getHoaDon().getMaHD(), hd.getMaHD())) {
                int sl = item.getSoLuong();
                double dg = item.getDonGia();
                tongMoi += sl * dg;
            }
        }
        double tienGiam = (hd.getTienGiam() != null) ? Math.max(0.0, hd.getTienGiam()) : 0.0;
        hd.setTongTien(Math.max(0.0, tongMoi - tienGiam));
        session.merge(hd);
    }

    private void rollbackQuietly(Transaction tx) {
        try {
            if (tx != null && tx.isActive()) {
                tx.rollback();
            }
        } catch (Exception ignored) {
        }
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