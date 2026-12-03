# Hợp đồng chất lượng dữ liệu · nguồn chuyến đi và thanh toán · Nhóm NTK

> Mốc: trước buổi Ngày 5. Hợp đồng là cam kết giữa bên sinh dữ liệu (ứng dụng, hệ thống thanh toán) và bên dùng
> (Data Engineering, báo cáo doanh thu, mô hình tài xế). Mỗi cột ghi kiểu, đơn vị hoặc định dạng, miền giá trị hợp lệ,
> mã quy tắc trong `quy-tac-cde.md` kiểm cột đó, và chiều theo chuẩn ODCS (Open Data Contract Standard):
> `accuracy`, `completeness`, `conformity`, `consistency`, `coverage`, `timeliness`, `uniqueness` (có thể ghi nhiều, cách nhau dấu phẩy).

**Bên cung cấp:** Ứng dụng đặt xe CaseCo & Cổng thanh toán / Đối tác (HK02)
**Bên sử dụng:** Data Engineering, Khối Tài chính (doanh thu ngày), Khối Marketing (kênh), Khoa học dữ liệu (chấm điểm tài xế)
**Owner hợp đồng (chức danh):** Trưởng khối Tài chính (bảng thanh toán & giá cước) và Trưởng khối Vận hành (bảng chuyến đi)

| Cột | Kiểu | Đơn vị hoặc định dạng | Miền giá trị hợp lệ | Quy tắc (mã) | Chiều ODCS |
|---|---|---|---|---|---|
| chuyen_di.gia_cuoc_vnd | INTEGER | VND (đồng nguyên) | `>= 5000` với `hoan_thanh` không mã khuyến mãi; `0` chỉ khi `FREE100`; không NULL khi `hoan_thanh` | DQ-R01, DQ-R02, DQ-R10 | completeness, conformity, accuracy |
| chuyen_di.trang_thai | TEXT | chữ thường, gạch dưới | `'hoan_thanh'`, `'huy'`; nếu `hoan_thanh` thì `ket_thuc_luc >= dat_luc` | DQ-R03, DQ-R04 | conformity, consistency |
| chuyen_di.tai_xe_id | TEXT | `^TX[0-9]{4}$` | Không NULL khi `hoan_thanh`; đúng `TX` + 4 chữ số (không hậu tố `-B`) | DQ-R05, DQ-R06 | completeness, conformity, uniqueness |
| chuyen_di.kenh | TEXT | chữ thường, gạch dưới | `'ung_dung'`, `'doi_tac'`, `'doanh_nghiep'` | DQ-R07 | conformity |
| thanh_toan.so_tien | INTEGER | VND (đồng nguyên) | `> 0`; lệch với `chuyen_di.gia_cuoc_vnd` `<= 1000` VND khi `don_vi = 'VND'` | DQ-R09 | consistency, accuracy |
| thanh_toan.don_vi | TEXT | mã đơn vị chuẩn | `'VND'` (bắt buộc 100%, không dùng `'nghin_VND'`) | DQ-R08 | conformity |

## Thay đổi và vi phạm

**Số ngày báo trước khi đổi kiểu hoặc đơn vị:** 14
**Khi bên cung cấp vi phạm hợp đồng, ai quyết định chặn pipeline:** Owner nghiệp vụ chịu trách nhiệm dữ liệu (Trưởng khối Tài chính với `gia_cuoc_vnd`/`thanh_toan`, Trưởng khối Vận hành với `trang_thai`/`tai_xe_id`); Data Engineering (custodian) thực thi lệnh chặn theo quy tắc đã duyệt.
**dbt contract có bắt được đổi đơn vị không:** Không. `dbt model contract` chỉ kiểm tra tên cột và kiểu dữ liệu lúc build (ví dụ `so_tien` vẫn là `INTEGER`), nên nếu đối tác chuyển sang ghi theo nghìn đồng thì `dbt contract` vẫn cho qua. Chỉ có kiểm tra giá trị và đối chiếu ở phần quy tắc miền/đối soát (`DQ-R08` kiểm `don_vi = 'VND'`, `DQ-R09` đối soát 2 bảng và `DQ-R10` kiểm miền giá trị) mới bắt được lỗi đổi đơn vị.
