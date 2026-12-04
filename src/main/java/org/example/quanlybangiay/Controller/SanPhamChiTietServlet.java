package org.example.quanlybangiay.Controller;

import java.io.IOException;
import java.nio.file.Files;
import java.nio.file.Path;
import java.util.List;
import java.util.stream.Stream;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.MultipartConfig;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.Part;
import org.example.quanlybangiay.Model.MauSac;
import org.example.quanlybangiay.Model.SanPham;
import org.example.quanlybangiay.Model.SanPhamChiTiet;
import org.example.quanlybangiay.Model.Size;
import org.example.quanlybangiay.Repository.MauSacRepo;
import org.example.quanlybangiay.Repository.SanPhamChiTietRepo;
import org.example.quanlybangiay.Repository.SizeRepo;

@WebServlet(name = "SanPhamChiTietServlet", value = "/SanPhamChiTiet")
@MultipartConfig(
        fileSizeThreshold = 1024 * 1024,
        maxFileSize = 1024 * 1024 * 5,
        maxRequestSize = 1024 * 1024 * 10
)
public class SanPhamChiTietServlet extends HttpServlet {
    private final SanPhamChiTietRepo sanPhamChiTietRepo = new SanPhamChiTietRepo();
    private final MauSacRepo mauSacRepo = new MauSacRepo();
    private final SizeRepo sizeRepo = new SizeRepo();

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        request.setCharacterEncoding("UTF-8");
        response.setCharacterEncoding("UTF-8");
        response.setContentType("text/html;charset=UTF-8");

        String maSP = request.getParameter("maSP");
        request.setAttribute("maSP", maSP);

        List<SanPhamChiTiet> listSanPhamChiTiet = sanPhamChiTietRepo.getAllSanPhamChiTiet();
        request.setAttribute("listSanPhamChiTiet", listSanPhamChiTiet);
        request.setAttribute("listMauSac", mauSacRepo.getAllMauSac());
        request.setAttribute("listSize", sizeRepo.getAllSize());

        request.getRequestDispatcher("/SanPhamChiTiet.jsp").forward(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        request.setCharacterEncoding("UTF-8");
        String action = request.getParameter("action");
        String maSP = request.getParameter("maSP");

        if ("add".equals(action)) {
            String[] maMauArr = request.getParameterValues("maMau");
            String[] maSizeArr = request.getParameterValues("maSize");
            String giaBanStr = request.getParameter("giaBan");
            String giaNhapStr = request.getParameter("giaNhap");
            String soLuongTonStr = request.getParameter("soLuongTon");
            String trangThai = request.getParameter("trangThai");

            int addedCount = 0;

            if (maSP != null && !maSP.isBlank()
                    && maMauArr != null && maMauArr.length > 0
                    && maSizeArr != null && maSizeArr.length > 0) {

                int maSpInt = Integer.parseInt(maSP.trim());
                double giaBanVal = (giaBanStr != null && !giaBanStr.isBlank()) ? Double.parseDouble(giaBanStr.trim()) : 0.0;
                double giaNhapVal = (giaNhapStr != null && !giaNhapStr.isBlank()) ? Double.parseDouble(giaNhapStr.trim()) : 0.0;
                int soLuongTonVal = (soLuongTonStr != null && !soLuongTonStr.isBlank()) ? Integer.parseInt(soLuongTonStr.trim()) : 0;
                String trangThaiVal = (trangThai != null && !trangThai.isBlank()) ? trangThai.trim() : "Còn hàng";

                SanPham sp = new SanPham();
                sp.setMaSP(maSpInt);

                for (String rawMauId : maMauArr) {
                    if (rawMauId == null || rawMauId.isBlank()) {
                        continue;
                    }
                    int maMauInt = Integer.parseInt(rawMauId.trim());

                    MauSac mauSac = new MauSac();
                    mauSac.setMaMau(maMauInt);

                    // Lưu ảnh theo màu cho từng màu được chọn (nếu có upload file)
                    saveUploadedColorImage(request, maSpInt, maMauInt);

                    for (String rawSizeId : maSizeArr) {
                        if (rawSizeId == null || rawSizeId.isBlank()) {
                            continue;
                        }
                        int maSizeInt = Integer.parseInt(rawSizeId.trim());

                        Size size = new Size();
                        size.setMaSize(maSizeInt);

                        SanPhamChiTiet spct = new SanPhamChiTiet();
                        spct.setSanPham(sp);
                        spct.setMauSac(mauSac);
                        spct.setSize(size);
                        spct.setGiaBan(giaBanVal);
                        spct.setGiaNhap(giaNhapVal);
                        spct.setSoLuongTon(soLuongTonVal);
                        spct.setTrangThai(trangThaiVal);

                        sanPhamChiTietRepo.addSanPhamChiTiet(spct);
                        addedCount++;
                    }
                }
            }

            String redirectUrl = request.getContextPath() + "/SanPhamChiTiet"
                    + ((maSP != null && !maSP.isBlank())
                    ? ("?maSP=" + maSP.trim() + "&added=1&addedCount=" + addedCount)
                    : ("?added=1&addedCount=" + addedCount));
            response.sendRedirect(redirectUrl);
            return;
        }

        if ("update".equals(action)) {
            String maSPCTStr = request.getParameter("maSPCT");
            String maMauStr = request.getParameter("maMau");
            String maSizeStr = request.getParameter("maSize");
            String giaBanStr = request.getParameter("giaBan");
            String giaNhapStr = request.getParameter("giaNhap");
            String soLuongTonStr = request.getParameter("soLuongTon");
            String trangThai = request.getParameter("trangThai");

            SanPhamChiTiet spct = sanPhamChiTietRepo.getSanPhamChiTietById(maSPCTStr);
            if (spct != null) {
                if ((maSP == null || maSP.isBlank()) && spct.getSanPham() != null) {
                    maSP = String.valueOf(spct.getSanPham().getMaSP());
                }

                int maMauInt = (maMauStr != null && !maMauStr.isBlank()) ? Integer.parseInt(maMauStr.trim()) : 0;
                int maSizeInt = (maSizeStr != null && !maSizeStr.isBlank()) ? Integer.parseInt(maSizeStr.trim()) : 0;

                if (maMauInt > 0) {
                    MauSac mauSac = new MauSac();
                    mauSac.setMaMau(maMauInt);
                    spct.setMauSac(mauSac);
                }

                if (maSizeInt > 0) {
                    Size size = new Size();
                    size.setMaSize(maSizeInt);
                    spct.setSize(size);
                }

                if (giaBanStr != null && !giaBanStr.isBlank()) {
                    spct.setGiaBan(Double.parseDouble(giaBanStr.trim()));
                }
                if (giaNhapStr != null && !giaNhapStr.isBlank()) {
                    spct.setGiaNhap(Double.parseDouble(giaNhapStr.trim()));
                }
                if (soLuongTonStr != null && !soLuongTonStr.isBlank()) {
                    spct.setSoLuongTon(Integer.parseInt(soLuongTonStr.trim()));
                }

                spct.setTrangThai((trangThai != null && !trangThai.isBlank()) ? trangThai.trim() : "Còn hàng");

                int maSpInt = (maSP != null && !maSP.isBlank()) ? Integer.parseInt(maSP.trim()) : 0;
                saveUploadedColorImage(request, maSpInt, maMauInt);

                sanPhamChiTietRepo.updateSanPhamChiTiet(spct);
            }

            String redirectUrl = request.getContextPath() + "/SanPhamChiTiet"
                    + ((maSP != null && !maSP.isBlank()) ? ("?maSP=" + maSP.trim() + "&updated=1") : "?updated=1");
            response.sendRedirect(redirectUrl);
            return;
        }

        String redirectUrl = request.getContextPath() + "/SanPhamChiTiet"
                + ((maSP != null && !maSP.isBlank()) ? ("?maSP=" + maSP.trim()) : "");
        response.sendRedirect(redirectUrl);
    }

    private void removeOldColorVariants(Path dir, String prefix) {
        if (dir == null || !Files.isDirectory(dir)) {
            return;
        }
        try (Stream<Path> files = Files.list(dir)) {
            files.filter(Files::isRegularFile)
                    .filter(p -> p.getFileName().toString().startsWith(prefix + "."))
                    .forEach(p -> {
                        try {
                            Files.deleteIfExists(p);
                        } catch (IOException ignored) {
                        }
                    });
        } catch (IOException ignored) {
        }
    }

    private void saveUploadedColorImage(HttpServletRequest request, int maSP, int maMau) {
        if (maSP <= 0 || maMau <= 0) {
            return;
        }
        try {
            Part filePart = request.getPart("anhMauFile");
            if (filePart == null || filePart.getSize() <= 0) {
                return;
            }
            String submitted = filePart.getSubmittedFileName();
            if (submitted == null || submitted.isBlank()) {
                return;
            }
            String cleanName = Path.of(submitted).getFileName().toString();
            String ext = cleanName.contains(".")
                    ? cleanName.substring(cleanName.lastIndexOf(".")).toLowerCase()
                    : ".jpg";
            if (!ext.matches("\\.(jpg|jpeg|png|webp|gif)")) {
                ext = ".jpg";
            }

            String prefix = "sp_" + maSP + "_mau_" + maMau;
            String fileName = prefix + ext;
            byte[] bytes = filePart.getInputStream().readAllBytes();

            String realImgDir = request.getServletContext().getRealPath("/img");
            if (realImgDir != null) {
                Path targetDir = Path.of(realImgDir);
                Files.createDirectories(targetDir);
                removeOldColorVariants(targetDir, prefix);
                Path targetPath = targetDir.resolve(fileName);
                Files.write(targetPath, bytes);
                System.out.println("Đã lưu ảnh màu vào runtime: " + targetPath.toAbsolutePath());
            }

            Path sourceImgDir = Path.of("src", "main", "webapp", "img");
            if (Files.exists(sourceImgDir.getParent())) {
                Files.createDirectories(sourceImgDir);
                removeOldColorVariants(sourceImgDir, prefix);
                Path sourceTarget = sourceImgDir.resolve(fileName);
                Files.write(sourceTarget, bytes);
                System.out.println("Đã lưu ảnh màu vào source: " + sourceTarget.toAbsolutePath());
            }
        } catch (Exception e) {
            System.err.println("Lỗi lưu ảnh theo màu: " + e.getMessage());
            e.printStackTrace();
        }
    }
}