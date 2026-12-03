package org.example.quanlybangiay.Controller;

import java.io.IOException;
import java.time.LocalDate;
import java.time.LocalDateTime;
import java.time.LocalTime;
import java.util.List;

import jakarta.servlet.ServletException;
import jakarta.servlet.http.*;
import jakarta.servlet.annotation.*;
import org.example.quanlybangiay.Model.MaGiamGia;
import org.example.quanlybangiay.Repository.MaGiamGiaRepo;

@WebServlet(name = "MaGiamGiaServlet", value = "/MaGiamGia")
public class MaGiamGiaServlet extends HttpServlet {

    MaGiamGiaRepo maGiamGiaRepo = new MaGiamGiaRepo();

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        request.setCharacterEncoding("UTF-8");
        maGiamGiaRepo.capNhatTrangThaiHetHan(); // Kiem tra va chuyen "Het han" truoc khi lay danh sach

        String keyword = request.getParameter("keyword");

        List<MaGiamGia> listMaGiamGia;
        if (keyword != null && !keyword.trim().isEmpty()) {
            listMaGiamGia = maGiamGiaRepo.searchMaGiamGia(keyword.trim());
        } else {
            listMaGiamGia = maGiamGiaRepo.getAllMaGiamGia();
        }

        request.setAttribute("ListMaGiamGia", listMaGiamGia);
        request.getRequestDispatcher("MaGiamGia.jsp").forward(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        request.setCharacterEncoding("UTF-8");

        String action = request.getParameter("action");
        String maCode = request.getParameter("maCode");
        String tenMGG = request.getParameter("tenMGG");
        String phanTramStr = request.getParameter("phanTramGiam");
        String soLuongTonStr = request.getParameter("soLuongTon");
        String trangThai = request.getParameter("trangThai");
        String dieuKien = request.getParameter("dieuKien");
        String ngayBatDauStr = request.getParameter("ngayBatDau");
        String ngayKetThucStr = request.getParameter("ngayKetThuc");

        Double phanTramGiam = 0.0;
        if (phanTramStr != null && !phanTramStr.isEmpty()) {
            phanTramGiam = Double.parseDouble(phanTramStr);
        }

        Integer soLuongTon = 0;
        if (soLuongTonStr != null && !soLuongTonStr.isEmpty()) {
            soLuongTon = Integer.parseInt(soLuongTonStr);
        }

        MaGiamGia mgg = new MaGiamGia();
        mgg.setMaCode(maCode);
        mgg.setTenMGG(tenMGG);
        mgg.setPhanTramGiam(phanTramGiam);
        mgg.setSoLuongTon(soLuongTon);
        mgg.setTrangThai(trangThai);
        mgg.setDieuKien(dieuKien);

        // Chuyen ngay tu input date (yyyy-MM-dd) sang LocalDateTime
        if (ngayBatDauStr != null && !ngayBatDauStr.isEmpty()) {
            String ngayDauCat = ngayBatDauStr.substring(0, 10);
            LocalDate d1 = LocalDate.parse(ngayDauCat);
            mgg.setNgayBatDau(d1.atStartOfDay());
        }

        if (ngayKetThucStr != null && !ngayKetThucStr.isEmpty()) {
            String ngayCuoiCat = ngayKetThucStr.substring(0, 10);
            LocalDate d2 = LocalDate.parse(ngayCuoiCat);
            mgg.setNgayKetThuc(d2.atTime(LocalTime.MAX));
        }

        if ("update".equals(action)) {
            String maMGGStr = request.getParameter("maMGG");
            if (maMGGStr != null && !maMGGStr.isEmpty()) {
                mgg.setMaMGG(Integer.parseInt(maMGGStr));
            }
            maGiamGiaRepo.updateMaGiamGia(mgg);
        } else {
            // Them moi thi gan ngay mac dinh neu form khong co ngay
            if (mgg.getNgayBatDau() == null) {
                mgg.setNgayBatDau(LocalDate.now().atStartOfDay());
            }
            if (mgg.getNgayKetThuc() == null) {
                mgg.setNgayKetThuc(LocalDate.now().plusDays(30).atTime(LocalTime.MAX));
            }
            if (mgg.getSoLuong() == null) {
                mgg.setSoLuong(soLuongTon);
            }
            maGiamGiaRepo.addMaGiamGia(mgg);
        }

        maGiamGiaRepo.capNhatTrangThaiHetHan(); // Neu sua ngay ket thuc ve qua khu thi tu dong chuyen "Het han"
        response.sendRedirect(request.getContextPath() + "/MaGiamGia");
    }
}

// Hung