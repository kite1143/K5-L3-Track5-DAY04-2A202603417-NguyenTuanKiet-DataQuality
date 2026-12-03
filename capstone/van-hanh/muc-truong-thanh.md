# Mức trưởng thành governance của CaseCo · Nhóm NTK

> Chép điểm nhóm đã chấm ở Ngày 2 rồi cập nhật dòng **Chất lượng dữ liệu** theo [handout 10](../../docs/handouts/10-lineage-va-quy-tac-sql.md). Điểm 1–5. Mọi điểm từ 2 trở lên phải có bằng chứng là **đường dẫn tới một file trong repo** ("cho tôi xem"). Ngày 4 kiểm bằng chứng của dòng Chất lượng dữ liệu trong repo này (mốc --ngay-5); các dòng khác ghi đường dẫn ở repo Ngày 2 hoặc Ngày 3.

| Chiều | Điểm (1–5) | Bằng chứng (đường dẫn file) | Bước tiếp theo |
|---|---|---|---|
| Vai trò | 2 | `capstone/skills/caseco-dq-rule/references/owners.md` | Hoàn thiện RACI đầy đủ toàn tổ chức ở Ngày 12 |
| Cơ quan và quyết định | 2 | `capstone/van-hanh/charter-v0.md` | Chốt quy trình phê duyệt thay đổi liên phòng ban ở Ngày 12 |
| Chính sách và tiêu chuẩn | 2 | `capstone/chat-luong/hop-dong-chat-luong.md` | Chuẩn hóa điều khoản phạt vi phạm hợp đồng ở Ngày 12 |
| Metadata và glossary | 2 | `capstone/chat-luong/lineage-cot.md` | Đồng bộ danh mục CDE và glossary đầy đủ từ Ngày 3 |
| Chất lượng dữ liệu | 3 | `capstone/chat-luong/dq_rules.sql`, `capstone/chat-luong/sla.csv` | Tự động hóa chạy 12 quy tắc SQL hằng ngày lúc 06:00 và theo dõi scorecard qua nhiều tuần |
| Bảo vệ dữ liệu cá nhân | 1 | `capstone/van-hanh/charter-v0.md` | Bổ sung đánh giá và phân loại PII ở Ngày 6 |

Chiều nhóm muốn nâng trước khi hết khóa, và vì sao: **Chất lượng dữ liệu** (lên mức 4) vì CaseCo đang dùng dữ liệu tuần trực tiếp cho đối soát doanh thu, trả tiền tài xế và mô hình ML; tự động hóa kiểm tra theo hợp đồng dữ liệu giúp chặn lỗi ngay tại nguồn thay vì sửa hậu quả theo quy tắc 1-10-100.
