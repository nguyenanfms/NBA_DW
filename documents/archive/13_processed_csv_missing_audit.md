# Kiểm tra missing trong CSV sau xử lý

Nguồn: bốn tệp `.csv` hiện có trong `dataset/processed` (không tính `.bak`). Missing gồm ô trống, chuỗi toàn khoảng trắng và các giá trị mặc định pandas nhận là NA. Đây là trạng thái **trước khi chạy lại notebook**; cell mới sẽ điền 2 nhãn WL từ tỷ số.

| Tệp | Số dòng | Số cột | Cột còn missing | Tỷ lệ ô thiếu toàn tệp |
| --- | ---: | ---: | ---: | ---: |
| `teams_merged.csv` | 30 | 11 | 5 | 10.61% |
| `players_merged.csv` | 4,831 | 23 | 20 | 29.73% |
| `games_merged.csv` | 63,703 | 30 | 20 | 16.52% |
| `player_game.csv` | 616,542 | 3 | 0 | 0.00% |

## teams_merged.csv

| Cột | Số ô thiếu | Tỷ lệ dòng |
| --- | ---: | ---: |
| `arena_capacity` | 14 | 46.67% |
| `head_coach` | 6 | 20.00% |
| `arena` | 5 | 16.67% |
| `owner` | 5 | 16.67% |
| `general_manager` | 5 | 16.67% |

## players_merged.csv

| Cột | Số ô thiếu | Tỷ lệ dòng |
| --- | ---: | ---: |
| `bench_press` | 4,271 | 88.41% |
| `max_vertical_leap` | 4,157 | 86.05% |
| `height_w_shoes` | 4,096 | 84.79% |
| `wingspan` | 4,055 | 83.94% |
| `jersey` | 1,640 | 33.95% |
| `draft_college_or_org` | 1,428 | 29.56% |
| `draft_org_type` | 1,428 | 29.56% |
| `draft_round_num` | 1,426 | 29.52% |
| `draft_round_pick` | 1,426 | 29.52% |
| `draft_season` | 1,426 | 29.52% |
| `draft_overall_pick` | 1,426 | 29.52% |
| `weight` | 760 | 15.73% |
| `height` | 756 | 15.65% |
| `position` | 723 | 14.97% |
| `school` | 684 | 14.16% |
| `to_year` | 675 | 13.97% |
| `from_year` | 675 | 13.97% |
| `country` | 661 | 13.68% |
| `birthdate` | 660 | 13.66% |
| `season_exp` | 660 | 13.66% |

## games_merged.csv

| Cột | Số ô thiếu | Tỷ lệ dòng |
| --- | ---: | ---: |
| `pts_paint_away` | 35,515 | 55.75% |
| `pts_fb_away` | 35,515 | 55.75% |
| `pts_paint_home` | 35,515 | 55.75% |
| `pts_fb_home` | 35,515 | 55.75% |
| `tov_away` | 16,866 | 26.48% |
| `tov_home` | 16,865 | 26.47% |
| `fg3a_away` | 16,862 | 26.47% |
| `fg3a_home` | 16,862 | 26.47% |
| `ast_home` | 14,040 | 22.04% |
| `ast_away` | 14,036 | 22.03% |
| `reb_home` | 13,960 | 21.91% |
| `reb_away` | 13,956 | 21.91% |
| `fga_away` | 13,743 | 21.57% |
| `fga_home` | 13,742 | 21.57% |
| `fg3m_home` | 11,397 | 17.89% |
| `fg3m_away` | 11,397 | 17.89% |
| `fgm_away` | 4 | 0.006% |
| `fgm_home` | 3 | 0.005% |
| `wl_home` | 2 | 0.003% |
| `wl_away` | 2 | 0.003% |

## player_game.csv

Không có cột missing.

`0` là một giá trị dữ liệu, không được tính là missing. Chuỗi như `Unknown` chỉ được tính là missing nếu được lưu dưới dạng giá trị NA/trống theo quy tắc đọc trên.
