# Nguồn dữ liệu đầu vào

Notebook [`nba_data_merging+preprocessing.ipynb`](../src/notebooks/nba_data_merging%2Bpreprocessing.ipynb) đọc các CSV gốc của bộ dữ liệu NBA, gộp và xuất bốn tệp trong `dataset/processed/`. Thư mục dữ liệu gốc không được lưu đầy đủ trong repo; danh sách dưới đây dựa trên **mã đọc file của notebook**, không phải cam kết mọi tệp gốc hiện có trong checkout.

| Đầu ra | Tệp CSV gốc được dùng | Khóa và xử lý chính |
| --- | --- | --- |
| `teams_merged.csv` | `team.csv`, `team_details.csv` | Ghép theo `team_id` |
| `players_merged.csv` | `player.csv`, `common_player_info.csv`, `draft_history.csv`, `draft_combine_stats.csv` | Ghép hồ sơ, thông tin Draft và thể chất theo cầu thủ |
| `games_merged.csv` | `game.csv`, `game_info.csv`, `game_summary.csv`, `other_stats.csv`, `line_score.csv` | Ghép trận và chỉ số đội nhà/khách theo mã trận |
| `player_game.csv` | `play_by_play.csv` | Rút liên kết cầu thủ–trận–đội, lọc khóa không hợp lệ và trùng lặp |

Notebook là nguồn xác định chính xác tên cột, thứ tự gộp và điều kiện lọc. Các file SQLite/DuckDB hoặc metadata đi kèm bộ dữ liệu gốc chỉ là dạng phát hành nguồn; pipeline hiện tại đọc CSV. Không dùng số dòng hoặc dung lượng ghi trong tài liệu lịch sử làm số liệu báo cáo nếu chưa kiểm tra tệp hiện có.

Từ điển của các tệp sau gộp nằm ở [06_dict_processed.md](06_dict_processed.md).
