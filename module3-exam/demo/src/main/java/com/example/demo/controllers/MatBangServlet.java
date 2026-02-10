package com.example.demo.controllers; // <-- Package chuẩn

// CÁC DÒNG IMPORT DƯỚI ĐÂY LÀ QUAN TRỌNG NHẤT
import com.example.demo.entities.MatBang;
import com.example.demo.services.MatBangService;
import com.example.demo.services.IMatBangService;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.sql.Date;
import java.util.Map;

@WebServlet(name = "MatBangServlet", urlPatterns = "/matbang")
public class MatBangServlet extends HttpServlet {
    private IMatBangService service = new MatBangService();

    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        String action = req.getParameter("action");
        if (action == null) action = "";
        switch (action) {
            case "create":
                req.getRequestDispatcher("/WEB-INF/views/matbang/create.jsp").forward(req, resp);
                break;
            case "search":
                req.setAttribute("danhSach", service.search(req.getParameter("loaiMatBang"), req.getParameter("giaTien"), req.getParameter("tang")));
                req.getRequestDispatcher("/WEB-INF/views/matbang/list.jsp").forward(req, resp);
                break;
            default:
                req.setAttribute("danhSach", service.findAll());
                req.getRequestDispatcher("/WEB-INF/views/matbang/list.jsp").forward(req, resp);
        }
    }

    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        String action = req.getParameter("action");
        if ("create".equals(action)) {
            try {
                MatBang mb = new MatBang(
                        req.getParameter("maMatBang"),
                        Double.parseDouble(req.getParameter("dienTich")),
                        req.getParameter("trangThai"),
                        Integer.parseInt(req.getParameter("tang")),
                        req.getParameter("loaiMatBang"),
                        req.getParameter("moTa"),
                        Long.parseLong(req.getParameter("giaTien")),
                        Date.valueOf(req.getParameter("ngayBatDau")),
                        Date.valueOf(req.getParameter("ngayKetThuc"))
                );
                Map<String, String> errors = service.save(mb);
                if (errors.isEmpty()) {
                    resp.sendRedirect("matbang");
                } else {
                    req.setAttribute("errors", errors);
                    req.setAttribute("matBang", mb);
                    req.getRequestDispatcher("/WEB-INF/views/matbang/create.jsp").forward(req, resp);
                }
            } catch (Exception e) { e.printStackTrace(); }
        } else if ("delete".equals(action)) {
            service.delete(req.getParameter("id"));
            resp.sendRedirect("matbang");
        }
    }
}