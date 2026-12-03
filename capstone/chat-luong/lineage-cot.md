# Lineage cấp cột · pipeline doanh thu và đặc trưng tài xế · Nhóm NTK

> Mốc: trước buổi Ngày 5. Đọc bốn file `du-lieu/sql/01…04_*.sql` và chạy `python3 scripts/chay_pipeline.py` để xem các bảng phía sau.
> Mỗi dòng là **một cạnh**: cột đích lấy giá trị (hoặc bị ảnh hưởng) từ một cột nguồn. Viết cột dạng `bang.cot`, đúng tên trong pipeline.
> Loại và kiểu con theo OpenLineage (column lineage facet):
>
> - `DIRECT`: giá trị cột đích tính từ cột nguồn. Kiểu con `IDENTITY` (chép nguyên), `TRANSFORMATION` (biến đổi từng dòng), `AGGREGATION` (gộp nhiều dòng: SUM, AVG, COUNT, MAX).
> - `INDIRECT`: cột nguồn không vào giá trị nhưng quyết định dòng nào có mặt hoặc nhóm thế nào. Kiểu con `FILTER` (WHERE), `JOIN` (ON), `GROUP_BY`, `SORT`, `WINDOW`, `CONDITIONAL` (CASE WHEN).
>
> Cạnh INDIRECT là cạnh hay bị bỏ sót nhất, và cũng là cạnh làm hỏng báo cáo khi nguồn đổi giá trị. Cần ít nhất 12 cạnh,
> có cạnh tới `doanh_thu_theo_kenh` và `dac_trung_tai_xe`, có ít nhất một cạnh `FILTER`, `JOIN` và `CONDITIONAL`.

| Cột đích | Cột nguồn | Loại | Kiểu con | Bước SQL |
|---|---|---|---|---|
| stg_chuyen_di.gia_cuoc_vnd | chuyen_di.gia_cuoc_vnd | DIRECT | IDENTITY | 01_stg_chuyen_di.sql |
| stg_chuyen_di.gia_cuoc_vnd | chuyen_di.trang_thai | INDIRECT | FILTER | 01_stg_chuyen_di.sql |
| stg_chuyen_di.kenh | chuyen_di.kenh | DIRECT | IDENTITY | 01_stg_chuyen_di.sql |
| stg_chuyen_di.chuyen_id | chuyen_di.chuyen_id | DIRECT | IDENTITY | 01_stg_chuyen_di.sql |
| stg_thanh_toan.so_tien | thanh_toan.so_tien | DIRECT | IDENTITY | 02_stg_thanh_toan.sql |
| stg_thanh_toan.so_tien | thanh_toan.trang_thai | INDIRECT | FILTER | 02_stg_thanh_toan.sql |
| doanh_thu_theo_kenh.ngay | stg_chuyen_di.ket_thuc_luc | DIRECT | TRANSFORMATION | 03_doanh_thu_theo_kenh.sql |
| doanh_thu_theo_kenh.kenh | stg_chuyen_di.kenh | DIRECT | IDENTITY | 03_doanh_thu_theo_kenh.sql |
| doanh_thu_theo_kenh.so_chuyen | stg_chuyen_di.chuyen_id | DIRECT | AGGREGATION | 03_doanh_thu_theo_kenh.sql |
| doanh_thu_theo_kenh.doanh_thu_vnd | stg_thanh_toan.so_tien | DIRECT | AGGREGATION | 03_doanh_thu_theo_kenh.sql |
| doanh_thu_theo_kenh.doanh_thu_vnd | stg_chuyen_di.chuyen_id | INDIRECT | JOIN | 03_doanh_thu_theo_kenh.sql |
| doanh_thu_theo_kenh.doanh_thu_vnd | stg_thanh_toan.chuyen_id | INDIRECT | JOIN | 03_doanh_thu_theo_kenh.sql |
| doanh_thu_theo_kenh.doanh_thu_vnd | stg_chuyen_di.ket_thuc_luc | INDIRECT | GROUP_BY | 03_doanh_thu_theo_kenh.sql |
| doanh_thu_theo_kenh.doanh_thu_vnd | stg_chuyen_di.kenh | INDIRECT | GROUP_BY | 03_doanh_thu_theo_kenh.sql |
| dac_trung_tai_xe.so_chuyen_dat | chuyen_di.chuyen_id | DIRECT | AGGREGATION | 04_dac_trung_tai_xe.sql |
| dac_trung_tai_xe.so_chuyen_dat | chuyen_di.tai_xe_id | INDIRECT | FILTER | 04_dac_trung_tai_xe.sql |
| dac_trung_tai_xe.ty_le_huy | chuyen_di.trang_thai | INDIRECT | CONDITIONAL | 04_dac_trung_tai_xe.sql |
| dac_trung_tai_xe.gia_tb_vnd | chuyen_di.gia_cuoc_vnd | DIRECT | AGGREGATION | 04_dac_trung_tai_xe.sql |
| dac_trung_tai_xe.gia_tb_vnd | chuyen_di.trang_thai | INDIRECT | CONDITIONAL | 04_dac_trung_tai_xe.sql |
| dac_trung_tai_xe.chuyen_cuoi_luc | chuyen_di.ket_thuc_luc | DIRECT | AGGREGATION | 04_dac_trung_tai_xe.sql |

## Phân tích tác động

> Chọn một thay đổi có thật ở nguồn (ví dụ hệ thống thanh toán bắt đầu ghi một phần `so_tien` theo nghìn đồng,
> hoặc ứng dụng thêm giá trị mới cho `trang_thai`). Lần theo bảng lineage ở trên tới các cột cuối cùng.

**Thay đổi:** Đối tác HK02 gửi `thanh_toan.don_vi = 'nghin_VND'` và ghi `thanh_toan.so_tien` theo nghìn đồng (thay vì `VND`), hoặc ứng dụng ghi `chuyen_di.trang_thai = 'hoan thanh'` (có khoảng trắng).
**Cột hạ nguồn bị ảnh hưởng:** `stg_thanh_toan.so_tien` -> `doanh_thu_theo_kenh.doanh_thu_vnd` (bị cộng thiếu 1.000 lần cho 15 giao dịch HK02); và `stg_chuyen_di.*` -> `doanh_thu_theo_kenh.so_chuyen`, `dac_trung_tai_xe.gia_tb_vnd` (bị loại khỏi `WHERE trang_thai = 'hoan_thanh'` và `CASE WHEN`).
**Báo cho:** Trưởng khối Tài chính (chỉ số `doanh_thu_vnd`), Trưởng khối Vận hành (`trang_thai`), Chuyên viên dữ liệu Tài chính và nhóm Khoa học dữ liệu.
**Chặn, cảnh báo hay cách ly:** **Chặn** ở bước `02_stg_thanh_toan.sql` / ingest với `DQ-R08` (`don_vi <> 'VND'`) và `DQ-R03` (`trang_thai` ngoài danh mục).
**Vì sao:** `02_stg_thanh_toan.sql` và `03_doanh_thu_theo_kenh.sql` không kiểm tra cột `don_vi`, nên `SUM(t.so_tien)` cộng thẳng số nghìn đồng vào số đồng, làm sai lệch báo cáo doanh thu của Giám đốc Kinh doanh; chặn sớm tại nguồn tránh sai số lan xuống dashboard và mô hình.

## Chất lượng cho mô hình

> Bước 4 do nhóm Khoa học dữ liệu chạy mỗi thứ Hai để chấm điểm tài xế (xếp chuyến ưu tiên, thưởng tuần).

**Đặc trưng nào bị lỗi tuần 48 làm sai, và sai theo hướng nào:** `so_chuyen_dat` tăng giả do 3 chuyến trùng `chuyen_id`; `TX0023` và `TX0041` bị tách đôi thành `TX0023-B`/`TX0041-B` làm giảm `so_chuyen_dat`; `ty_le_huy` lệch vì 3 chuyến `'hoan thanh'` không khớp `CASE WHEN trang_thai = 'hoan_thanh'`; `gia_tb_vnd` bị kéo xuống bởi 2 giá âm (`-103000`, `-145000`) và 4 giá nghìn đồng (`26–107`); `chuyen_cuoi_luc` bị đẩy sang `2026-12-29` do 2 chuyến ghi nhầm tháng tương lai.
**Lệch giữa lúc huấn luyện và lúc chạy:** Nếu lúc huấn luyện mô hình lọc sạch `trang_thai = 'hoan_thanh'`, chuẩn hóa đơn vị `VND` và gộp mã `-B`, nhưng lúc chạy Bước 4 đọc thẳng bảng `chuyen_di` thô có `'hoan thanh'`, giá âm và mã `-B`, phân phối đặc trưng đầu vào bị lệch (training-serving skew), khiến mô hình chấm điểm sai và xếp nhầm chuyến ưu tiên/thưởng tuần.
**Quy tắc nào của nhóm nên chạy trước bước 4:** Cần chạy tối thiểu `DQ-R01` (đủ giá), `DQ-R02` (không âm), `DQ-R03` (trạng thái chuẩn), `DQ-R05` (đủ `tai_xe_id`), `DQ-R06` (định dạng `tai_xe_id`), `DQ-R10` (chính xác đơn vị giá) và `DQ-R12` (duy nhất `chuyen_id`) trước khi chạy `04_dac_trung_tai_xe.sql`.
