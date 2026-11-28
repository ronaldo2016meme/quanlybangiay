package org.example.quanlybangiay.Controller;

import java.io.*;
import java.net.URLEncoder;
import java.nio.charset.StandardCharsets;
import java.util.ArrayList;
import java.util.List;

import jakarta.servlet.ServletException;
import jakarta.servlet.http.*;
import jakarta.servlet.annotation.*;
import org.example.quanlybangiay.Model.Size;
import org.example.quanlybangiay.Repository.SizeRepo;

@WebServlet(name = "SizeServletServlet", value = "/Size")
public class SizeServlet extends HttpServlet {
//    an
    SizeRepo sizeRepo = new SizeRepo();
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        request.setCharacterEncoding("UTF-8");
        String keyword = request.getParameter("keyword");

        List<Size> listSize = (keyword != null && !keyword.isBlank())
                ? sizeRepo.search(keyword)
                : sizeRepo.getAllSize();

        request.setAttribute("listSize", listSize);
        request.setAttribute("activeView", "size");

        request.getRequestDispatcher("Size.jsp").forward(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        request.setCharacterEncoding("UTF-8");
        String action = request.getParameter("action");

        if ("add".equals(action)) {
            String tenSize = request.getParameter("tenSize");

            if (tenSize == null || tenSize.isBlank()) {
                redirectWithMsg(response, request.getContextPath(), "err", "Vui lòng nhập tên Size.");
                return;
            }

            String cleanTenSize = tenSize.trim();
            if (sizeRepo.isTrungTenSize(cleanTenSize)) {
                redirectWithMsg(response, request.getContextPath(), "err", "Size \"" + cleanTenSize + "\" đã tồn tại.");
                return;
            }

            Size newSize = new Size();
            newSize.setTenSize(cleanTenSize);

            boolean ok = sizeRepo.add(newSize);
            if (ok) {
                redirectWithMsg(response, request.getContextPath(), "ok", "Thêm Size \"" + cleanTenSize + "\" thành công!");
            } else {
                redirectWithMsg(response, request.getContextPath(), "err", "Không thể thêm Size, vui lòng kiểm tra lại dữ liệu.");
            }
            return;
        }

        response.sendRedirect(request.getContextPath() + "/Size");
    }

    private void redirectWithMsg(HttpServletResponse response, String ctx, String type, String msg) throws IOException {
        String encoded = URLEncoder.encode(msg, StandardCharsets.UTF_8);
        response.sendRedirect(ctx + "/Size?" + type + "=" + encoded);
    }
}