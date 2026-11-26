# Mục tiêu và câu hỏi phân tích

## Mục tiêu nghiệp vụ

1. So sánh hiệu suất đội theo miền, phân khu, mùa và năm lịch.
2. Theo dõi chỉ số ghi điểm, kiến tạo, ném ba điểm, phản công và mất bóng.
3. Phân tích đối đầu đội–đối thủ, trận có tổng điểm cao và sân có điểm chủ nhà cao.
4. Quan sát sự hiện diện của cầu thủ quốc tế trong các lượt đội–trận được ghi nhận.

## Bộ truy vấn đang thực hiện

**15 câu hỏi chính** được cố định trong [danh sách câu hỏi](15_cau_hoi_truy_van_mdx.md) và từng file [`Q01.mdx`–`Q15.mdx`](../src/mdx/). Không dùng các ý tưởng phân tích cũ chưa có trong bộ này làm yêu cầu của báo cáo hiện tại.

| Đặc tính | Câu minh chứng | Ý nghĩa |
| --- | --- | --- |
| Slice và dice | Q01, Q02, Q04 | Giữ các điều kiện về mùa, năm, miền, phân khu hoặc tháng |
| Drill-down | Q03, Q07, Q12 | Mở cấp địa lý hoặc thời gian để xem chi tiết |
| Roll-up | Q05 | Tổng hợp chỉ số ném ba điểm theo kỷ nguyên |
| Pivot | Q08 | Chuyển trạng thái thắng/thua giữa hàng và cột |
| Hàm hỗ trợ | Q07, Q09, Q11, Q14 | Xếp hạng, lọc tập hợp, kiểm tra dữ liệu hợp lệ |

## Giới hạn diễn giải

- Một trận thường tạo hai lượt đội–trận; khi hỏi **số trận toàn giải**, dùng measure đếm `game_id` không trùng.
- Tỷ lệ thắng ở cấp tổng hợp được tính lại từ tổng thắng và tổng lượt đội–trận; không lấy trung bình các tỷ lệ cấp con.
- `Season Label = 2022-23` khác `Year Number = 2022`.
- Top N có thể khác tập phần tử tại ngưỡng khi đồng hạng; cần đối chiếu số chưa làm tròn.
- Các bảng mô tả mối liên hệ trong dữ liệu, không chứng minh quan hệ nhân quả hoặc địa lý lịch sử.
