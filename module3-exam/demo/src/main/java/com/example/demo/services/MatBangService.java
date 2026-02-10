package com.example.demo.services;

import com.example.demo.entities.MatBang;
import com.example.demo.models.MatBangModel;
import java.time.LocalDate;
import java.time.temporal.ChronoUnit;
import java.util.HashMap;
import java.util.List;
import java.util.Map;

public class MatBangService implements IMatBangService {
    private MatBangModel model = new MatBangModel();

    @Override
    public List<MatBang> findAll() { return model.selectAll(); }

    @Override
    public Map<String, String> save(MatBang mb) {
        Map<String, String> errors = new HashMap<>();

        if (!mb.getMaMatBang().matches("^[A-Z0-9]{3}-[A-Z0-9]{2}-[A-Z0-9]{2}$")) {
            errors.put("maMatBang", "Mã không đúng định dạng (VD: MGL-01-23).");
        }
        if (model.findById(mb.getMaMatBang()) != null) {
            errors.put("maMatBang", "Mã mặt bằng đã tồn tại!");
        }
        if (mb.getDienTich() <= 20) errors.put("dienTich", "Diện tích phải > 20m2.");
        if (mb.getGiaTien() <= 1000000) errors.put("giaTien", "Giá phải > 1.000.000 VNĐ.");
        if (mb.getNgayBatDau() != null && mb.getNgayKetThuc() != null) {
            long months = ChronoUnit.MONTHS.between(mb.getNgayBatDau().toLocalDate(), mb.getNgayKetThuc().toLocalDate());
            if (months < 6) errors.put("ngayKetThuc", "Ngày kết thúc phải lớn hơn ngày bắt đầu ít nhất 6 tháng.");
        }

        if (errors.isEmpty()) {
            try { model.save(mb); } catch (Exception e) { e.printStackTrace(); }
        }
        return errors;
    }

    @Override
    public void delete(String id) {
        try { model.delete(id); } catch (Exception e) { e.printStackTrace(); }
    }

    @Override
    public List<MatBang> search(String loai, String gia, String tang) {
        return model.search(loai, gia, tang);
    }
}