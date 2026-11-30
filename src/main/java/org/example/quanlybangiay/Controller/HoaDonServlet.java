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
                    String tenStr = (hd.getHoTen() != null) ? hd.getHoTen().toLowerCase() : "";
                    String sdtStr = (hd.getSdt() != null) ? hd.getSdt().toLowerCase() : "";
                    matchKw = maStr.contains(kwLower) || tenStr.contains(kwLower) || sdtStr.contains(kwLower);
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

                    req.setAttribute("hdDetail", hdDetail);
                    req.setAttribute("listChiTietHD", listChiTietHD);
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
        if ("updateChiTiet".equals(action)) {
            int maHD = parseIntSafe(req.getParameter("maHD"));
            String[] maCTHDList = req.getParameterValues("maCTHD");

            Session session = HibernateConfig.getFACTORY().openSession();
            Transaction tx = session.beginTransaction();
            try {
                HoaDon hd = session.get(HoaDon.class, maHD);
                if (hd != null && maCTHDList != null) {
                    double tongMoi = 0.0;
                    List<ChiTietHoaDon> toDelete = new ArrayList<>();

                    for (String rawId : maCTHDList) {
                        int maCTHD = parseIntSafe(rawId);
                        ChiTietHoaDon ct = session.get(ChiTietHoaDon.class, maCTHD);
                        if (ct == null) continue;

                        int soLuongMoi = Math.max(0, parseIntSafe(req.getParameter("soLuong_" + maCTHD)));
                        double donGiaMoi = Math.max(0.0, parseDoubleSafe(req.getParameter("donGia_" + maCTHD)));

                        if (soLuongMoi <= 0) {
                            toDelete.add(ct);
                        } else {
                            ct.setSoLuong(soLuongMoi);
                            ct.setDonGia(donGiaMoi);
                            session.merge(ct);
                            tongMoi += soLuongMoi * donGiaMoi;
                        }
                    }

                    for (ChiTietHoaDon ctDel : toDelete) {
                        session.remove(ctDel);
                    }

                    double tienGiam = (hd.getTienGiam() != null) ? Math.max(0.0, hd.getTienGiam()) : 0.0;
                    hd.setTongTien(Math.max(0.0, tongMoi - tienGiam));
                    session.merge(hd);
                }
                tx.commit();
            } catch (Exception e) {
                try {
                    if (tx != null && tx.isActive()) {
                        tx.rollback();
                    }
                } catch (Exception ignored) {
                }
                throw new ServletException("Lỗi cập nhật chi tiết hóa đơn", e);
            } finally {
                session.close();
            }

            resp.sendRedirect(req.getContextPath() + "/HoaDon?detailId=" + maHD);
            return;
        }

        resp.sendRedirect(req.getContextPath() + "/HoaDon");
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