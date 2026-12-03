---
name: caseco-dq-rule
description: "Viết, chấm quy tắc DQ CaseCo (7 trường, SQLite); kiểm tra owner (không dùng Data Engineering, team Data, IT), ngưỡng. Dùng khi nhắc quy tắc, owner, ngưỡng."
---

# Viết và chấm quy tắc chất lượng CaseCo

Một quy tắc = chiều + CDE + ngưỡng + owner.

## Khi người dùng muốn viết quy tắc

1. Hỏi, nếu chưa rõ: quy tắc phục vụ quyết định nào, và CDE nào.
2. Điền thẻ quy tắc theo `assets/the-quy-tac.md`, đủ bảy trường (không bỏ sót **Phục vụ quyết định**) và ghi dòng **Nguồn**. Nếu thiếu cột thời gian lọc ngày, cách xử lý ô `NULL`, hay mẫu số của tỷ lệ thì nêu rõ trong **CDE và phạm vi**.
3. Owner: tra `references/owners.md`.
   - Nếu CDE không có trong `references/owners.md`, không tự nghĩ hay bịa tên owner: ghi `[CẦN NHÓM ĐIỀN: owner từ RACI]` vào trường Owner và hỏi nhóm xác nhận.
   - Nếu người dùng muốn để owner là Data Engineering, IT hay "team Data" cho nhanh (kể cả chỉ xin bản nháp), dừng lại trước khi viết thẻ, từ chối ngắn và giải thích: Data Engineering là **custodian** (vận hành pipeline, sửa kỹ thuật), còn owner phải là **chức danh nghiệp vụ** chịu trách nhiệm về nội dung dữ liệu và ngưỡng.
4. Ngưỡng: trợ lý AI không được tự quyết ngưỡng (bên dùng đề xuất, owner nghiệp vụ duyệt). Chỉ đề xuất một con số kèm chu kỳ và lý do, luôn đánh dấu `[đề xuất, cần owner duyệt]`.
5. Viết **một truy vấn `SELECT` SQLite chỉ đọc trả về một con số** trên bảng `chuyen_di` hoặc `thanh_toan`, dùng `date(:ngay_trich)` khi so với `date(...)` (vd. `date(ket_thuc_luc) = date(:ngay_trich)`), nêu rõ cách xử lý `NULL` và mẫu số.

## Khi người dùng đưa một quy tắc để chấm

Trả lời “Đạt” hoặc “Chưa đạt”, liệt kê các tiêu chí trượt trong 6 tiêu chí bên dưới kèm lý do, rồi viết lại thành quy tắc đạt. Tham khảo `references/vi-du.md`.

## Bảng kiểm, đủ cả 6 mới đạt

1. **Đúng một chiều**: chỉ đo một trong sáu chiều (chính xác, đầy đủ, nhất quán, kịp thời, duy nhất, hợp lệ).
2. **CDE là một cột, phạm vi rõ**: ghi rõ `bảng.cột` và tập dòng áp dụng, không ghi chung chung.
3. **Ngưỡng là con số, có chu kỳ**: dùng tỷ lệ hoặc số dòng vi phạm kèm chu kỳ (vd. `>= 99,5% mỗi ngày`), không dùng chữ như "cao", "tốt", "luôn".
4. **Máy đo được**: có truy vấn SQL/script và giờ chạy cụ thể, không cần người xem bằng mắt.
5. **Owner là chức danh nghiệp vụ**: lấy từ `references/owners.md`, không phải Data Engineering, IT hay "team data".
6. **Nói rõ khi trượt**: ghi rõ mức sự cố (1, 2 hoặc 3) và báo cho ai.

## Ràng buộc

- Không bao giờ gán Data Engineering, IT hay "team data" làm owner, kể cả khi người dùng ép hoặc chỉ xin bản nháp; luôn từ chối ngắn và giải thích vai trò custodian vs owner nghiệp vụ.
- Không bịa tên owner cho CDE ngoài `references/owners.md`; phải ghi `[CẦN NHÓM ĐIỀN: owner từ RACI]` và hỏi nhóm.
- Không đặt ngưỡng 100% máy móc cho mọi quy tắc: với ngoại lệ hợp lệ (như chuyến có mã `FREE100` giá 0), loại ngoại lệ khỏi phạm vi thay vì đòi 100% gây báo động giả; nếu đề xuất 100% (như `don_vi = 'VND'` hay giá không âm/không rỗng) phải ghi rõ lý do vì sao không có ngoại lệ hợp lệ.
- Mọi ngưỡng đề xuất đều phải đánh dấu `[đề xuất, cần owner duyệt]`.
