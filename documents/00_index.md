# Tài liệu dự án NBA DW

Dự án dùng Python để chuẩn bị dữ liệu, SSIS để nạp kho `NBA_DW` trên SQL Server và SSAS Multidimensional để phân tích cube `NBA DW`. Nội dung bên dưới mô tả **thiết kế và bộ truy vấn đang dùng**. Các bản mô tả cũ và biên bản theo ngày nằm trong [`archive/`](archive/00_archive_index.md).

| Nội dung | Tài liệu |
| --- | --- |
| Phạm vi, công cụ và luồng dữ liệu | [01_overview.md](01_overview.md) |
| Mục tiêu phân tích và phạm vi 15 câu | [02_goals_and_mining.md](02_goals_and_mining.md) |
| Mô hình kho và quan hệ bảng | [03_star_schema.md](03_star_schema.md) |
| Fact và nguyên tắc tính chỉ số | [04_fact_detail.md](04_fact_detail.md) |
| Nguồn đầu vào notebook | [05_dict_raw.md](05_dict_raw.md) |
| Bốn CSV sau xử lý | [06_dict_processed.md](06_dict_processed.md) |
| Dimension, bridge và hierarchy | [07_dim_detail.md](07_dim_detail.md) |
| Đặc tả 15 truy vấn OLAP | [08_olap_queries.md](08_olap_queries.md) |
| Danh sách chỉ gồm 15 câu hỏi | [15_cau_hoi_truy_van_mdx.md](15_cau_hoi_truy_van_mdx.md) |
| Hướng dẫn quay SSAS, Excel và MDX | [12_video_manual_excel_mdx.md](12_video_manual_excel_mdx.md) · [HTML](12_video_manual_excel_mdx.html) |
| Quy tắc dữ liệu thiếu | [13_data_quality.md](13_data_quality.md) |

Mã đang dùng: [`src/notebooks/`](../src/notebooks/), [`src/sql/create_dw_tables.sql`](../src/sql/create_dw_tables.sql), project [`nba_datawarehouse_ssis/`](../nba_datawarehouse_ssis/), project [`nba_datawarehouse_ssas/`](../nba_datawarehouse_ssas/) và [`src/mdx/Q01.mdx`–`Q15.mdx`](../src/mdx/). Khi số dòng hoặc cấu hình server thay đổi, ưu tiên kiểm tra tệp dữ liệu và project thực tế trước khi đưa số liệu vào báo cáo.
