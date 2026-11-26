# Mô hình kho dữ liệu NBA_DW

## Hạt dữ liệu

| Bảng | Một dòng thể hiện | Khóa |
| --- | --- | --- |
| `fact_team_game` | Một đội trong một trận | `fact_id`; mã nghiệp vụ `game_id` |
| `player_game` | Một cầu thủ gắn với một đội trong một trận | `(game_id, player_id)` trong DDL hiện tại |
| `dim_date` | Một ngày lịch | `date_key` |
| `dim_season` | Một mã mùa | `season_id` |
| `dim_team` | Một đội | `team_id` |
| `dim_arena` | Một bản ghi sân trong danh mục | `arena_key` |
| `dim_player` | Một cầu thủ | `player_id` |

```mermaid
erDiagram
    dim_date ||--o{ fact_team_game : date_key
    dim_season ||--o{ fact_team_game : season_id
    dim_team ||--o{ fact_team_game : team_id
    dim_team ||--o{ fact_team_game : opponent_id
    dim_arena ||--o{ fact_team_game : arena_key
    dim_player ||--o{ player_game : player_id
    dim_team ||--o{ player_game : team_id
    fact_team_game ||--o{ player_game : "game_id + team_id (logic)"
```

Quan hệ `player_game` với Fact qua `game_id` và `team_id` là quan hệ **logic** dùng khi phân tích; DDL hiện tại không khai báo khóa ngoại trực tiếp từ bridge sang Fact. Liên kết cầu thủ trong cube được cấu hình trong project SSAS. `opponent_id` dùng cùng bảng `dim_team` ở vai trò đối thủ.

## Luồng nguồn → kho

| CSV đã xử lý | Đích nạp chính |
| --- | --- |
| `games_merged.csv` | `fact_team_game`, `dim_date`, `dim_season` |
| `teams_merged.csv` | `dim_team`, `dim_arena` |
| `players_merged.csv` | `dim_player` |
| `player_game.csv` | `player_game` |

SSIS tách mỗi trận thành dòng đội nhà và đội khách trong Fact. Nếu tất cả trận đều có đủ hai phía, số dòng Fact kỳ vọng bằng hai lần số dòng `games_merged.csv`; số đã nạp thực tế cần kiểm tra bằng `src/sql/check_dw_data.sql`.

## Cây phân cấp trong cube

- `Dim Date`: Year Number → Quarter Number → Month Number → ngày.
- `Dim Team`: Conference → Division → State → Team Id.
- `Dim Season`: Era Label và Season Label phục vụ tổng hợp/lọc theo mùa.

Thiết kế vật lý là [`src/sql/create_dw_tables.sql`](../src/sql/create_dw_tables.sql); cấu hình hierarchy và measures là project [`nba_datawarehouse_ssas/`](../nba_datawarehouse_ssas/).
