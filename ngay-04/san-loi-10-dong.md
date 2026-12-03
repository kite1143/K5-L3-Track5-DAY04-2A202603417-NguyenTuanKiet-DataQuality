# Phiếu săn lỗi · 10 dòng · Chu trình 1 · Nhóm NTK

> File: `du-lieu/chuyen_di_10_dong.csv`. Làm theo cặp trong 8 phút, rồi đổi phiếu với cặp bên cạnh để chấm chéo.
> Mỗi dòng ghi đúng một trong ba chữ: **Lỗi** (chắc chắn sai theo một quy tắc đã biết), **Nghi vấn** (bất thường, cần nghiệp vụ xác nhận), **Sạch**.
> Dòng Lỗi hoặc Nghi vấn ghi một trong sáu chiều: Chính xác, Đầy đủ, Nhất quán, Kịp thời, Duy nhất, Hợp lệ. Bằng chứng là cột và giá trị cụ thể, không viết "trông lạ".
> Cột "Phe thấy đau nhất" ghi Marketing, Tài chính hoặc Data Science: lỗi này làm hỏng quyết định của ai.

| Dòng | Chuyến | Lỗi hay nghi vấn | Chiều | Bằng chứng | Phe thấy đau nhất |
|---|---|---|---|---|---|
| 1 | CX1001 | Sạch | — | Đủ cột; 08:02→08:31 hợp lý; `kenh=ung_dung` đúng danh sách; giá 64000; ghi nhận sau 1 phút | — |
| 2 | CX1002 | Lỗi | Đầy đủ | `gia_cuoc_vnd` rỗng dù `trang_thai=hoan_thanh` | Tài chính |
| 3 | CX1003 | Lỗi | Hợp lệ | `kenh="Doi tac"` ngoài danh sách `ung_dung`/`doi_tac`/`doanh_nghiep` | Marketing |
| 4 | CX1004 | Lỗi | Nhất quán | `ket_thuc_luc` 08:05 sớm hơn `dat_luc` 08:20 (thời lượng âm) | Data Science |
| 5 | CX1005 | Lỗi | Kịp thời | `ghi_nhan_luc=2026-11-25 10:15`, trễ 3 ngày so với `ket_thuc_luc` 2026-11-22 09:01 | Tài chính |
| 6 | CX1005 | Lỗi | Duy nhất | `chuyen_id` CX1005 xuất hiện 2 lần (dòng 5 và 6), cùng tài xế, giờ, giá 112000, chỉ khác `ghi_nhan_luc` | Tài chính |
| 7 | CX1007 | Nghi vấn | Chính xác | `gia_cuoc_vnd=47` là số dương nên hợp lệ, nhưng chuyến 22 phút thường 40.000–60.000; nhiều khả năng đúng là 47.000 | Tài chính |
| 8 | CX1008 | Lỗi | Duy nhất | `tai_xe_id="TX0023-B"` cùng một người với `TX0023` (dòng 2) nhưng có hai mã; phụ: sai định dạng `TX`+4 số (Hợp lệ) | Data Science |
| 9 | CX1009 | Lỗi | Hợp lệ | `ket_thuc_luc=2026-12-22 09:05` ở tương lai so với ngày trích 2026-11-30, và sau `ghi_nhan_luc` 2026-11-22 09:06; phụ: Nhất quán | Data Science |
| 10 | CX1010 | Lỗi | Hợp lệ | `gia_cuoc_vnd=-45000`, giá âm ngoài miền cho phép | Tài chính |

**Cặp chấm chéo là:** nhóm PhiHoangNam (hai bên đổi phiếu; nhóm mình chấm phiếu của họ). Kết quả: cả 10 dòng họ đều phát hiện đúng vị trí, không dòng nào sót hay báo nhầm. Chiều trùng với phiếu nhóm mình ở dòng 1, 2, 5, 6, 7 và 10. Chiều khác nhưng giải thích được: dòng 3 (họ ghi Nhất quán vì `Doi tac` khác `doi_tac`; nhóm mình ghi Hợp lệ vì ngoài danh sách), dòng 8 (Hợp lệ vì sai định dạng `TX`+4 số; nhóm mình ghi Duy nhất vì TX0023 và TX0023-B là một người, họ chưa nêu ý này), dòng 9 (Nhất quán vì `ket_thuc_luc` sau `ghi_nhan_luc`; nhóm mình ghi Hợp lệ vì ngày ở tương lai). Chiều chưa đạt: dòng 4 (họ ghi Hợp lệ, nhưng `ket_thuc_luc` sớm hơn `dat_luc` là hai cột mâu thuẫn nhau trong một dòng nên là Nhất quán). Khác về mức: dòng 5, 8, 10 họ ghi Nghi vấn còn nhóm mình ghi Lỗi (dòng 5 và 10 là giá trị vi phạm quy tắc chắc chắn; dòng 10 họ lưu ý đúng rằng có thể là hoàn tiền, nên cần hỏi Tài chính). Dòng 1 họ để dấu ba chấm ở cột Chiều và Phe nên thay bằng dấu gạch ngang. Ưu điểm: bằng chứng ghi đủ cột và giá trị, có tính độ trễ 3 ngày 1 giờ 14 phút.
**Một dòng hai cặp ghi khác nhau, và nhóm chốt thế nào:** Dòng 8 (CX1008, `tai_xe_id=TX0023-B`): nhóm PhiHoangNam ghi Nghi vấn · Hợp lệ, nhóm mình ghi Lỗi · Duy nhất. Chốt: Lỗi, chiều chính Duy nhất, chiều phụ Hợp lệ. Lý do: mã sai định dạng `TX`+4 số là vi phạm chắc chắn (không cần ai xác nhận), và TX0023 xuất hiện ở dòng 2 nên một tài xế có hai mã, đúng ví dụ Duy nhất của slide; chấp nhận cả hai chiều vì một lỗi có thể chạm hai chiều, miễn giải thích được.