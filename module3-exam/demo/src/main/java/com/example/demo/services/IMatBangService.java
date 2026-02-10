package com.example.demo.services; // <-- Package chuẩn

import com.example.demo.entities.MatBang; // <-- Import chuẩn
import java.util.List;
import java.util.Map;

public interface IMatBangService {
    List<MatBang> findAll();
    Map<String, String> save(MatBang mb);
    void delete(String id);
    List<MatBang> search(String loai, String gia, String tang);
}