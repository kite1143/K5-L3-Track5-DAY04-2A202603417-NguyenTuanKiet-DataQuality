-- Quy tắc chất lượng chạy được · CaseCo · Nhóm NTK
-- Mốc: trước buổi Ngày 5. Chạy thử: python -m labkit --chay-luat

-- DQ-R01 | Đầy đủ | chuyen_di.gia_cuoc_vnd
SELECT COUNT(*)
FROM chuyen_di
WHERE trang_thai = 'hoan_thanh'
  AND COALESCE(ma_khuyen_mai, '') <> 'FREE100'
  AND gia_cuoc_vnd IS NULL;

-- DQ-R02 | Hợp lệ | chuyen_di.gia_cuoc_vnd
SELECT COUNT(*)
FROM chuyen_di
WHERE trang_thai = 'hoan_thanh'
  AND gia_cuoc_vnd IS NOT NULL
  AND COALESCE(ma_khuyen_mai, '') = ''
  AND gia_cuoc_vnd < 0;

-- DQ-R03 | Hợp lệ | chuyen_di.trang_thai
SELECT COUNT(*)
FROM chuyen_di
WHERE trang_thai IS NULL
   OR trang_thai NOT IN ('hoan_thanh', 'huy');

-- DQ-R04 | Nhất quán | chuyen_di.trang_thai
SELECT COUNT(*)
FROM chuyen_di
WHERE trang_thai = 'hoan_thanh'
  AND (ket_thuc_luc IS NULL OR dat_luc IS NULL OR ket_thuc_luc < dat_luc);

-- DQ-R05 | Đầy đủ | chuyen_di.tai_xe_id
SELECT COUNT(*)
FROM chuyen_di
WHERE trang_thai = 'hoan_thanh'
  AND (tai_xe_id IS NULL OR TRIM(tai_xe_id) = '');

-- DQ-R06 | Hợp lệ | chuyen_di.tai_xe_id
SELECT COUNT(*)
FROM chuyen_di
WHERE tai_xe_id IS NOT NULL
  AND TRIM(tai_xe_id) <> ''
  AND tai_xe_id NOT GLOB 'TX[0-9][0-9][0-9][0-9]';

-- DQ-R07 | Hợp lệ | chuyen_di.kenh
SELECT COUNT(*)
FROM chuyen_di
WHERE kenh IS NULL
   OR kenh NOT IN ('ung_dung', 'doi_tac', 'doanh_nghiep');

-- DQ-R08 | Hợp lệ | thanh_toan.don_vi
SELECT COUNT(*)
FROM thanh_toan
WHERE don_vi IS NULL
   OR don_vi <> 'VND';

-- DQ-R09 | Nhất quán | thanh_toan.so_tien
SELECT COUNT(*)
FROM thanh_toan AS t
JOIN chuyen_di AS c ON c.chuyen_id = t.chuyen_id
WHERE t.don_vi = 'VND'
  AND t.trang_thai = 'thanh_cong'
  AND c.trang_thai = 'hoan_thanh'
  AND c.gia_cuoc_vnd IS NOT NULL
  AND ABS(t.so_tien - c.gia_cuoc_vnd) > 1000;

-- DQ-R10 | Chính xác | chuyen_di.gia_cuoc_vnd
SELECT COUNT(*)
FROM chuyen_di
WHERE trang_thai = 'hoan_thanh'
  AND COALESCE(ma_khuyen_mai, '') = ''
  AND gia_cuoc_vnd > 0
  AND gia_cuoc_vnd < 5000;

-- DQ-R11 | Kịp thời | chuyen_di.ghi_nhan_luc
SELECT COUNT(*)
FROM chuyen_di
WHERE trang_thai = 'hoan_thanh'
  AND ket_thuc_luc IS NOT NULL
  AND ghi_nhan_luc IS NOT NULL
  AND (
    (julianday(ghi_nhan_luc) - julianday(ket_thuc_luc)) * 24.0 > 2.0
    OR ket_thuc_luc > :ngay_trich
    OR ghi_nhan_luc > :ngay_trich
  );

-- DQ-R12 | Duy nhất | chuyen_di.chuyen_id
SELECT COUNT(*)
FROM (
  SELECT chuyen_id
  FROM chuyen_di
  GROUP BY chuyen_id
  HAVING COUNT(*) > 1
);
