package org.example.quanlybangiay.Controller;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import org.example.quanlybangiay.Model.HoaDon;
import org.example.quanlybangiay.Repository.DoanhThuRepo;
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

        List<HoaDon> listHoaDon = repo.getHoaDonThongKe(tuNgay, denNgay, phuongThuc);
        if (listHoaDon == null) {
            listHoaDon = Collections.emptyList();
        }

        List<HoaDon> listHomNay = repo.getHoaDonThongKe(today, today, phuongThuc);
        if (listHomNay == null) {
            listHomNay = Collections.emptyList();
        }

        Map<LocalDate, Double> doanhThuTheoNgay = repo.tinhDoanhThuTheoNgay(listHoaDon);
        if (doanhThuTheoNgay == null) {
            doanhThuTheoNgay = new LinkedHashMap<>();
        }

        Map<String, Double> doanhThuTheoPhuongThuc = repo.tinhDoanhThuTheoPhuongThuc(listHoaDon);
        if (doanhThuTheoPhuongThuc == null) {
            doanhThuTheoPhuongThuc = new LinkedHashMap<>();
        }

        List<NhanVienDoanhThu> listNhanVienDoanhThu = repo.tinhDoanhThuTheoNhanVien(listHoaDon);
        if (listNhanVienDoanhThu == null) {
            listNhanVienDoanhThu = Collections.emptyList();
        }

        List<SanPhamBanChay> listSanPhamBanChay = repo.getSanPhamBanChay(listHoaDon);
        if (listSanPhamBanChay == null) {
            listSanPhamBanChay = Collections.emptyList();
        }

        double tongDoanhThu = repo.tinhTongDoanhThu(listHoaDon);
        double tongTienGiam = repo.tinhTongTienGiam(listHoaDon);
        double doanhThuHomNay = repo.tinhTongDoanhThu(listHomNay);
        int soHoaDon = listHoaDon.size();
        int soHoaDonHomNay = listHomNay.size();
        double giaTriTrungBinh = soHoaDon > 0 ? (tongDoanhThu / soHoaDon) : 0.0;

        if ("json".equalsIgnoreCase(req.getParameter("format"))) {
            resp.setContentType("application/json;charset=UTF-8");
            String json = String.format(
                    Locale.US,
                    "{\"doanhThuHomNay\":%.2f,\"soHoaDonHomNay\":%d,\"tongDoanhThu\":%.2f,\"soHoaDon\":%d,\"tongTienGiam\":%.2f,\"giaTriTrungBinh\":%.2f}",
                    doanhThuHomNay, soHoaDonHomNay, tongDoanhThu, soHoaDon, tongTienGiam, giaTriTrungBinh
            );
            resp.getWriter().write(json);
            return;
        }

        if ("csv".equalsIgnoreCase(req.getParameter("export"))) {
            exportCsv(resp, listHoaDon, repo, tuNgay, denNgay);
            return;
        }

        resp.setContentType("text/html;charset=UTF-8");
        req.setAttribute("tuNgay", tuNgay.toString());
        req.setAttribute("denNgay", denNgay.toString());
        req.setAttribute("phuongThuc", phuongThuc != null ? phuongThuc : "");
        req.setAttribute("listHoaDon", listHoaDon);
        req.setAttribute("doanhThuTheoNgay", doanhThuTheoNgay);
        req.setAttribute("doanhThuTheoPhuongThuc", doanhThuTheoPhuongThuc);
        req.setAttribute("listNhanVienDoanhThu", listNhanVienDoanhThu);
        req.setAttribute("listSanPhamBanChay", listSanPhamBanChay);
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
}