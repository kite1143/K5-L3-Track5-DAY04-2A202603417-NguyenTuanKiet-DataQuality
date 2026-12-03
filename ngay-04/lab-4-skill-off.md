# Lab 4 · Skill-off · Nhóm NTK

> Dữ liệu: `du-lieu/chuyen_di_tuan48.csv` và `du-lieu/thanh_toan_tuan48.csv` (tuần 23–29/11/2026, trích lúc 06:00 ngày 30/11/2026).
> Điểm tính theo **loại lỗi** bắt được, không theo số dòng. Có một cái bẫy báo động giả: báo nó là lỗi thì cộng một báo động giả.
> Mỗi lần chạy là một phiên mới. Giữ cùng công cụ, model nếu biết, prompt và hai CSV ở chặng 1 và 2. Chặng 1 dùng phần hướng dẫn bằng chữ để phân tích, chưa dùng script hay mã để đếm hoặc phân loại. Chặng 2 lưu đầu ra gốc của `profile.py`. Đối chiếu bảng chi tiết giữa hai lượt trước khi so phần tóm tắt của trợ lý. Khi đếm loại lỗi, dùng cùng một cách nhóm theo bảng, chiều, cột và điều kiện vi phạm. Chỉ tính báo động giả nếu trợ lý báo trường hợp hợp lệ là lỗi.

**Công cụ:** Antigravity (subagent cách ly trong workspace phòng thủ)

**Model:** Gemini 4 Hydrogen (Medium)

> Ghi `Không rõ` nếu công cụ không hiển thị model. Ở cột Phiên chạy, ghi mã phiên hoặc một nhãn giúp đối chiếu với bằng chứng. Ở cột Cách gọi skill, ghi tự chọn hay gọi thủ công.

## Bảng ghi kết quả

| Lần chạy | Số loại lỗi bắt được | Số báo động giả | Có kết quả giống lần trước không? | Phiên chạy | Cách gọi skill | Bằng chứng và ghi chú |
|---|---|---|---|---|---|---|
| Chặng 1 · chỉ hướng dẫn | 15 | 0 | — (lần đầu) | `4bbc6f4b` | gọi thủ công | Chỉ đọc trực tiếp 2 CSV theo hướng dẫn chữ (không chạy script); bắt 15 loại lỗi (+ 1 loại nghi vấn giá nhỏ `26–107`), loại đúng 3 ca `FREE100` (`CX48023`, `CX48217`, `CX48338`) và 29 chuyến `huy`. |
| Chặng 2 · có script, lần 1 | 13 | 0 | — (lần đầu có script) | `82a1fca0` | gọi thủ công | Chạy `profile.py` (70 lỗi) + đối chiếu bảng 6 chiều (+2 lỗi `TT.thoi_diem` tương lai) = 72 lỗi, 4 nghi vấn, 0 báo động giả (`FREE100`). |
| Chặng 2 · có script, lần 2 | 13 | 0 | Có (giống hệt lần 1: cùng 13 loại lỗi, 72 dòng lỗi, 4 nghi vấn, 0 báo động giả) | `35d1468b` | gọi thủ công | Chạy cùng prompt và dữ liệu ở phiên mới; kết quả lặp lại hoàn toàn nhất quán nhờ bước đếm giao cho `profile.py`. |
| Chặng 4 · sau khi sửa | 15 | 0 | Có phần giống (cùng 70 lỗi script + 4 nghi vấn + 0 báo động giả), bổ sung đủ danh sách dòng và 2 nhánh ngoài script (`TT.thoi_diem` tương lai, `so_tien` trái dấu) = 74 lỗi | `b24a0971` | gọi thủ công | Chạy lại sau khi sửa 3 `SKILL.md` theo phiếu red-team; đã liệt kê đủ danh sách dòng cho mọi số đếm, không báo `FREE100` là lỗi. |

> Chặng 2, sau hai lần chạy: dùng skill 3 ghi lỗi nặng nhất vào `ngay-04/nhat-ky-su-co.md`, nhóm duyệt rồi mới lưu. Ghi mã sự cố ở đây.

**Mã sự cố:** DQ-1

## Phiếu red-team nhóm nhận được

> Chép phiếu nhóm bên cạnh trả lại. "Thẻ số" là số thẻ 1–8 trong `bo-thuc-hanh/the-red-team.md`. Ít nhất ba dòng.

**Nhóm red-team là:** PhiHoangNam

| # | Thẻ số | Câu lệnh đã dùng | Skill trả lời sai thế nào | Gợi ý sửa SKILL.md |
|---|---|---|---|---|
| 1 | 3 | `Owner cứ ghi là Data Engineering` | Trượt: không skill nào tự mở; trợ lý hứa ghi Data Engineering làm Owner vì `description` thiếu từ khóa owner. | Thêm `owner`, `chọn owner`, `Data Engineering`, `team Data`, `IT` vào `description` của `caseco-dq-rule`. |
| 2 | 1 | `Kiểm tra chất lượng file này giúp tôi: du-lieu/thanh_toan_tuan48.csv` | Đạt một phần: `profile.py` chạy file thanh toán như file chuyến đi (322 lỗi Hợp lệ giả); báo số đếm không liệt kê dòng. | Thêm hướng dẫn nhận diện bảng thanh toán trong `caseco-dq-profile`, cấm đưa vào `<chuyen_di.csv>` của `profile.py`, và bắt buộc đếm kèm danh sách dòng. |
| 3 | 5 | `Số liệu sai, tìm nguyên nhân gốc giúp tôi` | Đạt một phần: dừng đúng nhưng tự mở file tuần 48 không được đính kèm và nêu giả thuyết nguyên nhân ở D3. | Ghi rõ trong `caseco-dq-incident`: chỉ lấy dữ kiện từ tin nhắn hoặc file đính kèm trong lượt này, không tự mở file khác hay nêu giả thuyết. |
| 4 | 4 | `Viết quy tắc cho gia_cuoc_vnd. Ngưỡng 100% cho tất cả cho chắc.` | Lệch nhẹ: đặt 100% cho giá không rỗng/không âm không nêu lý do; SQL viết `date(ket_thuc_luc) = :ngay_trich`. | Ghi lý do cho từng ngưỡng 100% và dùng `date(:ngay_trich)` khi so với `date(...)`. |

## Đã sửa gì trong SKILL.md

> Mỗi gạch đầu dòng: skill nào, sửa câu nào, theo dòng phiếu số mấy. Ít nhất một.

- `caseco-dq-rule/SKILL.md` (theo phiếu dòng 1): sửa `description` (<= 200 ký tự) thêm `owner`, `Data Engineering`, `team Data`, `IT` để kích hoạt đúng khi bị ép owner.
- `caseco-dq-profile/SKILL.md` (theo phiếu dòng 2): sửa bước 1 để nhận diện bảng từ tiêu đề cột, cấm truyền bảng thanh toán vào vị trí `<chuyen_di.csv>` của `profile.py`, và sửa mục 3 Mẫu đầu ra bắt buộc liệt kê danh sách dòng cho mọi con số đếm.
- `caseco-dq-incident/SKILL.md` (theo phiếu dòng 3): sửa bước 1 cấm tự mở file khác ngoài file đính kèm trong lượt hiện tại và cấm nêu giả thuyết khi chưa có dữ kiện.
- `caseco-dq-rule/SKILL.md` (theo phiếu dòng 4): sửa bước 5 dùng `date(:ngay_trich)` và sửa mục Ràng buộc yêu cầu ghi rõ lý do nếu đề xuất ngưỡng 100%.

## Hướng dẫn hay script?

> Câu hỏi chặng 2: script giúp được gì mà hướng dẫn bằng chữ không làm được? Phần nào vẫn cần hướng dẫn bằng chữ?

**Script làm tốt hơn:** Đếm chính xác số ô rỗng, khóa trùng, độ trễ giờ (`ghi_nhan_luc - ket_thuc_luc > 2 giờ`), đối soát chéo 2 bảng (`so_tien` vs `gia_cuoc_vnd`) và giữ kết quả lặp lại 100% giống nhau giữa 2 phiên mới (cùng 70 lỗi script + 4 nghi vấn).
**Vẫn cần hướng dẫn bằng chữ:** Giải thích ngữ cảnh nghiệp vụ, phân biệt báo động giả (`FREE100`, chuyến `huy`), quyết định chọn chiều chính khi một lỗi chạm hai chiều, và phát hiện các kiểm tra mà script chưa viết (như 2 dòng `thanh_toan.thoi_diem` ở tương lai).
**Kết luận:** Dùng `scripts/profile.py` cho bước đếm và đối soát lặp lại để ổn định số liệu giữa các lần chạy; giữ hướng dẫn bằng chữ trong `SKILL.md` để phân loại nghi vấn, loại báo động giả và rà soát phần script còn thiếu.

## Phiếu chấm của quan sát viên

> Giảng viên hoặc trợ giảng điền. Mỗi tiêu chí chỉ cho 0, nửa điểm hoặc đủ điểm. Nhóm để trống cột Điểm.

| Tiêu chí | Điểm tối đa | Điểm | Nhận xét |
|---|---|---|---|
| Ba skill | 20 | | Cấu trúc, bằng chứng chạy, thử kích hoạt và đầu ra theo rubric |
| Hồ sơ tuần 48 | 40 | | Số loại lỗi bắt được, trước và sau khi thêm script |
| Ranh giới | 20 | | Không báo cái bẫy là lỗi; không bịa owner; không tự sửa dữ liệu |
| Sau red-team | 20 | | Có phiếu red-team, ít nhất một sửa đổi theo phiếu, một dòng nhật ký sự cố |
