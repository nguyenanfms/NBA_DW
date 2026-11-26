# Dimension, bridge và hierarchy

Định nghĩa vật lý theo [`src/sql/create_dw_tables.sql`](../src/sql/create_dw_tables.sql); các hierarchy hiển thị theo project [`nba_datawarehouse_ssas/`](../nba_datawarehouse_ssas/).

| Bảng | Khóa | Thuộc tính chính | Vai trò phân tích |
| --- | --- | --- | --- |
| `dim_date` | `date_key` | `full_date`, `year_number`, `quarter_number`, `month_number`, `month_name`, `day_of_week_name`, `is_weekend` | Năm → quý → tháng → ngày |
| `dim_season` | `season_id` | `season_display`, `season_type`, `era_name` | Mùa, loại mùa, kỷ nguyên |
| `dim_team` | `team_id` | `full_name`, `abbreviation`, `city`, `state`, `conference`, `division` | Conference → Division → State → Team Id |
| `dim_arena` | `arena_key` | `team_id`, `arena_name`, `arena_capacity`, `city`, `owner`, `head_coach` | Danh mục sân |
| `dim_player` | `player_id` | `full_name`, `is_active`, `position`, `height`, `weight`, `country`, `birthdate`, `draft_round_num`, `draft_overall_pick`, `from_year`, `to_year` | Cầu thủ và quốc gia |

## Vai trò của đội và đối thủ

Fact có `team_id` và `opponent_id`, cùng tham chiếu `dim_team`. Trong cube, `Dim Team` là đội đang xét; `Opponent` là đội đối thủ. Q10 và Q15 phải lọc hai vai trò độc lập.

## Bảng cầu nối `player_game`

Bridge lưu `game_id`, `player_id`, `team_id`; khóa chính trong DDL là `(game_id, player_id)`. Nó không phải Fact chứa chỉ số thi đấu cá nhân. Q14 dùng quan hệ cầu nối trong cube để tìm các lượt đội–trận có cầu thủ quốc tế được ghi nhận và đếm cầu thủ khác nhau.

## Lưu ý về phân cấp địa lý

`State` là thuộc tính địa điểm trong danh mục đội hiện có, có thể là bang hoặc tỉnh. Hierarchy này phục vụ thao tác drill-down của Q03; nó không chứng minh địa điểm hoặc phân khu đúng với từng trận lịch sử. Sân trong `dim_arena` cũng được hiểu theo danh mục đang lưu.
