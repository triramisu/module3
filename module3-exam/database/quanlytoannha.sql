CREATE DATABASE IF NOT EXISTS quan_ly_toa_nha;
USE quan_ly_toa_nha;


CREATE TABLE mat_bang (
    id INT AUTO_INCREMENT PRIMARY KEY,
    ma_mat_bang VARCHAR(20) NOT NULL UNIQUE, 
    dien_tich DOUBLE NOT NULL,               
    trang_thai NVARCHAR(50) NOT NULL,       
    tang INT NOT NULL,                       
    loai_mat_bang NVARCHAR(50) NOT NULL,     
    mo_ta TEXT,                              
    gia_tien BIGINT NOT NULL,               
    ngay_bat_dau DATE NOT NULL,
    ngay_ket_thuc DATE NOT NULL             
);


INSERT INTO mat_bang (ma_mat_bang, dien_tich, trang_thai, tang, loai_mat_bang, mo_ta, gia_tien, ngay_bat_dau, ngay_ket_thuc) VALUES 
('MGL-01-23', 35.5, 'Trống', 5, 'Văn phòng chia sẻ', 'View hướng biển, thoáng mát', 5000000, '2024-01-01', '2024-07-01'),
('ABC-99-88', 55.0, 'Đầy đủ', 10, 'Văn phòng trọn gói', 'Có sẵn nội thất cao cấp', 12000000, '2024-02-15', '2024-12-15'),
('XYZ-12-34', 25.0, 'Hạ tầng', 3, 'Văn phòng chia sẻ', 'Phù hợp startup nhỏ', 2500000, '2024-03-01', '2024-09-01'),
('TOP-05-05', 100.0, 'Trống', 15, 'Văn phòng trọn gói', 'Tầng cao nhất, view toàn thành phố', 20000000, '2024-01-10', '2025-01-10'),
('LOW-01-01', 45.0, 'Đầy đủ', 1, 'Văn phòng chia sẻ', 'Tiện đi lại, ngay sảnh chính', 8000000, '2024-04-20', '2024-11-20'),
('MID-07-07', 30.0, 'Trống', 7, 'Văn phòng chia sẻ', 'Yên tĩnh, ánh sáng tốt', 4500000, '2024-05-05', '2024-11-05'),
('VIL-88-99', 60.5, 'Hạ tầng', 12, 'Văn phòng trọn gói', 'Sàn gỗ, đèn led đầy đủ', 15000000, '2024-06-01', '2025-06-01'),
('OFF-22-33', 22.0, 'Đầy đủ', 4, 'Văn phòng chia sẻ', 'Đủ chỗ cho 4 người', 3000000, '2024-02-01', '2024-08-01'),
('BIG-55-66', 150.0, 'Trống', 9, 'Văn phòng trọn gói', 'Không gian mở, phù hợp cty lớn', 30000000, '2024-03-15', '2025-03-15'),
('SML-11-22', 28.0, 'Hạ tầng', 2, 'Văn phòng chia sẻ', 'Giá rẻ, tiện ích cơ bản', 1500000, '2024-01-20', '2024-07-20');