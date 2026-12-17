package org.example.quanlybangiay.Controller;

import java.io.IOException;
import java.nio.file.Files;
import java.nio.file.Path;
import java.util.HashMap;
import java.util.List;
import java.util.Map;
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
        maxRequestSize = 1024 * 1024 * 15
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
        request.setAttribute("sanPham", sanPhamChiTietRepo.getSanPhamById(maSP));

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
            String[] comboKeys = request.getParameterValues("variantComboKey");
            String[] rowMauArr = request.getParameterValues("variantMaMau");
            String[] rowSizeArr = request.getParameterValues("variantMaSize");
            String[] rowGiaBanArr = request.getParameterValues("variantGiaBan");
            String[] rowGiaNhapArr = request.getParameterValues("variantGiaNhap");
            String[] rowTonKhoArr = request.getParameterValues("variantSoLuongTon");
            String[] rowTrangThaiArr = request.getParameterValues("variantTrangThai");
            String[] maMauArr = request.getParameterValues("maMau");
            String[] maSizeArr = request.getParameterValues("maSize");

            double defaultGiaBan = parseDoubleOrDefault(request.getParameter("giaBan"), 0.0);
            double defaultGiaNhap = parseDoubleOrDefault(request.getParameter("giaNhap"), 0.0);
            int defaultTonKho = parseIntOrDefault(request.getParameter("soLuongTon"), 0);
            String defaultTrangThai = normalizeTrangThai(request.getParameter("trangThai"));

            int addedCount = 0;
            if (maSP != null && !maSP.isBlank()) {
                int maSpInt = Integer.parseInt(maSP.trim());
                SanPham sp = new SanPham();
                sp.setMaSP(maSpInt);
                Map<String, SanPhamChiTiet> existingMap = buildExistingVariantMap(maSpInt);
                Part sharedColorPart = getPartSafe(request, "anhMauFile");

                if (comboKeys != null && comboKeys.length > 0) {
                    Map<Integer, Part> colorFallbackSaved = new HashMap<>();
                    for (int i = 0; i < comboKeys.length; i++) {
                        String key = comboKeys[i];
                        String rawMauId = (rowMauArr != null && i < rowMauArr.length) ? rowMauArr[i] : null;
                        String rawSizeId = (rowSizeArr != null && i < rowSizeArr.length) ? rowSizeArr[i] : null;
                        if ((rawMauId == null || rawMauId.isBlank() || rawSizeId == null || rawSizeId.isBlank())
                                && key != null && key.contains("_")) {
                            String[] parts = key.split("_", 2);
                            rawMauId = parts[0];
                            rawSizeId = parts[1];
                        }
                        if (rawMauId == null || rawMauId.isBlank() || rawSizeId == null || rawSizeId.isBlank()) {
                            continue;
                        }
                        int maMauInt = Integer.parseInt(rawMauId.trim());
                        int maSizeInt = Integer.parseInt(rawSizeId.trim());
                        double giaBanVal = (rowGiaBanArr != null && i < rowGiaBanArr.length)
                                ? parseDoubleOrDefault(rowGiaBanArr[i], defaultGiaBan)
                                : defaultGiaBan;
                        double giaNhapVal = (rowGiaNhapArr != null && i < rowGiaNhapArr.length)
                                ? parseDoubleOrDefault(rowGiaNhapArr[i], defaultGiaNhap)
                                : defaultGiaNhap;
                        int tonKhoVal = (rowTonKhoArr != null && i < rowTonKhoArr.length)
                                ? parseIntOrDefault(rowTonKhoArr[i], defaultTonKho)
                                : defaultTonKho;
                        String rawRowStatus = (rowTrangThaiArr != null && i < rowTrangThaiArr.length)
                                ? rowTrangThaiArr[i]
                                : null;
                        String trangThaiVal = normalizeTrangThai(rawRowStatus != null ? rawRowStatus : defaultTrangThai);

                        String rowPartName = "variantAnhFile_" + maMauInt + "_" + maSizeInt;
                        Part rowFilePart = getPartSafe(request, rowPartName);
                        if (hasUploadedFile(rowFilePart)) {
                            saveImagePartForColor(request, rowFilePart, maSpInt, maMauInt);
                        } else if (hasUploadedFile(sharedColorPart) && !colorFallbackSaved.containsKey(maMauInt)) {
                            saveImagePartForColor(request, sharedColorPart, maSpInt, maMauInt);
                            colorFallbackSaved.put(maMauInt, sharedColorPart);
                        }

                        boolean saved = upsertVariant(
                                existingMap,
                                sp,
                                maMauInt,
                                maSizeInt,
                                giaBanVal,
                                giaNhapVal,
                                tonKhoVal,
                                trangThaiVal,
                                rawRowStatus != null && !rawRowStatus.isBlank()
                        );
                        if (saved) {
                            addedCount++;
                        }
                    }
                } else if (maMauArr != null && maMauArr.length > 0
                        && maSizeArr != null && maSizeArr.length > 0) {
                    for (String rawMauId : maMauArr) {
                        if (rawMauId == null || rawMauId.isBlank()) {
                            continue;
                        }
                        int maMauInt = Integer.parseInt(rawMauId.trim());
                        if (hasUploadedFile(sharedColorPart)) {
                            saveImagePartForColor(request, sharedColorPart, maSpInt, maMauInt);
                        }
                        for (String rawSizeId : maSizeArr) {
                            if (rawSizeId == null || rawSizeId.isBlank()) {
                                continue;
                            }
                            int maSizeInt = Integer.parseInt(rawSizeId.trim());
                            boolean saved = upsertVariant(
                                    existingMap,
                                    sp,
                                    maMauInt,
                                    maSizeInt,
                                    defaultGiaBan,
                                    defaultGiaNhap,
                                    defaultTonKho,
                                    defaultTrangThai,
                                    false
                            );
                            if (saved) {
                                addedCount++;
                            }
                        }
                    }
                }
            }

            String statusQuery = addedCount > 0
                    ? ("added=1&addedCount=" + addedCount)
                    : "error=1";
            String redirectUrl = request.getContextPath() + "/SanPhamChiTiet"
                    + ((maSP != null && !maSP.isBlank())
                    ? ("?maSP=" + maSP.trim() + "&" + statusQuery)
                    : ("?" + statusQuery));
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
                spct.setTrangThai(normalizeTrangThai(trangThai));

                int maSpInt = (maSP != null && !maSP.isBlank()) ? Integer.parseInt(maSP.trim()) : 0;
                Part editPart = getPartSafe(request, "anhMauFile");
                if (hasUploadedFile(editPart)) {
                    saveImagePartForColor(request, editPart, maSpInt, maMauInt);
                }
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

    private Map<String, SanPhamChiTiet> buildExistingVariantMap(int maSpInt) {
        Map<String, SanPhamChiTiet> map = new HashMap<>();
        List<SanPhamChiTiet> all = sanPhamChiTietRepo.getAllSanPhamChiTiet();
        if (all == null) {
            return map;
        }
        for (SanPhamChiTiet item : all) {
            if (item == null || item.getSanPham() == null || item.getMauSac() == null || item.getSize() == null) {
                continue;
            }
            if (item.getSanPham().getMaSP() == maSpInt) {
                String k = item.getMauSac().getMaMau() + "_" + item.getSize().getMaSize();
                map.putIfAbsent(k, item);
            }
        }
        return map;
    }

    private boolean upsertVariant(
            Map<String, SanPhamChiTiet> existingMap,
            SanPham sp,
            int maMauInt,
            int maSizeInt,
            double giaBanVal,
            double giaNhapVal,
            int tonKhoVal,
            String trangThaiVal,
            boolean explicitStatus
    ) {
        String key = maMauInt + "_" + maSizeInt;
        SanPhamChiTiet existing = existingMap.get(key);
        if (existing != null) {
            int newStock = Math.max(0, existing.getSoLuongTon() + Math.max(0, tonKhoVal));
            existing.setSoLuongTon(newStock);
            if (giaBanVal > 0) {
                existing.setGiaBan(giaBanVal);
            }
            if (giaNhapVal > 0) {
                existing.setGiaNhap(giaNhapVal);
            }
            if (explicitStatus) {
                existing.setTrangThai(trangThaiVal);
            } else if (newStock > 0 && existing.getTrangThai() != null
                    && existing.getTrangThai().toLowerCase().contains("hết hàng")) {
                existing.setTrangThai("Còn hàng");
            }
            return sanPhamChiTietRepo.updateSanPhamChiTiet(existing);
        }

        MauSac mauSac = new MauSac();
        mauSac.setMaMau(maMauInt);
        Size size = new Size();
        size.setMaSize(maSizeInt);

        SanPhamChiTiet spct = new SanPhamChiTiet();
        spct.setSanPham(sp);
        spct.setMauSac(mauSac);
        spct.setSize(size);
        spct.setGiaBan(giaBanVal);
        spct.setGiaNhap(giaNhapVal);
        spct.setSoLuongTon(Math.max(0, tonKhoVal));
        spct.setTrangThai(trangThaiVal);

        boolean ok = sanPhamChiTietRepo.addSanPhamChiTiet(spct);
        if (ok) {
            existingMap.put(key, spct);
        }
        return ok;
    }

    private double parseDoubleOrDefault(String raw, double fallback) {
        if (raw == null || raw.isBlank()) {
            return fallback;
        }
        try {
            return Double.parseDouble(raw.trim());
        } catch (NumberFormatException e) {
            return fallback;
        }
    }

    private int parseIntOrDefault(String raw, int fallback) {
        if (raw == null || raw.isBlank()) {
            return fallback;
        }
        try {
            return Integer.parseInt(raw.trim());
        } catch (NumberFormatException e) {
            return fallback;
        }
    }

    private String normalizeTrangThai(String raw) {
        return (raw != null && !raw.isBlank()) ? raw.trim() : "Còn hàng";
    }

    private Part getPartSafe(HttpServletRequest request, String name) {
        try {
            return request.getPart(name);
        } catch (Exception ignored) {
            return null;
        }
    }

    private boolean hasUploadedFile(Part part) {
        if (part == null || part.getSize() <= 0) {
            return false;
        }
        String submitted = part.getSubmittedFileName();
        return submitted != null && !submitted.isBlank();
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

    private void saveImagePartForColor(HttpServletRequest request, Part filePart, int maSP, int maMau) {
        if (maSP <= 0 || maMau <= 0 || !hasUploadedFile(filePart)) {
            return;
        }
        try {
            String submitted = filePart.getSubmittedFileName();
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
            }

            Path sourceImgDir = Path.of("src", "main", "webapp", "img");
            if (Files.exists(sourceImgDir.getParent())) {
                Files.createDirectories(sourceImgDir);
                removeOldColorVariants(sourceImgDir, prefix);
                Path sourceTarget = sourceImgDir.resolve(fileName);
                Files.write(sourceTarget, bytes);
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
    }
}
