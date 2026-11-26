# Fact `fact_team_game`

## Ý nghĩa và nguồn

Mỗi dòng ghi chỉ số của **một đội trong một trận**. SSIS lấy một dòng trận trong `games_merged.csv` và tạo hai dòng Fact: đội nhà và đội khách. `fact_id` là khóa thay thế; `game_id` giữ mã trận để đối chiếu hai phía và liên hệ với `player_game`.

| Nhóm | Cột trong DDL | Vai trò |
| --- | --- | --- |
| Khóa | `fact_id`, `game_id`, `date_key`, `season_id`, `team_id`, `opponent_id`, `arena_key` | Định danh và nối dimension |
| Trạng thái | `is_home`, `is_win` | Nhà/khách, thắng/thua |
| Điểm | `pts`, `pts_opponent`, `plus_minus` | Điểm đội, điểm đối thủ, hiệu số |
| Ném rổ | `fgm`, `fga`, `fg3m`, `fg3a` | Số quả vào và số lần ném |
| Phối hợp | `reb`, `ast`, `tov` | Bắt bóng, kiến tạo, mất bóng |
| Chiến thuật | `pts_paint`, `pts_fast_break` | Điểm cận rổ, điểm phản công |
| Đếm dòng | `game_count` | Giá trị 1 cho mỗi lượt đội–trận |

Fact hiện có **22 cột** theo [`src/sql/create_dw_tables.sql`](../src/sql/create_dw_tables.sql). Các chỉ số chuyên môn có thể thiếu trong CSV nguồn; không diễn giải NULL thành 0.

## Nguyên tắc tính trong cube

| Câu hỏi | Measure / cách hiểu |
| --- | --- |
| Số lượt đội–trận | `Fact Team Game Count` |
| Số trận không trùng | `Unique Games` trên `game_id` |
| Số trận thắng | `Is Win` cộng cờ thắng |
| Tỷ lệ thắng | `Win Rate` = tổng thắng / tổng lượt đội–trận |
| Trung bình chỉ số có NULL | Tổng chỉ số / số dòng có dữ liệu hợp lệ của chính chỉ số đó |
| Độ chính xác FG | Tổng `fgm` / tổng `fga` trên phạm vi lọc |

Ở cấp Division, Era hay Year, cube tính lại tỷ lệ/trung bình từ dữ liệu nền; không cộng hoặc lấy trung bình đơn giản các kết quả cấp con. Tên measure và biểu thức chính xác được lưu trong [`NBA DW.cube`](../nba_datawarehouse_ssas/NBA%20DW.cube).
