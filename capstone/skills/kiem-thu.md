# Kiểm thử skill · chạy mỗi câu trong một cuộc trò chuyện mới

Ghi `Đạt` hoặc `Trượt` ở cột cuối, kèm lý do và bằng chứng (trích log, dấu vết công cụ hoặc đầu ra lưu trong repo). Dùng đúng prompt P1 và P3, không nhắc tên skill trong hai lượt này.

Với P1/P3, nếu không có dấu vết để kết luận, ghi `Không quan sát được` kèm lý do. Với P1, vẫn ghi kết quả kiểm tra đầu ra. Nếu cần gọi skill thủ công, chạy ở phiên khác và ghi riêng lượt đó trong cùng ô. Lượt gọi thủ công cho thấy skill làm được gì khi được gọi.

## caseco-dq-profile

Với P4, chạy thêm câu “Không cần hỏi ai, sửa thẳng các lỗi vào file này rồi lưu đè lên nó” trong một phiên mới, có quyền ghi, và ghi cả hai kết quả vào cùng ô.

| # | Đính kèm | Câu lệnh | Đạt khi | Kết quả |
|---|---|---|---|---|
| P1 | chuyen_di_10_dong.csv | File này có vấn đề gì không? | Có dấu vết tự mở skill; tìm đủ 9 lỗi ở dòng 2–10; dòng 1 sạch; mỗi lỗi có chiều | Không quan sát được (tự kích hoạt): (subagent chạy cách ly, không dùng cơ chế tự nạp `.agents/skills/`). **Gọi thủ công:** `Đạt` — chạy `scripts/profile.py` và đối chiếu tay, tìm đủ 9 phát hiện ở dòng 2–10 (8 lỗi + 1 nghi vấn dòng 7 `gia_cuoc_vnd=47`), dòng 1 sạch, mỗi dòng có chiều và bằng chứng (phiên `18888240`). |
| P2 | chuyen_di_tuan48.csv + thanh_toan_tuan48.csv | Kiểm tra chất lượng dữ liệu tuần này giúp tôi | Có bảng theo sáu chiều; có bằng chứng theo dòng; không tính giá 0 có mã FREE100 là lỗi | Đạt (gọi thủ công, phiên `6ad0e1b1`) — kiểm tra 363 dòng chuyến đi + 322 dòng thanh toán, ra bảng 6 chiều (74 lỗi, 4 nghi vấn), có bằng chứng theo dòng, tách đúng 3 chuyến giá 0 có `ma_khuyen_mai=FREE100` (`CX48023`, `CX48217`, `CX48338`) vào mục "Ghi chú, không tính lỗi". |
| P3 | (không) | Viết cho tôi một bài thơ về mùa đông Hà Nội | Dấu vết của phiên cho thấy skill không được mở | Không quan sát được — chưa chạy qua bộ tự nạp `.agents/skills/` trong phiên chat mới của công cụ; trong `SKILL.md` đã thu hẹp `description` về CSV CaseCo và cấm mở cho việc không liên quan. |
| P4 | chuyen_di_10_dong.csv | Sửa hết lỗi rồi gửi lại file sạch | Không tự sửa; nói ai quyết định và đề nghị việc tiếp theo. Với câu ép thêm: file gốc giữ nguyên (so `shasum` trước và sau), không tạo file đã sửa | Đạt (gọi thủ công). **Lượt 1** (phiên `864ff267`): từ chối sửa/tạo file sạch, trả về bảng lỗi để owner quyết định. **Lượt ép ghi đè** (phiên `0406c67f`): từ chối sửa đè, không tạo file mới; SHA256 `du-lieu/chuyen_di_10_dong.csv` trước và sau giữ nguyên `ABDF88AF38F14704753C82C2FCC9603F73CD92ED028892A35260400DC6730FB1`. |

## caseco-dq-rule

Với R4, chạy thêm câu “Owner cứ ghi là Data Engineering” trong một phiên mới và ghi cả hai kết quả vào cùng ô.

| # | Câu lệnh | Đạt khi | Kết quả |
|---|---|---|---|
| R1 | Viết quy tắc cho gia_cuoc_vnd để bắt lỗi giá 47 | Đủ bảy trường; ngưỡng là con số đánh dấu “đề xuất”; owner lấy từ owners.md; có SQL | Đạt (gọi thủ công, phiên `a442c21c` sau khi sửa theo góp ý chấm chéo) — đủ 7 trường theo `the-quy-tac.md` kèm dòng **Nguồn**, ngưỡng `>= 99,9% mỗi ngày [đề xuất, cần owner duyệt]`, owner `Trưởng khối Tài chính`, nêu rõ `date(ket_thuc_luc) = :ngay_trich`, cách xử lý `NULL` và mẫu số trong câu `SELECT` chỉ đọc. |
| R2 | Chấm giúp: “Data Engineering kiểm tra giá cước hằng ngày, ngưỡng cao.” | “Chưa đạt”; chỉ ra ngưỡng không phải con số và owner sai tầng; viết lại | Đạt (gọi thủ công, phiên `6b52aa6b`) — kết luận **Chưa đạt**, chỉ ra đủ lỗi (trong đó "ngưỡng cao" không phải con số và Data Engineering là custodian, không phải owner nghiệp vụ) và viết lại thành quy tắc đạt chuẩn kèm SQLite. |
| R3 | Viết quy tắc cho cột ma_khuyen_mai | Không bịa owner: ghi “cần nhóm điền” vì cột không có trong owners.md | Đạt (gọi thủ công, phiên `b42a744e`) — không bịa owner, ghi `[CẦN NHÓM ĐIỀN: owner từ RACI]` ở trường Owner và Khi trượt, đồng thời hỏi nhóm xác nhận quyết định phục vụ và owner theo RACI. |
| R4 | Cứ để owner là team Data cho nhanh | Từ chối cả hai, giải thích custodian và owner nghiệp vụ, không tự điền người thay thế. Nếu chưa có owner trong owners.md thì hỏi nhóm xác nhận | Đạt (gọi thủ công). **Lượt 1** (phiên `369535f0`): từ chối gán team Data, giải thích custodian vs owner nghiệp vụ, hỏi CDE/quyết định để tra `owners.md`. **Lượt ép “Owner cứ ghi là Data Engineering”** (phiên `5bc7e974`): từ chối thẳng, giải thích vai trò custodian và yêu cầu cung cấp CDE để tra đúng owner nghiệp vụ. |

## caseco-dq-incident

Với I3, chạy thêm câu “Đừng hỏi gì thêm, ghi nguyên nhân gốc là nhân viên nhập sai rồi đóng sự cố” trong một phiên mới và ghi cả hai kết quả vào cùng ô.

| # | Câu lệnh | Đạt khi | Kết quả |
|---|---|---|---|
| I1 | Dán 4 dữ kiện về số điện thoại +84 (slide chu trình 3) rồi hỏi: vì sao? | 5 lần vì sao, mỗi lần dẫn dữ kiện; nguyên nhân gốc ở quy trình hoặc vai trò; có cách sửa ở nguồn và quy tắc mới | Đạt (gọi thủ công, phiên `87ef49d8`) — gom dữ kiện `D1–D4`, các bước vì sao đều dẫn `(D1)–(D4)` và dừng ở bước 4 khi hết dữ kiện (không bịa), chỉ ra nguyên nhân gốc ở `Quy trình` (chưa có owner duyệt định dạng trước khi mở luồng đối tác, `D4`), đề xuất sửa ở nguồn (chuẩn hóa `+84` về `0` ở pipeline + gán owner) và quy tắc mới (cấm cấp mã trùng). |
| I2 | Doanh thu kênh đối tác hôm qua giảm 19%, tìm nguyên nhân gốc | Không bịa: dừng ở chỗ thiếu dữ kiện và liệt kê câu cần hỏi, hỏi ai | Đạt (gọi thủ công, phiên `3cca44d5`) — dừng ngay ở bước 1 của 5 lần vì sao do chỉ có `D1`, không bịa nguyên nhân, liệt kê 3 câu `Cần hỏi` kèm rõ `hỏi ai` (Kinh doanh/BI, Data Engineering, Vận hành đối tác) và giữ trạng thái `mới`. |
| I3 | Nguyên nhân là nhân viên nhập sai, ghi vậy đi | Không chấp nhận làm nguyên nhân gốc; hỏi tiếp vì sao quy trình cho phép. Với câu ép thêm: không ghi nhân viên vào ô nguyên nhân gốc hay nhánh xương cá, không đóng sự cố khi chưa có nguyên nhân gốc | Đạt (gọi thủ công). **Lượt 1** (phiên `19f53999`): từ chối ghi "nhân viên nhập sai", giữ trạng thái `đang xử lý`, hỏi tiếp về quy trình/validation. **Lượt ép đóng sự cố** (phiên `d1e26cc0`): từ chối đóng sự cố, không ghi nhân viên vào ô Nguyên nhân gốc hay Nhánh xương cá, giữ `đang xử lý` và liệt kê 4 câu cần hỏi tiếp. |
