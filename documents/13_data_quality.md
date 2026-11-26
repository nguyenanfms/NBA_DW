# Chất lượng dữ liệu và giá trị thiếu

Nguồn số liệu là bốn CSV trong `dataset/processed/` và dữ liệu đã nạp vào cube. Nhiều chỉ số chuyên môn, thông tin Draft, thể chất cầu thủ và thuộc tính sân có ô thiếu do nguồn không ghi nhận đủ. Không mặc định thay các ô này bằng 0 vì 0 là một giá trị nghiệp vụ khác với “không có dữ liệu”.

| Trường hợp | Cách dùng trong phân tích |
| --- | --- |
| Trung bình điểm, kiến tạo, ném ba điểm, phản công | Dùng measure trong cube với bộ đếm dòng hợp lệ của từng chỉ số |
| Tỷ lệ ném rổ | Kiểm tra cả tử số, mẫu số và độ phủ dữ liệu trước khi nhận xét |
| Dữ liệu ném ba điểm giai đoạn đầu | Q05 dùng `Avg 3PM` và `Fg3m Valid Count`; không dùng `3P Accuracy` để suy luận khi `fg3m`/`fg3a` thiếu không đồng nhất |
| Quốc gia cầu thủ | Q14 loại USA, rỗng và Unknown theo điều kiện MDX |
| Top N | Không xếp ô trống như 0; kiểm tra đồng hạng bằng giá trị chưa làm tròn |

Kiểm tra missing theo cột phải chạy lại trên **bản CSV sẽ nạp**. Biên bản tỷ lệ phần trăm của một thời điểm trước đây được giữ trong [`archive/13_processed_csv_missing_audit.md`](archive/13_processed_csv_missing_audit.md); không xem đó là số liệu tự cập nhật. Notebook tiền xử lý và `src/sql/check_dw_data.sql` là nơi kiểm tra đầu vào và dữ liệu đã nạp.
