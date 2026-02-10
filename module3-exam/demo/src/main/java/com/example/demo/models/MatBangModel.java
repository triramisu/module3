package com.example.demo.models;

import com.example.demo.entities.MatBang;
import java.sql.*;
import java.util.ArrayList;
import java.util.List;

public class MatBangModel {
    private String jdbcURL = "jdbc:mysql://localhost:3306/quan_ly_toa_nha?useSSL=false";
    private String jdbcUsername = "root";
    private String jdbcPassword = "@MinhPham123";

    protected Connection getConnection() {
        Connection connection = null;
        try {
            Class.forName("com.mysql.cj.jdbc.Driver");
            connection = DriverManager.getConnection(jdbcURL, jdbcUsername, jdbcPassword);
        } catch (SQLException | ClassNotFoundException e) {
            e.printStackTrace();
        }
        return connection;
    }

    public List<MatBang> selectAll() {
        List<MatBang> list = new ArrayList<>();
        try (Connection conn = getConnection();
             PreparedStatement ps = conn.prepareStatement("SELECT * FROM mat_bang ORDER BY dien_tich ASC")) {
            ResultSet rs = ps.executeQuery();
            while (rs.next()) list.add(mapRow(rs));
        } catch (SQLException e) { e.printStackTrace(); }
        return list;
    }

    public void save(MatBang mb) throws SQLException {
        try (Connection conn = getConnection();
             PreparedStatement ps = conn.prepareStatement("INSERT INTO mat_bang (ma_mat_bang, dien_tich, trang_thai, tang, loai_mat_bang, mo_ta, gia_tien, ngay_bat_dau, ngay_ket_thuc) VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?)")) {
            ps.setString(1, mb.getMaMatBang());
            ps.setDouble(2, mb.getDienTich());
            ps.setString(3, mb.getTrangThai());
            ps.setInt(4, mb.getTang());
            ps.setString(5, mb.getLoaiMatBang());
            ps.setString(6, mb.getMoTa());
            ps.setLong(7, mb.getGiaTien());
            ps.setDate(8, mb.getNgayBatDau());
            ps.setDate(9, mb.getNgayKetThuc());
            ps.executeUpdate();
        }
    }

    public void delete(String maMatBang) throws SQLException {
        try (Connection conn = getConnection();
             PreparedStatement ps = conn.prepareStatement("DELETE FROM mat_bang WHERE ma_mat_bang = ?")) {
            ps.setString(1, maMatBang);
            ps.executeUpdate();
        }
    }

    public List<MatBang> search(String loai, String gia, String tang) {
        List<MatBang> list = new ArrayList<>();
        StringBuilder sql = new StringBuilder("SELECT * FROM mat_bang WHERE 1=1 ");
        if (loai != null && !loai.isEmpty()) sql.append(" AND loai_mat_bang LIKE ?");
        if (gia != null && !gia.isEmpty()) sql.append(" AND gia_tien <= ?");
        if (tang != null && !tang.isEmpty()) sql.append(" AND tang = ?");

        try (Connection conn = getConnection();
             PreparedStatement ps = conn.prepareStatement(sql.toString())) {
            int i = 1;
            if (loai != null && !loai.isEmpty()) ps.setString(i++, "%" + loai + "%");
            if (gia != null && !gia.isEmpty()) ps.setLong(i++, Long.parseLong(gia));
            if (tang != null && !tang.isEmpty()) ps.setInt(i++, Integer.parseInt(tang));
            ResultSet rs = ps.executeQuery();
            while (rs.next()) list.add(mapRow(rs));
        } catch (SQLException e) { e.printStackTrace(); }
        return list;
    }

    public MatBang findById(String id) {
        try (Connection conn = getConnection();
             PreparedStatement ps = conn.prepareStatement("SELECT * FROM mat_bang WHERE ma_mat_bang = ?")) {
            ps.setString(1, id);
            ResultSet rs = ps.executeQuery();
            if (rs.next()) return mapRow(rs);
        } catch (SQLException e) { e.printStackTrace(); }
        return null;
    }

    private MatBang mapRow(ResultSet rs) throws SQLException {
        return new MatBang(
                rs.getString("ma_mat_bang"), rs.getDouble("dien_tich"), rs.getString("trang_thai"),
                rs.getInt("tang"), rs.getString("loai_mat_bang"), rs.getString("mo_ta"),
                rs.getLong("gia_tien"), rs.getDate("ngay_bat_dau"), rs.getDate("ngay_ket_thuc")
        );
    }
}