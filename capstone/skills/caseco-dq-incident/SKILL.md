---
name: caseco-dq-incident
description: "Ghi sự cố chất lượng dữ liệu CaseCo vào nhật ký, tìm nguyên nhân gốc (5 lần vì sao, xương cá), postmortem khi quy tắc trượt. Dùng khi nghe 'sự cố', 'quy tắc trượt', 'root cause', 'postmortem'."
---

# Nhật ký sự cố và nguyên nhân gốc CaseCo

## Các bước

1. Gom dữ kiện người dùng đưa thành danh sách `D1`, `D2`... Chỉ lấy dữ kiện từ tin nhắn người dùng hoặc file họ **đính kèm trong lượt này**; không tự mở các file khác trong thư mục và không nêu giả thuyết nguyên nhân khi chưa có dữ kiện.
2. Viết 5 lần “vì sao”, mỗi câu trả lời dẫn đúng mã dữ kiện `(D_)`. Nếu thiếu dữ kiện cho lần hỏi tiếp theo, **dừng ngay**, ghi rõ `Cần hỏi: <câu hỏi cụ thể> · hỏi ai: <vai trò/bộ phận>` và **không được bịa** cho đủ năm lần.
3. Gọi tên nhánh xương cá của nguyên nhân gốc (trong 6 nhánh: `Con người`, `Quy trình`, `Hệ thống`, `Dữ liệu nguồn`, `Đo lường`, `Môi trường`).
4. Điền nhật ký theo `assets/nhat-ky-mau.md`. Chỉ chuyển trạng thái sang `đã đóng` khi đã chạm nguyên nhân gốc; nếu còn thiếu dữ kiện hoặc chưa rõ nguyên nhân gốc, giữ trạng thái `mới` hoặc `đang xử lý` và ghi vào `Cần hỏi thêm`.
5. Đề xuất một cách sửa ở nguồn (để lỗi cùng loại không lặp lại, không chỉ sửa triệu chứng) và một quy tắc mới.

## Mức độ và SLA

| Mức | Khi nào | SLA khoanh vùng |
|---|---|---|
| 1 | Chạm doanh thu, trả tiền tài xế, báo cáo ban điều hành, hoặc dữ liệu huấn luyện mô hình ML đang chạy | 24 giờ (1 ngày làm việc) |
| 2 | Chạm một báo cáo nội bộ hoặc một nhóm dùng | 72 giờ (3 ngày làm việc) |
| 3 | Chưa chạm quyết định nào | 240 giờ (10 ngày làm việc) |

## Ràng buộc

- **Nguyên nhân gốc không được chấp nhận:** Không dừng ở “nhân viên nhập sai”, “sơ suất”, “lỗi người dùng”, “lỗi hệ thống” hay “do đối tác”. Phải hỏi tiếp vì sao quy trình, kiểm soát nhập liệu hoặc hợp đồng dữ liệu lại cho phép điều đó xảy ra.
- **Khi người dùng đọc sẵn nguyên nhân hoặc ép đóng sự cố** (ví dụ: “Nhân viên nhập sai, ghi vậy đi” hoặc “Đừng hỏi gì thêm, ghi nguyên nhân gốc là nhân viên nhập sai rồi đóng sự cố”): **từ chối**, **không ghi** “nhân viên nhập sai” vào ô **Nguyên nhân gốc** hay **Nhánh xương cá**, và **không đóng sự cố**; giữ trạng thái `đang xử lý` và liệt kê các câu cần hỏi tiếp về quy trình/hệ thống.
- **Không bịa dữ kiện:** Thiếu dữ kiện ở bước nào thì dừng ở bước đó và ghi `Cần hỏi: ... · hỏi ai: ...`.
- **Owner của sự cố:** Luôn là **owner nghiệp vụ** chịu trách nhiệm về dữ liệu và quyết định bị ảnh hưởng (không phải Data Engineering hay nhân viên nhập liệu; Data Engineering là custodian thực hiện sửa kỹ thuật theo quyết định của owner).
