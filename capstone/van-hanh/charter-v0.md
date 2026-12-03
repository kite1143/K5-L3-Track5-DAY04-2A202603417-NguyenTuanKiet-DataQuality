# Charter quản trị dữ liệu CaseCo · v0 · Nhóm NTK

> Charter này lớn dần qua 13 ngày. Ngày 4 bắt buộc mục "Lineage và chất lượng dữ liệu" (mốc trước buổi Ngày 5). Mục "Glossary & catalog" chép từ repo Ngày 3. Các mục khác để nguyên dòng "Điền ở Ngày …".

## Phạm vi và mục tiêu

Điền ở Ngày 12.

## Vai trò

Chép bảng RACI nhóm làm ở Ngày 2 vào đây ở Ngày 12.

## Glossary & catalog

- Ai sở hữu chương trình catalog (chức danh): …
- Baseline độ phủ "đủ cả ba" (owner, mô tả đã duyệt, dữ liệu cá nhân) trên các dòng catalog, ngày đo (lấy từ `python3 -m labkit`): …
- Mục tiêu sau 90 ngày (số, hạn và một chỉ số chất lượng đi kèm): …
- Quy tắc mô tả do AI viết: …
- Luồng duyệt thuật ngữ (ai đề xuất, ai duyệt, trạng thái nào): …
- Nhịp rà lại catalog và glossary: …
- Chỉ số này có thể bị "làm đẹp" thế nào, và nhóm chặn bằng cách nào: …

## Lineage và chất lượng dữ liệu

- Owner chương trình chất lượng dữ liệu (chức danh): Trưởng khối Tài chính (chủ trì chỉ số doanh thu và thanh toán) phối hợp Trưởng khối Vận hành (dữ liệu chuyến đi).
- CDE trọng yếu và số quy tắc của mỗi CDE: `chuyen_di.gia_cuoc_vnd` (3 quy tắc: DQ-R01, DQ-R02, DQ-R10), `chuyen_di.trang_thai` (2 quy tắc: DQ-R03, DQ-R04), `chuyen_di.tai_xe_id` (2 quy tắc: DQ-R05, DQ-R06), cùng các CDE bổ sung `chuyen_di.kenh` (DQ-R07), `thanh_toan.don_vi` (DQ-R08), `thanh_toan.so_tien` (DQ-R09), `chuyen_di.ghi_nhan_luc` (DQ-R11), `chuyen_di.chuyen_id` (DQ-R12) tại [quy-tac-cde.md](../chat-luong/quy-tac-cde.md).
- Mức sự cố 1/2/3 và SLA khoanh vùng: Mức 1 (chạm doanh thu, trả tiền tài xế, mô hình ML) SLA 24 giờ; Mức 2 (báo cáo nội bộ/nhóm dùng) SLA 72 giờ; Mức 3 (chưa chạm quyết định) SLA 240 giờ theo [sla.csv](../chat-luong/sla.csv).
- Quy tắc nào chặn pipeline, quy tắc nào chỉ cảnh báo, và vì sao: Chặn pipeline với lỗi chắc chắn làm hỏng phép cộng/lọc (`DQ-R02` giá âm, `DQ-R03` trạng thái sai, `DQ-R07` kênh sai, `DQ-R08` đơn vị khác `VND`); cách ly bản ghi thiếu khóa/giá (`DQ-R01`, `DQ-R05`, `DQ-R12`); chỉ cảnh báo với quy tắc cần nghiệp vụ đối chiếu hoặc theo dõi SLA (`DQ-R04`, `DQ-R06`, `DQ-R09`, `DQ-R10`, `DQ-R11`) để tránh báo động giả chặn nhầm dữ liệu hợp lệ.
- Lineage cột và thay đổi nguồn nguy hiểm nhất: Xem [lineage-cot.md](../chat-luong/lineage-cot.md). Thay đổi nguy hiểm nhất là đối tác đổi `thanh_toan.don_vi` sang `nghin_VND` (làm sai 1.000 lần `doanh_thu_theo_kenh.doanh_thu_vnd` dù kiểu `INTEGER` không đổi) và ứng dụng đổi chuỗi `trang_thai` làm rớt dòng ở `WHERE` và `CASE WHEN`.
- Hợp đồng với bên cung cấp: số ngày báo trước khi đổi kiểu hoặc đơn vị: Tối thiểu 14 ngày làm việc trước khi thay đổi, quy định tại [hop-dong-chat-luong.md](../chat-luong/hop-dong-chat-luong.md).
- Chi phí một lỗi theo quy tắc 1-10-100 (phòng ngừa, sửa, để lọt): Mức 1 (ngăn tại ingest) chặn `don_vi <> 'VND'` trước khi vào kho; Mức 10 (sửa trong pipeline) phát hiện ở scorecard sáng, xử lý sự cố `DQ-1` và chạy lại tổng hợp doanh thu tuần; Mức 100 (hậu quả) để lọt số liệu thiếu 1.000 lần của HK02 khiến Tài chính chốt sai sổ và Marketing chia lại ngân sách sai.
- Kết quả do trợ lý AI nháp được duyệt thế nào (skill caseco-dq-rule, caseco-dq-incident): Trợ lý chỉ nháp thẻ quy tắc (gắn `[đề xuất, cần owner duyệt]`) và nhật ký sự cố từ dữ kiện có thật; nhóm và Owner nghiệp vụ duyệt ngưỡng, xác nhận nguyên nhân gốc và lưu vào repo chính thức.
- Nhịp rà quy tắc và ngưỡng: Rà hằng tuần trên scorecard sau khi chạy pipeline thứ Hai, và rà lại định kỳ mỗi quý hoặc khi có thay đổi hợp đồng dữ liệu với đối tác.

## Bảo vệ dữ liệu cá nhân

Điền ở Ngày 6.

## Vòng đời và lưu giữ

Điền ở Ngày 8.
