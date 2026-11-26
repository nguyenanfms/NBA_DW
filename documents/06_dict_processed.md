# Bốn CSV sau tiền xử lý

Các số dòng/cột dưới đây được đọc từ tệp **đang có trong `dataset/processed/`**. Khi chạy lại notebook, hãy cập nhật bằng phép đếm mới trước khi đưa vào báo cáo.

| Tệp | Dòng | Cột | Dùng để nạp |
| --- | ---: | ---: | --- |
| `teams_merged.csv` | 30 | 11 | Đội và sân |
| `players_merged.csv` | 4.831 | 23 | Cầu thủ |
| `games_merged.csv` | 63.703 | 30 | Ngày, mùa và Fact đội–trận |
| `player_game.csv` | 616.542 | 3 | Bảng cầu nối cầu thủ–trận–đội |

## `teams_merged.csv`

`team_id`, `full_name`, `abbreviation`, `city`, `state`, `year_founded`, `arena`, `arena_capacity`, `owner`, `general_manager`, `head_coach`.

`conference` và `division` được bổ sung cho `dim_team` trong quá trình nạp/cập nhật danh mục; hai cột này **không nằm trong CSV đã gộp**. Các thông tin sân và quản lý là thuộc tính danh mục đội hiện có.

## `players_merged.csv`

`player_id`, `full_name`, `is_active`, `birthdate`, `school`, `country`, `height`, `weight`, `season_exp`, `jersey`, `position`, `from_year`, `to_year`, `draft_season`, `draft_round_num`, `draft_round_pick`, `draft_overall_pick`, `draft_college_or_org`, `draft_org_type`, `height_w_shoes`, `wingspan`, `max_vertical_leap`, `bench_press`.

`dim_player` chỉ nạp các cột cần cho cube; nhiều trường Draft và thể chất không được đưa vào kho hiện tại.

## `games_merged.csv`

Khóa/ngữ cảnh: `game_id`, `game_date`, `season_id`, `season_type`, `team_id_home`, `team_id_away`.

Mỗi phía nhà/khách có `wl`, `pts`, `plus_minus`, `fgm`, `fga`, `fg3m`, `fg3a`, `reb`, `ast`, `tov`, `pts_paint`, `pts_fb` với hậu tố `_home` hoặc `_away`. SSIS chuyển hai phía này thành hai dòng `fact_team_game`.

## `player_game.csv`

Ba cột `game_id`, `player_id`, `team_id` ghi sự hiện diện của một cầu thủ cho một đội trong trận. Không có cột số điểm hoặc kiến tạo cá nhân trong tệp này.

Ô thiếu và mẫu số hợp lệ được giải thích tại [13_data_quality.md](13_data_quality.md). DDL đích là [`src/sql/create_dw_tables.sql`](../src/sql/create_dw_tables.sql).
