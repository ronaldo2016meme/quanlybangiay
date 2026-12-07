package org.example.quanlybangiay.Controller;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import org.example.quanlybangiay.Model.HoaDon;
import org.example.quanlybangiay.Repository.DoanhThuRepo;
import org.example.quanlybangiay.Repository.DoanhThuRepo.KyDoanhThu;
import org.example.quanlybangiay.Repository.DoanhThuRepo.NhanVienDoanhThu;
import org.example.quanlybangiay.Repository.DoanhThuRepo.SanPhamBanChay;

import java.io.IOException;
import java.io.PrintWriter;
import java.time.LocalDate;
import java.time.format.DateTimeParseException;
import java.util.Collections;
import java.util.LinkedHashMap;
import java.util.List;
import java.util.Locale;
import java.util.Map;

@WebServlet(name = "DoanhThuServlet", value = {"/DoanhThu", "/ThongKe"})
public class DoanhThuServlet extends HttpServlet {
    private final DoanhThuRepo repo = new DoanhThuRepo();

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        req.setCharacterEncoding("UTF-8");
        resp.setCharacterEncoding("UTF-8");

        LocalDate today = LocalDate.now();
        LocalDate defaultFrom = today.minusDays(29);

        String tuNgayParam = req.getParameter("tuNgay");
        String denNgayParam = req.getParameter("denNgay");
        String phuongThuc = req.getParameter("phuongThuc");
        if (phuongThuc != null) {
            phuongThuc = phuongThuc.trim();
        }

        String kyLoai = req.getParameter("kyLoai");
        if (kyLoai == null || kyLoai.isBlank()) {
            kyLoai = "TUAN";
        } else {
            kyLoai = kyLoai.trim().toUpperCase(Locale.ROOT);
        }

        int page = parseIntOrDefault(req.getParameter("page"), 1);
        int pageSize = parseIntOrDefault(req.getParameter("pageSize"), 8);
        if (page < 1) page = 1;
        if (pageSize < 1 || pageSize > 100) pageSize = 8;

        LocalDate tuNgay = (tuNgayParam == null || tuNgayParam.isBlank())
                ? defaultFrom
                : parseDate(tuNgayParam, defaultFrom);
        LocalDate denNgay = (denNgayParam == null || denNgayParam.isBlank())
                ? today
                : parseDate(denNgayParam, today);

        if (tuNgay.isAfter(denNgay)) {
            LocalDate temp = tuNgay;
            tuNgay = denNgay;
            denNgay = temp;
        }

        List<HoaDon> listHoaDonAll = repo.getHoaDonThongKe(tuNgay, denNgay, phuongThuc);
        if (listHoaDonAll == null) {
            listHoaDonAll = Collections.emptyList();
        }

        List<HoaDon> listHomNay = repo.getHoaDonThongKe(today, today, phuongThuc);
        if (listHomNay == null) {
            listHomNay = Collections.emptyList();
        }

        Map<LocalDate, Double> doanhThuTheoNgay = repo.tinhDoanhThuTheoNgay(listHoaDonAll);
        if (doanhThuTheoNgay == null) {
            doanhThuTheoNgay = new LinkedHashMap<>();
        }

        Map<String, Double> doanhThuTheoPhuongThuc = repo.tinhDoanhThuTheoPhuongThuc(listHoaDonAll);
        if (doanhThuTheoPhuongThuc == null) {
            doanhThuTheoPhuongThuc = new LinkedHashMap<>();
        }

        List<NhanVienDoanhThu> listNhanVienDoanhThu = repo.tinhDoanhThuTheoNhanVien(listHoaDonAll);
        if (listNhanVienDoanhThu == null) {
            listNhanVienDoanhThu = Collections.emptyList();
        }

        List<SanPhamBanChay> listSanPhamBanChay = repo.getSanPhamBanChay(listHoaDonAll);
        if (listSanPhamBanChay == null) {
            listSanPhamBanChay = Collections.emptyList();
        }

        List<KyDoanhThu> listTheoTuan = repo.tinhDoanhThuTheoTuan(listHoaDonAll);
        List<KyDoanhThu> listTheoThang = repo.tinhDoanhThuTheoThang(listHoaDonAll);
        List<KyDoanhThu> listTheoQuy = repo.tinhDoanhThuTheoQuy(listHoaDonAll);
        List<KyDoanhThu> listTheoNam = repo.tinhDoanhThuTheoNam(listHoaDonAll);

        double tongDoanhThu = repo.tinhTongDoanhThu(listHoaDonAll);
        double tongTienGiam = repo.tinhTongTienGiam(listHoaDonAll);
        double doanhThuHomNay = repo.tinhTongDoanhThu(listHomNay);
        int soHoaDon = listHoaDonAll.size();
        int soHoaDonHomNay = listHomNay.size();
        double giaTriTrungBinh = soHoaDon > 0 ? (tongDoanhThu / soHoaDon) : 0.0;

        if ("json".equalsIgnoreCase(req.getParameter("format"))) {
            resp.setContentType("application/json;charset=UTF-8");
            double tienMat = doanhThuTheoPhuongThuc.getOrDefault("Tiền mặt", 0.0);
            double tienCK = doanhThuTheoPhuongThuc.getOrDefault("Chuyển khoản", 0.0);
            String json = String.format(
                    Locale.US,
                    "{\"doanhThuHomNay\":%.2f,\"soHoaDonHomNay\":%d,\"tongDoanhThu\":%.2f,\"soHoaDon\":%d,\"tongTienGiam\":%.2f,\"giaTriTrungBinh\":%.2f,\"doanhThuTienMat\":%.2f,\"doanhThuChuyenKhoan\":%.2f}",
                    doanhThuHomNay, soHoaDonHomNay, tongDoanhThu, soHoaDon, tongTienGiam, giaTriTrungBinh, tienMat, tienCK
            );
            resp.getWriter().write(json);
            return;
        }

        if ("csv".equalsIgnoreCase(req.getParameter("export"))) {
            exportCsv(resp, listHoaDonAll, repo, tuNgay, denNgay);
            return;
        }

        int totalPages = Math.max(1, (int) Math.ceil((double) soHoaDon / pageSize));
        if (page > totalPages) {
            page = totalPages;
        }
        int fromIdx = (page - 1) * pageSize;
        int toIdx = Math.min(fromIdx + pageSize, soHoaDon);
        List<HoaDon> listHoaDonPaged = (fromIdx < toIdx)
                ? listHoaDonAll.subList(fromIdx, toIdx)
                : Collections.emptyList();

        resp.setContentType("text/html;charset=UTF-8");
        req.setAttribute("tuNgay", tuNgay.toString());
        req.setAttribute("denNgay", denNgay.toString());
        req.setAttribute("phuongThuc", phuongThuc != null ? phuongThuc : "");
        req.setAttribute("kyLoai", kyLoai);
        req.setAttribute("listHoaDon", listHoaDonPaged);
        req.setAttribute("page", page);
        req.setAttribute("pageSize", pageSize);
        req.setAttribute("totalPages", totalPages);
        req.setAttribute("doanhThuTheoNgay", doanhThuTheoNgay);
        req.setAttribute("doanhThuTheoPhuongThuc", doanhThuTheoPhuongThuc);
        req.setAttribute("listNhanVienDoanhThu", listNhanVienDoanhThu);
        req.setAttribute("listSanPhamBanChay", listSanPhamBanChay);
        req.setAttribute("listTheoTuan", listTheoTuan);
        req.setAttribute("listTheoThang", listTheoThang);
        req.setAttribute("listTheoQuy", listTheoQuy);
        req.setAttribute("listTheoNam", listTheoNam);
        req.setAttribute("doanhThuHomNay", doanhThuHomNay);
        req.setAttribute("soHoaDonHomNay", soHoaDonHomNay);
        req.setAttribute("tongDoanhThu", tongDoanhThu);
        req.setAttribute("tongTienGiam", tongTienGiam);
        req.setAttribute("soHoaDon", soHoaDon);
        req.setAttribute("giaTriTrungBinh", giaTriTrungBinh);

        req.getRequestDispatcher("/DoanhThu.jsp").forward(req, resp);
    }

    private void exportCsv(HttpServletResponse resp, List<HoaDon> listHoaDon, DoanhThuRepo repo,
                           LocalDate tuNgay, LocalDate denNgay) throws IOException {
        resp.setContentType("text/csv;charset=UTF-8");
        String filename = "DoanhThu_" + tuNgay + "_" + denNgay + ".csv";
        resp.setHeader("Content-Disposition", "attachment; filename=\"" + filename + "\"");

        PrintWriter out = resp.getWriter();
        out.write('\uFEFF');
        out.println("MaHoaDon,NgayLap,HoTen,SDT,TongTien,TienGiam,ThucThu,PhuongThucThanhToan,NhanVien");

        for (HoaDon hd : listHoaDon) {
            if (hd == null) continue;
            double tong = DoanhThuRepo.toDouble(hd.getTongTien());
            double giam = DoanhThuRepo.toDouble(hd.getTienGiam());
            double thucThu = repo.tinhThucThuHoaDon(hd);
            String tenNV = (hd.getNhanVien() != null && hd.getNhanVien().getHoTen() != null)
                    ? hd.getNhanVien().getHoTen() : "";

            out.println(
                    escapeCsv(String.valueOf(hd.getMaHD())) + "," +
                            escapeCsv(hd.getNgayLap() != null ? hd.getNgayLap().toString() : "") + "," +
                            escapeCsv(hd.getHoTen()) + "," +
                            escapeCsv(hd.getSdt()) + "," +
                            String.format(Locale.US, "%.0f", tong) + "," +
                            String.format(Locale.US, "%.0f", giam) + "," +
                            String.format(Locale.US, "%.0f", thucThu) + "," +
                            escapeCsv(hd.getPhuongThucThanhToan()) + "," +
                            escapeCsv(tenNV)
            );
        }
        out.flush();
    }

    private String escapeCsv(String val) {
        if (val == null) return "\"\"";
        String escaped = val.replace("\"", "\"\"");
        return "\"" + escaped + "\"";
    }

    private LocalDate parseDate(String raw, LocalDate fallback) {
        try {
            return LocalDate.parse(raw.trim());
        } catch (DateTimeParseException e) {
            return fallback;
        }
    }

    private int parseIntOrDefault(String raw, int fallback) {
        if (raw == null || raw.isBlank()) return fallback;
        try {
            return Integer.parseInt(raw.trim());
        } catch (NumberFormatException e) {
            return fallback;
        }
    }
}