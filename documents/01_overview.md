# Tổng quan dự án NBA DW

## Mục tiêu

Xây dựng kho dữ liệu và cube OLAP để phân tích kết quả thi đấu NBA theo thời gian, mùa giải, đội, địa điểm và cầu thủ. Bộ nộp hiện tại gồm **15 câu hỏi nghiệp vụ**, thực hiện cùng nội dung bằng SSAS Browser, Excel PivotTable kết nối cube và MDX.

## Công cụ và luồng xử lý

| Bước | Công cụ và đầu ra |
| --- | --- |
| Chuẩn bị dữ liệu | Notebook Python gộp các nguồn NBA thành 4 CSV trong `dataset/processed/` |
| Kho dữ liệu | SQL Server `NBA_DW`; DDL trong `src/sql/create_dw_tables.sql` |
| Nạp dữ liệu | Project SSIS `nba_datawarehouse_ssis/Package.dtsx` |
| Phân tích đa chiều | Project SSAS Multidimensional `nba_datawarehouse_ssas/`, cube `NBA DW` |
| Trình bày và đối chiếu | SSAS Browser, PivotTable kết nối cube, 15 file `src/mdx/Q01.mdx`–`Q15.mdx` |

`fact_team_game` có hạt dữ liệu **một đội trong một trận**. `player_game` ghi sự hiện diện của cầu thủ theo trận và đội. Vì vậy số lượt đội–trận, số trận không trùng và số cầu thủ là ba chỉ số khác nhau.

## Phạm vi hiện tại

- Dùng 5 dimension: ngày, mùa, đội, sân, cầu thủ; đội đối thủ là một vai trò khác của `dim_team`.
- Phân tích theo bốn thao tác OLAP: roll-up, drill-down, slice/dice và pivot; có Top N và các hàm MDX hỗ trợ.
- Conference, Division, State và sân lấy từ danh mục đội hiện có. Không suy luận rằng các thuộc tính này phản ánh đúng mọi thời điểm lịch sử.
- Không thay ô thiếu của các chỉ số thể thao bằng 0. Các trung bình và tỷ lệ cần dùng mẫu số phù hợp trong cube.

Danh sách câu hỏi chính nằm ở [15_cau_hoi_truy_van_mdx.md](15_cau_hoi_truy_van_mdx.md). Hướng dẫn thao tác và đối chiếu nằm ở [12_video_manual_excel_mdx.md](12_video_manual_excel_mdx.md).
