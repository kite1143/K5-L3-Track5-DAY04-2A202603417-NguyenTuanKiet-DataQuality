# Quy tắc chất lượng cho CDE · Nhóm NTK

> **Cuối buổi (phần capstone 2:25–2:45):** dùng skill `caseco-dq-rule` nháp ít nhất hai quy tắc cho mỗi CDE
> `chuyen_di.gia_cuoc_vnd`, `chuyen_di.trang_thai`, `chuyen_di.tai_xe_id`. Nhóm quyết ngưỡng và owner.
> Dòng **Nguồn:** ghi `Nhóm` nếu nhóm tự viết. Nếu dùng AI, ghi tên công cụ thực tế và phần nhóm chỉnh, ví dụ `Codex, nhóm sửa cách đo`. Đây là thói quen minh bạch về đóng góp của AI, dùng lại ở Ngày 13.
>
> **Trước buổi Ngày 5:** thêm thẻ tới ít nhất 12 quy tắc (DQ-R07 trở đi), phủ đủ sáu chiều, có `chuyen_di.kenh`
> và `thanh_toan.so_tien`/`thanh_toan.don_vi`, ít nhất một quy tắc đối chiếu hai bảng. Mỗi thẻ có
> **Hành động khi trượt:** `chặn`, `cảnh báo` hoặc `cách ly`, và một câu SQL cùng mã trong `dq_rules.sql`.
>
> Owner phải trùng `capstone/skills/caseco-dq-rule/references/owners.md`. Ngưỡng là con số.
> "Khi trượt" ghi "Mở sự cố mức 1/2/3, báo <ai>". Cách viết theo `capstone/skills/caseco-dq-rule/assets/the-quy-tac.md`.

### DQ-R01 · Giá cước đầy đủ khi chuyến hoàn thành

| Trường | Giá trị |
|---|---|
| Chiều | Đầy đủ |
| CDE và phạm vi | `chuyen_di.gia_cuoc_vnd` · chuyến `trang_thai = 'hoan_thanh'` không có `ma_khuyen_mai = 'FREE100'`, lọc `date(ket_thuc_luc) = date(:ngay_trich)` |
| Ngưỡng | >= 99,5% mỗi ngày |
| Đo bằng | `capstone/chat-luong/dq_rules.sql` DQ-R01 · chạy lúc 06:00 hằng ngày |
| Owner | Trưởng khối Tài chính |
| Khi trượt | Mở sự cố mức 1, báo Chuyên viên dữ liệu Tài chính và Trưởng khối Tài chính |
| Phục vụ quyết định | Báo cáo doanh thu ngày và đối soát tài chính |

**Nguồn:** Antigravity (skill caseco-dq-rule), nhóm NTK chốt ngưỡng và hành động · **Hành động khi trượt:** cách ly

### DQ-R02 · Giá cước hợp lệ tối thiểu không âm

| Trường | Giá trị |
|---|---|
| Chiều | Hợp lệ |
| CDE và phạm vi | `chuyen_di.gia_cuoc_vnd` · chuyến `trang_thai = 'hoan_thanh'`, `gia_cuoc_vnd IS NOT NULL`, không có `ma_khuyen_mai`, lọc `date(ket_thuc_luc) = date(:ngay_trich)` |
| Ngưỡng | >= 99,9% mỗi ngày (bắt lỗi âm như `-45000` và giá nhỏ bất thường `< 5000`) |
| Đo bằng | `capstone/chat-luong/dq_rules.sql` DQ-R02 · chạy lúc 06:00 hằng ngày |
| Owner | Trưởng khối Tài chính |
| Khi trượt | Mở sự cố mức 1, báo Chuyên viên dữ liệu Tài chính và Trưởng khối Tài chính |
| Phục vụ quyết định | Đối soát doanh thu ngày và phân bổ ngân sách Marketing |

**Nguồn:** Antigravity (skill caseco-dq-rule), nhóm NTK chốt ngưỡng 5000 và hành động · **Hành động khi trượt:** chặn

### DQ-R03 · Trạng thái chuyến đi thuộc danh mục chuẩn

| Trường | Giá trị |
|---|---|
| Chiều | Hợp lệ |
| CDE và phạm vi | `chuyen_di.trang_thai` · mọi dòng trong ngày trích `date(ghi_nhan_luc) = date(:ngay_trich)` |
| Ngưỡng | 0 dòng vi phạm mỗi ngày (100% thuộc `{'hoan_thanh', 'huy'}`, không có ngoại lệ hợp lệ) |
| Đo bằng | `capstone/chat-luong/dq_rules.sql` DQ-R03 · chạy lúc 06:00 hằng ngày |
| Owner | Trưởng khối Vận hành |
| Khi trượt | Mở sự cố mức 1, báo Chuyên viên dữ liệu Vận hành và Trưởng khối Vận hành |
| Phục vụ quyết định | Đếm chỉ số chuyến hoàn thành và báo cáo vận hành ngày |

**Nguồn:** Antigravity (skill caseco-dq-rule), nhóm NTK chốt ngưỡng và hành động · **Hành động khi trượt:** chặn

### DQ-R04 · Thời điểm kết thúc nhất quán với thời điểm đặt

| Trường | Giá trị |
|---|---|
| Chiều | Nhất quán |
| CDE và phạm vi | `chuyen_di.trang_thai` · chuyến `trang_thai = 'hoan_thanh'` trong ngày trích (`ket_thuc_luc >= dat_luc`) |
| Ngưỡng | 0 dòng vi phạm mỗi ngày |
| Đo bằng | `capstone/chat-luong/dq_rules.sql` DQ-R04 · chạy lúc 06:00 hằng ngày |
| Owner | Trưởng khối Vận hành |
| Khi trượt | Mở sự cố mức 2, báo Chuyên viên dữ liệu Vận hành và nhóm Data Science |
| Phục vụ quyết định | Mô hình dự báo thời lượng và giá cước theo khu vực |

**Nguồn:** Antigravity (skill caseco-dq-rule), nhóm NTK chốt phạm vi và hành động · **Hành động khi trượt:** cảnh báo

### DQ-R05 · Mã tài xế đầy đủ khi chuyến hoàn thành

| Trường | Giá trị |
|---|---|
| Chiều | Đầy đủ |
| CDE và phạm vi | `chuyen_di.tai_xe_id` · chuyến `trang_thai = 'hoan_thanh'`, lọc `date(ket_thuc_luc) = date(:ngay_trich)` |
| Ngưỡng | 0 dòng thiếu mỗi ngày |
| Đo bằng | `capstone/chat-luong/dq_rules.sql` DQ-R05 · chạy lúc 06:00 hằng ngày |
| Owner | Trưởng nhóm Quản lý tài xế |
| Khi trượt | Mở sự cố mức 1, báo Chuyên viên dữ liệu Vận hành và Trưởng nhóm Quản lý tài xế |
| Phục vụ quyết định | Trả tiền tài xế và đối soát chuyến hoàn thành |

**Nguồn:** Antigravity (skill caseco-dq-rule), nhóm NTK chốt ngưỡng và hành động · **Hành động khi trượt:** cách ly

### DQ-R06 · Định dạng mã tài xế hợp lệ (không hậu tố trùng)

| Trường | Giá trị |
|---|---|
| Chiều | Hợp lệ |
| CDE và phạm vi | `chuyen_di.tai_xe_id` · mọi chuyến có `tai_xe_id IS NOT NULL AND TRIM(tai_xe_id) <> ''`, lọc `date(ghi_nhan_luc) = date(:ngay_trich)` |
| Ngưỡng | 0 dòng sai định dạng `TX` + 4 chữ số mỗi ngày |
| Đo bằng | `capstone/chat-luong/dq_rules.sql` DQ-R06 · chạy lúc 06:00 hằng ngày |
| Owner | Trưởng nhóm Quản lý tài xế |
| Khi trượt | Mở sự cố mức 1, báo Chuyên viên dữ liệu Vận hành và Trưởng nhóm Quản lý tài xế |
| Phục vụ quyết định | Trả tiền tài xế và quản lý golden record tài xế |

**Nguồn:** Antigravity (skill caseco-dq-rule), nhóm NTK chốt ngưỡng và hành động · **Hành động khi trượt:** cảnh báo
