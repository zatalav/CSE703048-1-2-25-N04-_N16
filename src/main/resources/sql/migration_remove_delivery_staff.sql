-- Cleanup delivery-staff feature data.
-- Run once on MySQL after deploying code that removes delivery-staff module.

-- 1) Unassign orders that were linked to delivery staff accounts.
UPDATE DonHang d
JOIN NhanVien nv ON nv.nhanvien_id = d.nhanvien_id
SET d.nhanvien_id = NULL
WHERE LOWER(COALESCE(nv.chuc_vu, '')) LIKE '%van chuyen%'
   OR LOWER(COALESCE(nv.chuc_vu, '')) LIKE '%giao hang%';

-- 2) Remove delivery-staff accounts from employee table.
DELETE FROM NhanVien
WHERE LOWER(COALESCE(chuc_vu, '')) LIKE '%van chuyen%'
   OR LOWER(COALESCE(chuc_vu, '')) LIKE '%giao hang%';

-- 3) Remove delivery/shipping columns if present.
ALTER TABLE DonHang
DROP COLUMN IF EXISTS thuong_giao_hang;

ALTER TABLE DonHang
DROP COLUMN IF EXISTS phi_ship;

ALTER TABLE DonHang
DROP COLUMN IF EXISTS khoang_cach_km;

ALTER TABLE DonHang
DROP COLUMN IF EXISTS dia_chi_giao;

-- 4) Drop legacy delivery-only tables if they exist.
DROP TABLE IF EXISTS NhanVienGiaoHang;
DROP TABLE IF EXISTS NhanVienVanChuyen;
