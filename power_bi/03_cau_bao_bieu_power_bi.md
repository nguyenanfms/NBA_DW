# Ba câu báo biểu Power BI — NBA

Phạm vi chung: mùa 2022–23, loại mùa giải Regular Season. Đây là ba câu đã thống nhất trong cuộc trò chuyện; các file MDX của bài SSAS trước là bộ câu hỏi khác.

## Report 1 — Xếp hạng tỷ lệ thắng

**Câu hỏi:** Trong Regular Season mùa 2022–23, 10 đội nào có tỷ lệ thắng cao nhất?

- Nguồn cube: Dim Team.Full Name, Conference, Division; Dim Season.Season Label, Season Type; measure Win Rate.
- Import ở mức đội–mùa–loại mùa; không chọn Is Home, mã trận hoặc cầu thủ.
- Lọc Season Label = 2022-23, Season Type = Regular Season.
- Clustered bar chart: Y-axis = tên đội; X-axis = Win Rate; Top N = 10 theo Win Rate; sắp xếp giảm dần.
- Định dạng Win Rate là phần trăm. Khi mỗi đội chỉ có một dòng trong phạm vi lọc, Sum of Win Rate bằng giá trị của đội; không cộng tỷ lệ giữa nhiều mùa hay giữa nhà/khách.
- Slicer phân cấp Conference → Division, cho phép chọn nhiều mục. Xóa lựa chọn để xem toàn giải. Phân khu có ít hơn 10 đội thì hiển thị các đội hiện có; kiểm tra đồng hạng ở ngưỡng Top N.
- Có thể thêm bảng Team Details gồm tên đội, Conference, Division; cấu hình biểu đồ lọc bảng khi chọn một đội.
- Tiêu đề gợi ý: Top 10 NBA Teams by Win Rate (2022–23). Nếu dùng slicer, chú thích thứ hạng tính trong phạm vi đang chọn.
- File hiện có: report1.pbix.

## Report 2 — So sánh sân nhà và sân khách

**Câu hỏi:** Trong Regular Season mùa 2022–23, điểm trung bình sân nhà và sân khách của từng đội khác nhau như thế nào?

- Nguồn cube: Dim Team.Full Name, Conference, Division; Dim Season.Season Label, Season Type; dimension Fact Team Game.Is Home; measure Avg Points.
- Lọc Season Label = 2022-23, Season Type = Regular Season.
- Đổi nhãn Is Home: 0 = Away, 1 = Home. Giữ mức dữ liệu một dòng cho mỗi đội–mùa–loại mùa–nhà/khách.
- Clustered column chart: X-axis = đội, Y-axis = Avg Points, Legend = Home/Away. Có thể dùng Clustered bar chart để dễ đọc tên đội.
- Thêm slicer Conference → Division để giới hạn số đội; chọn một phân khu thuận tiện cho việc so sánh.
- Không dùng tổng Avg Points để tính điểm trung bình gộp nhiều đội, nhiều mùa hoặc cả nhà/khách. Khi cần gộp, dùng tổng Pts / tổng Fact Team Game Count.
- Tiêu đề gợi ý: Home vs Away Scoring by Team (2022–23).
- File hiện có: report2.pbix; cần kiểm tra và lưu tiến độ mới nhất trong Power BI.

## Report 3 — Grouping and Totals

**Câu hỏi:** Trong Regular Season mùa 2022–23, số lượt đội–trận, số trận thắng và tổng điểm được tổng hợp theo miền → phân khu → đội như thế nào?

- Nguồn cube: Dim Team.Conference, Division, Full Name; Dim Season.Season Label, Season Type; measures Fact Team Game Count, Is Win, Pts.
- Lọc Season Label = 2022-23, Season Type = Regular Season.
- Matrix: Rows = Conference → Division → Full Name; Values = Sum(Fact Team Game Count), Sum(Is Win), Sum(Pts).
- Bật tổng theo miền và phân khu (row subtotals), tổng toàn bộ (row grand total), mở các cấp để thấy đội bên trong từng nhóm.
- Nhãn hiển thị: Lượt đội–trận, Số thắng, Tổng điểm. Một trận có hai lượt đội–trận; không gọi tổng lượt đội–trận là số trận không trùng.
- Đây là report đáp ứng yêu cầu Grouping and Totals. Slicer phân cấp của report 1 không thay thế report này.
- Tiêu đề gợi ý: NBA Results by Conference and Division (2022–23).
- Chưa thấy file report3.pbix tại lần kiểm tra ngày 16/11/2026.

## Đối chiếu đề bài

- Power BI: tối thiểu 3 report, trong đó có 1 report Grouping and Totals. Ba câu trên đáp ứng về thiết kế nội dung khi thực hiện đầy đủ.
- Google Data Studio: cũng phải có tối thiểu 3 report và 1 report Grouping and Totals; có thể dùng lại ba câu này.
- Lưu nguồn report, dữ liệu, video thao tác, tài liệu Word và PDF các report theo các thư mục yêu cầu trong ảnh đề bài. Trang cuối Word có liên kết Google Drive; không ZIP các thư mục.
- Tên Word theo đề: MSSV1_MSSV2_BTA13_Report.docx.
- Hạn nộp theo ảnh đề: trước 23:55 Chủ nhật, 22/11/2026.

## Thứ tự quay lại report 1

Đây là kịch bản thực hiện lại, không phải bản ghi lịch sử thao tác đã xảy ra.

1. Tạo report mới hoặc bản sao phục vụ quay; giữ nguyên report1.pbix gốc.
2. Get Data → SQL Server Analysis Services database; server localhost\SSAS2022, database nba_datawarehouse_ssas, chế độ Import.
3. Chọn đúng trường của report 1; Transform Data.
4. Đổi tên cột; lọc mùa 2022-23 và Regular Season; kiểm tra một dòng mỗi đội; đổi Win Rate sang phần trăm; Close & Apply.
5. Tạo biểu đồ thanh ngang, kéo tên đội và Win Rate; áp dụng Top N = 10; sắp xếp giảm dần.
6. Chỉnh tiêu đề, màu thanh, nhãn phần trăm và kích thước biểu đồ.
7. Tạo slicer phân cấp miền → phân khu; bật chọn nhiều; minh họa toàn giải, một miền và một phân khu rồi trả về toàn giải.
8. Nếu trình bày bảng Team Details, thêm ba cột; tắt dòng tổng; cấu hình tương tác Filter và bấm thử một đội.
9. Lưu bản phục vụ quay dưới tên riêng, xuất PDF và kiểm tra kết quả. Ghi rõ video là thao tác thực hiện lại.
