# Thứ tự mở câu MDX khi quay video

Kết nối SSMS với **Analysis Services**, chọn **New Query → MDX**. Mỗi tệp `Qxx.mdx` là một câu truy vấn độc lập: mở tệp, đọc phần câu hỏi bằng tiếng Việt ở đầu tệp, chạy lệnh và giữ màn hình đủ thấy mã cùng kết quả. Không chạy toàn bộ 15 tệp trong một cửa sổ.

| Thứ tự | Tệp | Nội dung giới thiệu ngắn |
|---|---|---|
| Thử | `Q00_test_cube.mdx` | Xác nhận cube NBA DW trả dữ liệu theo miền. |
| 1 | `Q01.mdx` | Trong các đội miền Tây thi đấu Regular Season năm lịch 2022, 5 đội nào có tỷ lệ thắng cao nhất? |
| 2 | `Q02.mdx` | Trong các tháng 1, 2 và 3 năm 2023, ba phân khu Pacific, Atlantic và Southeast có điểm trung bình và hiệu số điểm trung bình ra sao? |
| 3 | `Q03.mdx` | Ở miền Tây mùa 2022–23, số lượt đội–trận và tỷ lệ thắng thay đổi thế nào khi mở từ miền xuống phân khu rồi bang/tỉnh? |
| 4 | `Q04.mdx` | Trong Playoffs, 10 đội nào có số kiến tạo trung bình mỗi lượt đội–trận cao nhất? |
| 5 | `Q05.mdx` | Số quả ném ba điểm thành công trung bình trên các lượt đội–trận có dữ liệu thay đổi thế nào qua bốn kỷ nguyên NBA? |
| 6 | `Q06.mdx` | Trong năm lịch 2023, Lakers, Warriors, Celtics, Heat và Nuggets ghi trung bình bao nhiêu điểm cận rổ mỗi lượt đội–trận? |
| 7 | `Q07.mdx` | Trong Regular Season mùa 2022–23, ba đội nào có độ chính xác ném rổ cao nhất ở mỗi phân khu? |
| 8 | `Q08.mdx` | Ở các trận thuộc năm lịch 2018–2023, số lần mất bóng trung bình trong trận thắng và trận thua khác nhau thế nào theo mùa? |
| 9 | `Q09.mdx` | Mười trận có tổng điểm hai đội cao nhất là những trận nào và diễn ra ngày nào? |
| 10 | `Q10.mdx` | Trong Playoffs, Lakers đã thắng và thua bao nhiêu lượt đội–trận khi gặp Celtics? |
| 11 | `Q11.mdx` | Trong các năm lịch 2015–2023, 5 sân nào có điểm trung bình của đội chủ nhà cao nhất khi mỗi sân có ít nhất 50 lượt đội–trận sân nhà? |
| 12 | `Q12.mdx` | Từ năm lịch 2020, số trận và điểm trung bình thay đổi thế nào khi mở từng năm xuống các quý? |
| 13 | `Q13.mdx` | Trong mùa 2022–23, 10 đội nào có điểm phản công nhanh trung bình mỗi lượt đội–trận cao nhất? |
| 14 | `Q14.mdx` | Mười đội nào có nhiều cầu thủ quốc tế nhất, và tỷ lệ thắng của họ trong các lượt đội–trận có cầu thủ quốc tế ra sân là bao nhiêu? |
| 15 | `Q15.mdx` | Trong từng năm lịch 2018–2023, kết quả đối đầu khác miền theo hai hướng Đông–Tây và Tây–Đông khác nhau thế nào? |

Quay thêm các thao tác so sánh khi cần: `Q07_division.mdx` → `Q07_drilldown.mdx`, `Q08_pivot_rows.mdx` → `Q08_pivot_columns.mdx`. Với Q12, chạy `Q12.mdx` để hiện cấp năm và quý trong cùng kết quả.

Các lệnh dùng cube `[NBA DW]`. Nếu xuất hiện lỗi kết nối hoặc không có dữ liệu, kiểm tra server type = Analysis Services, đúng instance và cube đã Process; không sửa câu hỏi để khớp một cube khác.
