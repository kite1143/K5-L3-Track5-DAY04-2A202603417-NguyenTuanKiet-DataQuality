# Nhật ký sự cố chất lượng dữ liệu · Nhóm NTK

> Mỗi sự cố một mục, đánh mã DQ-1, DQ-2… theo thứ tự. Lab 4 cần ít nhất một mục cho lỗi nặng nhất của tuần 48.
> Skill 3 nháp, nhóm duyệt. Mỗi lần "vì sao" dẫn một dữ kiện trong danh sách, ví dụ "(D2)". Thiếu dữ kiện thì dừng và ghi **Cần hỏi thêm:**, không bịa.
> Nhánh xương cá chọn một trong: con người, quy trình, hệ thống, dữ liệu đầu vào, đo lường, môi trường.
> Owner là chức danh nghiệp vụ trong `references/owners.md`, không phải Data Engineering hay IT.
> Đổi dòng tiêu đề dưới đây thành `### DQ-1 · <tên ngắn của sự cố>` rồi điền.

### DQ-1 · Đơn vị nghin_VND từ đối tác HK02 làm sai lệch doanh thu 1.000 lần

| Trường | Giá trị |
|---|---|
| Quy tắc trượt | chưa có quy tắc |
| Phát hiện lúc, bởi | 2026-11-30 06:00 · Profiling tuần 48 bằng `caseco-dq-profile` (`thanh_toan_tuan48.csv`, `chuyen_di_tuan48.csv`) |
| Mức độ | 1 · Chạm trực tiếp các truy vấn doanh thu và đối soát tài chính, làm tính thiếu 1.000 lần giá trị 15 giao dịch của đối tác `HK02` |
| Owner | Trưởng khối Tài chính |
| SLA | 24 giờ (1 ngày làm việc) |
| Ảnh hưởng | Báo cáo doanh thu tuần, đối soát tài chính và ngân sách Marketing |
| Trạng thái | đang xử lý |

**Dữ kiện:** D1 Trong `thanh_toan_tuan48.csv` (trích 2026-11-30 06:00), có 15 dòng thuộc đối tác `HK02` ghi `don_vi = 'nghin_VND'` thay vì `'VND'` (vd. TT:10 CX48011 `so_tien=160`, TT:36 CX48040 `so_tien=46`, TT:133 CX48150 `so_tien=105`, TT:173 CX48192 `so_tien=26`, TT:205 CX48230 `so_tien=90`, TT:271 CX48306 `so_tien=107`). D2 Trong `chuyen_di_tuan48.csv`, 4 chuyến thuộc nhóm trên (`CX48150=105`, `CX48192=26`, `CX48230=90`, `CX48306=107`) có `gia_cuoc_vnd` trong khoảng `26–107` thay vì `26000–107000`. D3 Các truy vấn doanh thu và đối soát cộng trực tiếp `so_tien` và `gia_cuoc_vnd` theo giả định đơn vị `VND`, khiến 15 khoản thanh toán `HK02` bị tính thiếu 1.000 lần.

**5 lần vì sao**

1. Vì sao báo cáo doanh thu và đối soát tính thiếu 1.000 lần giá trị 15 khoản thanh toán `HK02`? Vì truy vấn cộng trực tiếp `so_tien` và `gia_cuoc_vnd` theo giả định `VND`, trong khi 15 dòng `HK02` ghi `don_vi = 'nghin_VND'` và 4 chuyến tương ứng ghi `gia_cuoc_vnd` 26–107 (D1, D2, D3).
2. Vì sao dữ liệu `don_vi = 'nghin_VND'` và `gia_cuoc_vnd` 26–107 vẫn lọt vào dữ liệu tuần 48? Vì hệ thống tiếp nhận và truy vấn chưa kiểm tra ràng buộc `don_vi = 'VND'` hay ngưỡng giá trị hợp lệ của `gia_cuoc_vnd` (D1, D2, D3).
3. Vì sao đối tác `HK02` gửi `don_vi = 'nghin_VND'` mà không có thông báo hoặc cơ chế hợp đồng dữ liệu chặn lại? Dừng tại đây vì thiếu dữ kiện về phía `HK02` và hợp đồng dữ liệu (không bịa dữ kiện).

**Nguyên nhân gốc:** Chưa xác định đầy đủ (mới thấy lỗ hổng kiểm soát đơn vị đầu vào; chưa rõ vì sao `HK02` đổi đơn vị không báo trước và tình trạng hợp đồng dữ liệu) · **Nhánh xương cá:** dữ liệu đầu vào

**Sửa ở nguồn:** Ký/thực thi hợp đồng dữ liệu với `HK02` bắt buộc đơn vị `VND` cho cả `thanh_toan.don_vi` và `chuyen_di.gia_cuoc_vnd`, đồng thời chặn/cách ly bản ghi khác `VND` ở pipeline tiếp nhận. · **Quy tắc mới:** Thêm quy tắc `thanh_toan.don_vi = 'VND'` (bắt buộc 100%, cách ly bản ghi sai) và quy tắc `chuyen_di.gia_cuoc_vnd >= 5000` (trên chuyến `hoan_thanh` không có `ma_khuyen_mai`). · **Cần hỏi thêm:** Cần hỏi: Vì sao `HK02` đổi sang gửi `nghin_VND` mà không báo trước? · hỏi ai: Quản lý đối tác / Vận hành phụ trách `HK02`. Cần hỏi: Đã có hợp đồng dữ liệu với `HK02` chưa và vì sao pipeline ingest không chặn `don_vi != 'VND'`? · hỏi ai: Data Engineering (custodian) và Chuyên viên dữ liệu Tài chính (steward).
