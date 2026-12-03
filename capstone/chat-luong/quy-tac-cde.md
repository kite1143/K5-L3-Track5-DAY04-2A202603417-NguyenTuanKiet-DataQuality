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
| CDE và phạm vi | `chuyen_di.gia_cuoc_vnd` · chuyến `trang_thai = 'hoan_thanh'` không có `ma_khuyen_mai = 'FREE100'` |
| Ngưỡng | 0 dòng thiếu mỗi ngày |
| Đo bằng | `capstone/chat-luong/dq_rules.sql` DQ-R01 · chạy lúc 06:00 hằng ngày |
| Owner | Trưởng khối Tài chính |
| Khi trượt | Mở sự cố mức 1, báo Chuyên viên dữ liệu Tài chính và Trưởng khối Tài chính |
| Phục vụ quyết định | Báo cáo doanh thu ngày và đối soát tài chính |

**Nguồn:** Antigravity (skill caseco-dq-rule), nhóm NTK chốt ngưỡng và hành động · **Hành động khi trượt:** cách ly

### DQ-R02 · Giá cước hợp lệ tối thiểu không âm

| Trường | Giá trị |
|---|---|
| Chiều | Hợp lệ |
| CDE và phạm vi | `chuyen_di.gia_cuoc_vnd` · chuyến `trang_thai = 'hoan_thanh'`, `gia_cuoc_vnd IS NOT NULL`, không có `ma_khuyen_mai` |
| Ngưỡng | 0 dòng giá âm mỗi ngày |
| Đo bằng | `capstone/chat-luong/dq_rules.sql` DQ-R02 · chạy lúc 06:00 hằng ngày |
| Owner | Trưởng khối Tài chính |
| Khi trượt | Mở sự cố mức 1, báo Chuyên viên dữ liệu Tài chính và Trưởng khối Tài chính |
| Phục vụ quyết định | Đối soát doanh thu ngày và phân bổ ngân sách Marketing |

**Nguồn:** Antigravity (skill caseco-dq-rule), nhóm NTK chốt ngưỡng và hành động · **Hành động khi trượt:** chặn

### DQ-R03 · Trạng thái chuyến đi thuộc danh mục chuẩn

| Trường | Giá trị |
|---|---|
| Chiều | Hợp lệ |
| CDE và phạm vi | `chuyen_di.trang_thai` · mọi dòng trong bảng `chuyen_di` |
| Ngưỡng | 0 dòng vi phạm mỗi ngày (100% thuộc `{'hoan_thanh', 'huy'}`) |
| Đo bằng | `capstone/chat-luong/dq_rules.sql` DQ-R03 · chạy lúc 06:00 hằng ngày |
| Owner | Trưởng khối Vận hành |
| Khi trượt | Mở sự cố mức 1, báo Chuyên viên dữ liệu Vận hành và Trưởng khối Vận hành |
| Phục vụ quyết định | Đếm chỉ số chuyến hoàn thành và báo cáo vận hành ngày |

**Nguồn:** Antigravity (skill caseco-dq-rule), nhóm NTK chốt ngưỡng và hành động · **Hành động khi trượt:** chặn

### DQ-R04 · Thời điểm kết thúc nhất quán với thời điểm đặt

| Trường | Giá trị |
|---|---|
| Chiều | Nhất quán |
| CDE và phạm vi | `chuyen_di.trang_thai` · chuyến `trang_thai = 'hoan_thanh'` (`ket_thuc_luc >= dat_luc`) |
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
| CDE và phạm vi | `chuyen_di.tai_xe_id` · chuyến `trang_thai = 'hoan_thanh'` |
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
| CDE và phạm vi | `chuyen_di.tai_xe_id` · mọi chuyến có `tai_xe_id` không rỗng |
| Ngưỡng | 0 dòng sai định dạng `TX` + 4 chữ số mỗi ngày |
| Đo bằng | `capstone/chat-luong/dq_rules.sql` DQ-R06 · chạy lúc 06:00 hằng ngày |
| Owner | Trưởng nhóm Quản lý tài xế |
| Khi trượt | Mở sự cố mức 1, báo Chuyên viên dữ liệu Vận hành và Trưởng nhóm Quản lý tài xế |
| Phục vụ quyết định | Trả tiền tài xế và quản lý golden record tài xế |

**Nguồn:** Antigravity (skill caseco-dq-rule), nhóm NTK chốt ngưỡng và hành động · **Hành động khi trượt:** cảnh báo

### DQ-R07 · Kênh đặt chuyến thuộc danh mục chuẩn

| Trường | Giá trị |
|---|---|
| Chiều | Hợp lệ |
| CDE và phạm vi | `chuyen_di.kenh` · mọi dòng trong bảng `chuyen_di` |
| Ngưỡng | 0 dòng ngoài tập `{'ung_dung', 'doi_tac', 'doanh_nghiep'}` mỗi ngày |
| Đo bằng | `capstone/chat-luong/dq_rules.sql` DQ-R07 · chạy lúc 06:00 hằng ngày |
| Owner | Trưởng khối Marketing |
| Khi trượt | Mở sự cố mức 2, báo Chuyên viên phân tích Marketing và Trưởng khối Marketing |
| Phục vụ quyết định | Báo cáo doanh thu theo kênh và phân bổ ngân sách Marketing |

**Nguồn:** Antigravity (skill caseco-dq-rule), nhóm NTK chốt ngưỡng và hành động · **Hành động khi trượt:** chặn

### DQ-R08 · Đơn vị tiền tệ thanh toán phải là VND

| Trường | Giá trị |
|---|---|
| Chiều | Hợp lệ |
| CDE và phạm vi | `thanh_toan.don_vi` · mọi giao dịch trong bảng `thanh_toan` |
| Ngưỡng | 0 dòng có `don_vi <> 'VND'` mỗi ngày (100% VND) |
| Đo bằng | `capstone/chat-luong/dq_rules.sql` DQ-R08 · chạy lúc 06:00 hằng ngày |
| Owner | Trưởng khối Tài chính |
| Khi trượt | Mở sự cố mức 1, báo Chuyên viên dữ liệu Tài chính và Trưởng khối Tài chính |
| Phục vụ quyết định | Báo cáo doanh thu ngày và đối soát thanh toán đối tác |

**Nguồn:** Antigravity (skill caseco-dq-rule), nhóm NTK chốt ngưỡng và hành động · **Hành động khi trượt:** chặn

### DQ-R09 · Số tiền thanh toán khớp giá cước chuyến đi

| Trường | Giá trị |
|---|---|
| Chiều | Nhất quán |
| CDE và phạm vi | `thanh_toan.so_tien` · đối chiếu hai bảng `thanh_toan` (`don_vi = 'VND'`, `trang_thai = 'thanh_cong'`) và `chuyen_di` (`trang_thai = 'hoan_thanh'`) theo `chuyen_id` |
| Ngưỡng | 0 dòng lệch `ABS(so_tien - gia_cuoc_vnd) > 1000` mỗi ngày |
| Đo bằng | `capstone/chat-luong/dq_rules.sql` DQ-R09 · chạy lúc 06:00 hằng ngày |
| Owner | Trưởng khối Tài chính |
| Khi trượt | Mở sự cố mức 1, báo Chuyên viên dữ liệu Tài chính và Trưởng khối Tài chính |
| Phục vụ quyết định | Đối soát từng đồng và chốt sổ doanh thu ngày |

**Nguồn:** Antigravity (skill caseco-dq-rule), nhóm NTK chốt ngưỡng và hành động · **Hành động khi trượt:** cảnh báo

### DQ-R10 · Giá cước chuyến hoàn thành không thấp bất thường

| Trường | Giá trị |
|---|---|
| Chiều | Chính xác |
| CDE và phạm vi | `chuyen_di.gia_cuoc_vnd` · chuyến `trang_thai = 'hoan_thanh'`, không có `ma_khuyen_mai`, giá dương `< 5000` (nghi sai đơn vị nghìn đồng) |
| Ngưỡng | 0 dòng có `0 < gia_cuoc_vnd < 5000` mỗi ngày |
| Đo bằng | `capstone/chat-luong/dq_rules.sql` DQ-R10 · chạy lúc 06:00 hằng ngày |
| Owner | Trưởng khối Tài chính |
| Khi trượt | Mở sự cố mức 1, báo Chuyên viên dữ liệu Tài chính và Quản lý đối tác |
| Phục vụ quyết định | Báo cáo doanh thu ngày và mô hình giá theo khu vực |

**Nguồn:** Antigravity (skill caseco-dq-rule), nhóm NTK chốt ngưỡng và hành động · **Hành động khi trượt:** cảnh báo

### DQ-R11 · Độ trễ ghi nhận chuyến đi vào kho không quá 2 giờ

| Trường | Giá trị |
|---|---|
| Chiều | Kịp thời |
| CDE và phạm vi | `chuyen_di.ghi_nhan_luc` · chuyến `trang_thai = 'hoan_thanh'` có `ket_thuc_luc` và `ghi_nhan_luc` (trễ `> 2` giờ hoặc mốc thời gian sau `:ngay_trich`) |
| Ngưỡng | <= 2 dòng trễ mỗi ngày (0% sau `:ngay_trich`) |
| Đo bằng | `capstone/chat-luong/dq_rules.sql` DQ-R11 · chạy lúc 06:00 hằng ngày |
| Owner | Trưởng khối Vận hành |
| Khi trượt | Mở sự cố mức 2, báo Chuyên viên dữ liệu Vận hành và Data Engineering |
| Phục vụ quyết định | Báo cáo vận hành ngày và chốt sổ tài chính |

**Nguồn:** Antigravity (skill caseco-dq-rule), nhóm NTK chốt ngưỡng và hành động · **Hành động khi trượt:** cảnh báo

### DQ-R12 · Mã chuyến đi là duy nhất trong bảng chuyến đi

| Trường | Giá trị |
|---|---|
| Chiều | Duy nhất |
| CDE và phạm vi | `chuyen_di.chuyen_id` · mọi dòng trong bảng `chuyen_di` |
| Ngưỡng | 0 dòng trùng `chuyen_id` mỗi ngày |
| Đo bằng | `capstone/chat-luong/dq_rules.sql` DQ-R12 · chạy lúc 06:00 hằng ngày |
| Owner | Trưởng khối Vận hành |
| Khi trượt | Mở sự cố mức 1, báo Chuyên viên dữ liệu Vận hành và Trưởng khối Tài chính |
| Phục vụ quyết định | Đếm số chuyến và tránh cộng trùng doanh thu |

**Nguồn:** Antigravity (skill caseco-dq-rule), nhóm NTK chốt ngưỡng và hành động · **Hành động khi trượt:** cách ly
