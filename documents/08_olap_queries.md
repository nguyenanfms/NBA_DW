# Bộ truy vấn OLAP trên cube NBA DW

Tài liệu này tổng hợp **15 câu truy vấn phân tích đa chiều** được thiết kế bám sát mô hình Star Schema và bảng cầu nối `player_game` (gồm bảng Fact `fact_team_game`, bảng cầu nối `player_game`, và 5 bảng Dimension: `dim_date`, `dim_season`, `dim_team`, `dim_arena`, `dim_player`).
Các câu truy vấn bao phủ đầy đủ các thao tác phân tích OLAP: **Roll-up (cuộn gộp), Drill-down (khoan sâu), Slice & Dice (cắt lát), và Pivot (xoay chiều)** phục vụ trực tiếp cho mục tiêu đánh giá kết quả trận đấu, chiến thuật đội bóng và đóng góp của cầu thủ.


## Quy ước thực hiện trên kho đã chốt

- Giữ nguyên cấu trúc kho và gói SSIS. Dùng Season Label/Era Label và calculated measures đã có trong cube; không cần UPDATE dữ liệu nguồn.
- Mùa 2022–23 dùng `[Dim Season].[Season Label].&[2022-23]`; năm lịch dùng `[Dim Date].[Year Number]`. Hai bộ lọc có ý nghĩa khác nhau.
- Một dòng Fact là một đội trong một trận. Tỷ lệ thắng tính từ tổng thắng/tổng lượt đội–trận; số trận toàn giải dùng DISTINCT game_id. Các calculated measures trung bình dùng bộ đếm hợp lệ cho chỉ số có NULL; không thay dữ liệu thiếu bằng 0.
- Conference/Division và sân được hiểu theo danh mục đang lưu, không khẳng định đúng phân loại hoặc địa điểm lịch sử. Câu 9 bỏ yêu cầu sân lịch sử để thực hiện được bằng kho hiện tại.
- Câu 3 và 13 xét mọi loại mùa trong mùa 2022–23; câu 7 chỉ Regular Season. Câu 14 mô tả sự hiện diện trong các lượt ra sân được bảng cầu nối ghi nhận, không suy luận đóng góp cá nhân hay quan hệ nhân quả.

| Đặc tính OLAP | Câu minh chứng | Kết quả cần lưu |
| --- | --- | --- |
| Slice | 4 | Cố định Season Type = Playoffs |
| Dice | 2 | Chọn đồng thời phân khu, tháng và năm |
| Drill-down | 3, 7, 12 | Q03 mở Conference → Division → State; Q07 mở Division xuống Team; Q12 mở năm xuống quý |
| Roll-up | 5 | Tổng hợp chỉ số ném ba điểm theo Era Label |
| Pivot | 8 | Is Win ở Rows rồi chuyển sang Columns, giữ nguyên lọc và measure |

Top N, xếp hạng và role-playing dimension là kỹ thuật bổ sung, không thay cho minh chứng chuyển cấp hoặc xoay chiều. Các bước kéo thả và đối chiếu nằm trong [hướng dẫn quay hiện hành](12_video_manual_excel_mdx.md).

**Ngôn ngữ thực hiện: MDX trên cube `[NBA DW]`.** Mỗi câu có file riêng `src/mdx/Q01.mdx` đến `Q15.mdx`; mở SSMS → Analysis Services → database cube → New Query → MDX, chạy từng file. Các câu SQL trong `src/sql/olap_queries.sql` chỉ là đối chiếu trên kho quan hệ, không phải bộ nộp truy vấn OLAP. Không chạy file `.mdx` trong cửa sổ SQL Database Engine.

Tên đối tượng được đối chiếu với project SSAS trong repo. Kết quả trên server cần xác nhận bằng cách chạy từng câu trên cube đã process và so với Browser/Excel.

---

### Q01. Trong các đội miền Tây thi đấu Regular Season năm lịch 2022, 5 đội nào có tỷ lệ thắng cao nhất?
* **Mục tiêu nghiệp vụ:** Xếp hạng phong độ các đội miền Tây trên các trận Regular Season thuộc năm lịch 2022. Phạm vi có thể gồm hai mùa thi đấu, không được diễn giải thành bảng hạt giống của một mùa.
* **Thao tác OLAP:** *Slice* (`conference = 'Western Conference'`, `season_type = 'Regular Season'`), *Dice* (`year_number = 2022`), *Roll-up* theo đội bóng, *Order By* tỷ lệ thắng.
* **Truy vấn MDX:**
```mdx
SELECT
  {[Measures].[Fact Team Game Count], [Measures].[Is Win], [Measures].[Win Rate]} ON COLUMNS,
  NON EMPTY TopCount(
    NonEmpty([Dim Team].[Full Name].[Full Name].Members, [Measures].[Fact Team Game Count]),
    5, [Measures].[Win Rate]
  ) ON ROWS
FROM [NBA DW]
WHERE ([Dim Team].[Conference].&[Western Conference],
       [Dim Season].[Season Type].&[Regular Season],
       [Dim Date].[Year Number].&[2022]);
```

---

### Q02. Trong các tháng 1, 2 và 3 năm 2023, ba phân khu Pacific, Atlantic và Southeast có điểm trung bình và hiệu số điểm trung bình ra sao?
* **Mục tiêu nghiệp vụ:** So sánh sức mạnh tấn công và mức độ chênh lệch thực lực giữa các phân khu (Divisions) trong giai đoạn giữa mùa giải (thời điểm cạnh tranh căng thẳng nhất).
* **Thao tác OLAP:** *Dice* chọn đồng thời ba phân khu, các tháng 1–3 và năm 2023, tổng hợp bằng `Avg Points` và `Avg Plus Minus`.
* **Truy vấn MDX:**
```mdx
SELECT
  {[Measures].[Avg Points], [Measures].[Avg Plus Minus]} ON COLUMNS,
  NON EMPTY CrossJoin(
    {[Dim Team].[Division].&[Pacific], [Dim Team].[Division].&[Atlantic],
     [Dim Team].[Division].&[Southeast]},
    {[Dim Date].[Month Number].&[2023]&[1],
     [Dim Date].[Month Number].&[2023]&[2],
     [Dim Date].[Month Number].&[2023]&[3]}
  ) ON ROWS
FROM [NBA DW]
WHERE ([Dim Date].[Year Number].&[2023]);
```

---

### Q03. Ở miền Tây mùa 2022–23, số lượt đội–trận và tỷ lệ thắng thay đổi thế nào khi mở từ miền xuống phân khu rồi bang/tỉnh?
* **Mục tiêu nghiệp vụ:** So sánh số lượt đội–trận và tỷ lệ thắng ở ba cấp địa lý Conference, Division và State của miền Tây.
* **Thao tác OLAP:** Drill-down Conference → Division → State trong `Team Geography`; chọn Western Conference, Season Label = 2022-23, Season Type = All.
* **Truy vấn MDX:**
```mdx
WITH
SET [Conferences] AS
  {[Dim Team].[Team Geography].[Conference].&[Western Conference]}
SELECT
  {[Measures].[Fact Team Game Count], [Measures].[Win Rate]} ON COLUMNS,
  NON EMPTY DrilldownLevel(DrilldownLevel([Conferences])) ON ROWS
FROM [NBA DW]
WHERE ([Dim Season].[Season Label].&[2022-23]);
```

---

### Q04. Trong Playoffs, 10 đội nào có số kiến tạo trung bình mỗi lượt đội–trận cao nhất?
* **Mục tiêu nghiệp vụ:** Kiểm chứng nhận định chiến thuật: Liệu lối chơi phối hợp đồng đội (Assists cao) có tỷ lệ thuận với khả năng giành chiến thắng ở những trận đấu loại trực tiếp căng thẳng hay không?
* **Thao tác OLAP:** *Slice* Season Type = Playoffs, dùng `Avg Assists` và `Win Rate`, `TOPCOUNT` theo `Avg Assists`.
* **Truy vấn MDX:**
```mdx
SELECT
  {[Measures].[Fact Team Game Count], [Measures].[Avg Assists], [Measures].[Win Rate]} ON COLUMNS,
  NON EMPTY TopCount(
    NonEmpty([Dim Team].[Full Name].[Full Name].Members, [Measures].[Avg Assists]),
    10, [Measures].[Avg Assists]
  ) ON ROWS
FROM [NBA DW]
WHERE ([Dim Season].[Season Type].&[Playoffs]);
```

---

### Q05. Số quả ném ba điểm thành công trung bình trên các lượt đội–trận có dữ liệu thay đổi thế nào qua bốn kỷ nguyên NBA?
* **Mục tiêu nghiệp vụ:** Đo lường sự chuyển dịch mang tính lịch sử của bóng rổ hiện đại (Cuộc cách mạng ném 3 điểm - 3-Point Revolution) qua các thời kỳ phát triển của NBA.
* **Thao tác OLAP:** *Roll-up* theo `Dim Season.Era Label`, dùng `Avg 3PM` và `Fg3m Valid Count` để thấy quy mô dữ liệu hợp lệ. Không dùng `3P Accuracy` cho câu này vì `fg3m` và `fg3a` thiếu dữ liệu ở các mức khác nhau trong Early Pioneer Era.
* **Truy vấn MDX:**
```mdx
SELECT
  {[Measures].[Unique Games], [Measures].[Fact Team Game Count],
   [Measures].[Fg3m Valid Count],
   [Measures].[Avg 3PM]} ON COLUMNS,
  NON EMPTY Order(
    {[Dim Season].[Era Label].&[Early Pioneer Era],
     [Dim Season].[Era Label].&[Jordan Era],
     [Dim Season].[Era Label].&[Pace Space Era],
     [Dim Season].[Era Label].&[3-Point Revolution Era]},
    [Measures].[Avg 3PM], BDESC
  ) ON ROWS
FROM [NBA DW];
```

---

### Q06. Trong năm lịch 2023, Lakers, Warriors, Celtics, Heat và Nuggets ghi trung bình bao nhiêu điểm cận rổ mỗi lượt đội–trận?
* **Mục tiêu nghiệp vụ:** Phân tích sự đối lập về phong cách tấn công cận rổ (đánh trung lộ/thể hình) giữa các đội bóng vô địch gần đây.
* **Thao tác OLAP:** *Slice* 5 đội bóng cụ thể, *Dice* theo năm 2023, dùng `Avg Paint Points`.
* **Truy vấn MDX:**
```mdx
SELECT
  {[Measures].[Fact Team Game Count], [Measures].[Avg Paint Points], [Measures].[Avg Points]} ON COLUMNS,
  NON EMPTY Order(
    {[Dim Team].[Full Name].&[Los Angeles Lakers],
     [Dim Team].[Full Name].&[Golden State Warriors],
     [Dim Team].[Full Name].&[Boston Celtics],
     [Dim Team].[Full Name].&[Miami Heat],
     [Dim Team].[Full Name].&[Denver Nuggets]},
    [Measures].[Avg Paint Points], BDESC
  ) ON ROWS
FROM [NBA DW]
WHERE ([Dim Date].[Year Number].&[2023]);
```

---

### Q07. Trong Regular Season mùa 2022–23, ba đội nào có độ chính xác ném rổ cao nhất ở mỗi phân khu?
* **Mục tiêu nghiệp vụ:** Tìm ra các đội bóng dứt điểm hiệu quả nhất ở mỗi cụm địa lý và đánh giá mức độ đóng góp của hiệu suất ném vào thành tích chung cuộc.
* **Thao tác OLAP:** *Drill-down* theo `division` $\rightarrow$ `team`, dùng `FG Accuracy`, dùng `GENERATE()` duyệt từng Division, `EXISTS()` lấy đội thuộc Division hiện tại và `TOPCOUNT(..., 3, FG Accuracy)` chọn ba đội. Khi đồng điểm ở ngưỡng, TOPCOUNT giữ tối đa ba đội, không giữ toàn bộ đồng hạng.
* **Truy vấn MDX:**
```mdx
SELECT
  {[Measures].[FG Accuracy], [Measures].[Is Win]} ON COLUMNS,
  NON EMPTY Generate(
    [Dim Team].[Division].[Division].Members,
    CrossJoin(
      {[Dim Team].[Division].CurrentMember},
      TopCount(
        NonEmpty(
          Exists([Dim Team].[Full Name].[Full Name].Members,
                 {[Dim Team].[Division].CurrentMember}),
          [Measures].[FG Accuracy]
        ),
        3, [Measures].[FG Accuracy]
      )
    )
  ) ON ROWS
FROM [NBA DW]
WHERE ([Dim Season].[Season Label].&[2022-23],
       [Dim Season].[Season Type].&[Regular Season]);
```

---

### Q08. Ở các trận thuộc năm lịch 2018–2023, số lần mất bóng trung bình trong trận thắng và trận thua khác nhau thế nào theo mùa?
* **Mục tiêu nghiệp vụ:** Định lượng mức độ tác động tiêu cực của sai lầm mất bóng đối với kết quả trận đấu (chỉ số quyết định để ban huấn luyện điều chỉnh lối chơi).
* **Thao tác OLAP:** *Pivot* / gom nhóm theo năm bắt đầu mùa và `is_win`, trình bày thắng/thua thành hai cột, dùng các calculated members theo `Avg Turnovers`.
* **Truy vấn MDX:**
```mdx
WITH
MEMBER [Measures].[TOV In Wins] AS
  ([Measures].[Avg Turnovers], [Fact Team Game].[Is Win].&[1]), FORMAT_STRING = '0.00'
MEMBER [Measures].[TOV In Losses] AS
  ([Measures].[Avg Turnovers], [Fact Team Game].[Is Win].&[0]), FORMAT_STRING = '0.00'
MEMBER [Measures].[TOV Difference] AS
  IIF(IsEmpty([Measures].[TOV In Wins]) OR IsEmpty([Measures].[TOV In Losses]),
      NULL, [Measures].[TOV In Losses] - [Measures].[TOV In Wins]), FORMAT_STRING = '0.00'
SELECT
  {[Measures].[TOV In Wins], [Measures].[TOV In Losses], [Measures].[TOV Difference]} ON COLUMNS,
  NON EMPTY Order([Dim Season].[Season Label].[Season Label].Members,
                 [Dim Season].[Season Label].CurrentMember.Name, BDESC) ON ROWS
FROM (
  SELECT {[Dim Date].[Year Number].&[2018]:[Dim Date].[Year Number].&[2023]} ON COLUMNS
  FROM [NBA DW]
);
```

---

### Q09. Mười trận có tổng điểm hai đội cao nhất là những trận nào và diễn ra ngày nào?
* **Mục tiêu nghiệp vụ:** Khai thác các trận cầu "mưa điểm số" kịch tính nhất lịch sử NBA để phục vụ các bài viết thống kê truyền thông và phân tích kỷ lục giải đấu.
* **Thao tác OLAP:** Dùng `FILTER` trên Game Id kiểm tra đủ hai đội, đúng một đội nhà và một ngày; `TOPCOUNT` theo `Pts` trước khi `CROSSJOIN` với Full Date.
* **Truy vấn MDX:**
```mdx
WITH
SET [Valid Games] AS
  Filter(
    NonEmpty([Fact Team Game].[Game Id].[Game Id].Members, [Measures].[Fact Team Game Count]),
    [Measures].[Fact Team Game Count] = 2
    AND [Measures].[Is Home] = 1
    AND Count(NonEmpty([Dim Team].[Team Id].[Team Id].Members,
                       [Measures].[Fact Team Game Count])) = 2
    AND Count(NonEmpty([Dim Date].[Full Date].[Full Date].Members,
                       [Measures].[Fact Team Game Count])) = 1
  )
SET [Top Games] AS TopCount([Valid Games], 10, [Measures].[Pts])
SELECT
  {[Measures].[Pts]} ON COLUMNS,
  NON EMPTY CrossJoin([Top Games], [Dim Date].[Full Date].[Full Date].Members) ON ROWS
FROM [NBA DW];
```

---

### Q10. Trong Playoffs, Lakers đã thắng và thua bao nhiêu lượt đội–trận khi gặp Celtics?
* **Mục tiêu nghiệp vụ:** Phân tích cặp đấu kình địch truyền kiếp vĩ đại nhất lịch sử NBA (Rivalry Matchup) để phục vụ báo cáo đối đầu chuyên sâu.
* **Thao tác OLAP:** Áp dụng kỹ thuật *Role-Playing Dimension*: Lọc `team_id = 1610612747` (LAL) và `opponent_id = 1610612738` (BOS), cắt lát `season_type = 'Playoffs'`.
* **Truy vấn MDX:**
```mdx
SELECT
  {[Measures].[Fact Team Game Count], [Measures].[Is Win], [Measures].[Losses]} ON COLUMNS,
  NON EMPTY {([Dim Team].[Full Name].&[Los Angeles Lakers],
              [Opponent].[Full Name].&[Boston Celtics])} ON ROWS
FROM [NBA DW]
WHERE ([Dim Season].[Season Type].&[Playoffs]);
```

---

### Q11. Trong các năm lịch 2015–2023, 5 sân nào có điểm trung bình của đội chủ nhà cao nhất khi mỗi sân có ít nhất 50 lượt đội–trận sân nhà?
* **Mục tiêu nghiệp vụ:** Đánh giá những "thánh địa" sân nhà mang lại nguồn cảm hứng ghi điểm bùng nổ nhất cho các đội bóng.
* **Thao tác OLAP:** Dùng Dim Arena; slice Is Home = 1, subselect năm lịch 2015–2023; `FILTER` số trận >= 50 rồi `TOPCOUNT` theo `Avg Points`.
* **Truy vấn MDX:**
```mdx
SELECT
  {[Measures].[Fact Team Game Count], [Measures].[Avg Points]} ON COLUMNS,
  NON EMPTY TopCount(
    Filter([Dim Arena].[Arena Name].[Arena Name].Members,
           [Measures].[Fact Team Game Count] >= 50),
    5, [Measures].[Avg Points]
  ) ON ROWS
FROM (
  SELECT {[Dim Date].[Year Number].&[2015]:[Dim Date].[Year Number].&[2023]} ON COLUMNS
  FROM [NBA DW]
)
WHERE ([Fact Team Game].[Is Home].&[1]);
```

---

### Q12. Từ năm lịch 2020, số trận và điểm trung bình thay đổi thế nào khi mở từng năm xuống các quý?
* **Mục tiêu nghiệp vụ:** Phân tích thay đổi số trận và điểm trung bình khi đi từ mức năm xuống quý.
* **Thao tác OLAP:** Dùng `DrilldownLevel` mở từng năm xuống quý trong `Calendar Hierarchy`, với `Unique Games` và `Avg Points`.
* **Truy vấn MDX:**
```mdx
WITH
SET [Years From 2020] AS
  Filter([Dim Date].[Calendar Hierarchy].[Year Number].Members,
         Val([Dim Date].[Calendar Hierarchy].CurrentMember.Name) >= 2020)
SELECT
  {[Measures].[Unique Games], [Measures].[Avg Points]} ON COLUMNS,
  NON EMPTY DrilldownLevel([Years From 2020]) ON ROWS
FROM [NBA DW];
```

---

### Q13. Trong mùa 2022–23, 10 đội nào có điểm phản công nhanh trung bình mỗi lượt đội–trận cao nhất?
* **Mục tiêu nghiệp vụ:** Đo lường hiệu quả của trường phái bóng rổ tốc độ cao (Pace & Transition offense) đối với khả năng định đoạt trận đấu.
* **Thao tác OLAP:** Cắt lát mùa giải `2022-23`, dùng `Avg Fast Break Points` và `Win Rate`, lấy Top 10 bằng `TOPCOUNT`.
* **Truy vấn MDX:**
```mdx
SELECT
  {[Measures].[Avg Fast Break Points], [Measures].[Avg Points], [Measures].[Win Rate]} ON COLUMNS,
  NON EMPTY TopCount(
    NonEmpty([Dim Team].[Full Name].[Full Name].Members, [Measures].[Avg Fast Break Points]),
    10, [Measures].[Avg Fast Break Points]
  ) ON ROWS
FROM [NBA DW]
WHERE ([Dim Season].[Season Label].&[2022-23]);
```

---

### Q14. Mười đội nào có nhiều cầu thủ quốc tế nhất, và tỷ lệ thắng của họ trong các lượt đội–trận có cầu thủ quốc tế ra sân là bao nhiêu?
* **Mục tiêu nghiệp vụ:** Đánh giá xu hướng toàn cầu hóa tại NBA: Đội bóng nào sở hữu nhiều cầu thủ quốc tế ra sân thi đấu nhất và tỷ lệ chiến thắng của các đội đó ra sao?
* **Thao tác OLAP:** Lọc tập Country hợp lệ khác USA trong subselect; dùng quan hệ many-to-many hiện có của cube để lấy `Player Count`, số lượt đội–trận và `Win Rate`; `TOPCOUNT` theo `Player Count`.
* **Truy vấn MDX:**
```mdx
SELECT
  {[Measures].[Player Count], [Measures].[Fact Team Game Count],
   [Measures].[Is Win], [Measures].[Win Rate]} ON COLUMNS,
  NON EMPTY TopCount(
    NonEmpty([Dim Team].[Full Name].[Full Name].Members, [Measures].[Player Count]),
    10, [Measures].[Player Count]
  ) ON ROWS
FROM (
  SELECT Filter(
    [Dim Player].[Country].[Country].Members,
    Trim([Dim Player].[Country].CurrentMember.Name) <> ''
    AND UCase(Trim([Dim Player].[Country].CurrentMember.Name)) <> 'USA'
    AND UCase(Trim([Dim Player].[Country].CurrentMember.Name)) <> 'UNKNOWN'
  ) ON COLUMNS
  FROM [NBA DW]
);
```

---

### Q15. Trong từng năm lịch 2018–2023, kết quả đối đầu khác miền theo hai hướng Đông–Tây và Tây–Đông khác nhau thế nào?
* **Mục tiêu nghiệp vụ:** Đưa ra bức tranh tổng thể so sánh thực lực cạnh tranh giữa hai bờ Đông - Tây (miền nào áp đảo miền nào) trong sáu năm lịch 2018–2023.
* **Thao tác OLAP:** Dùng role-playing dimension Dim Team và Opponent; `CROSSJOIN` tập năm với hai tuple Đông–Tây và Tây–Đông để chỉ giữ đối đầu khác miền.
* **Truy vấn MDX:**
```mdx
SELECT
  {[Measures].[Fact Team Game Count], [Measures].[Is Win],
   [Measures].[Win Rate], [Measures].[Avg Plus Minus]} ON COLUMNS,
  NON EMPTY CrossJoin(
    {[Dim Date].[Year Number].&[2018]:[Dim Date].[Year Number].&[2023]},
    {([Dim Team].[Conference].&[Eastern Conference],
      [Opponent].[Conference].&[Western Conference]),
     ([Dim Team].[Conference].&[Western Conference],
      [Opponent].[Conference].&[Eastern Conference])}
  ) ON ROWS
FROM [NBA DW];
```

## Minh chứng chuyển cấp và xoay chiều bằng MDX

- **Q07 drill-down:** chạy `src/mdx/Q07_division.mdx` ở cấp Division, sau đó `Q07_drilldown.mdx` mở xuống Team bằng `DESCENDANTS` (bỏ qua cấp State hiện có). Cả hai giữ nguyên Regular Season 2022–23. Cuối cùng chạy `Q07.mdx` dùng GENERATE để lấy ba đội mỗi Division.
- **Q12 drill-down:** chạy `Q12.mdx` để hiện cấp năm và các quý con bằng `DrilldownLevel`; đối chiếu số trận và điểm trung bình ở hai cấp.
- **Q08 pivot:** chạy `Q08_pivot_rows.mdx` rồi `Q08_pivot_columns.mdx` để chuyển Is Win từ hàng sang cột. Bộ lọc 2018–2023 và Avg Turnovers không đổi; `Q08.mdx` bổ sung cột chênh lệch.

`TOPCOUNT` trả tối đa N phần tử, không giữ hết đồng hạng ở ngưỡng. Nếu có đồng hạng, đối chiếu giá trị đầy đủ; tập đội/trận tại ngưỡng có thể khác giữa các công cụ khi không có tiêu chí phụ. Các câu MDX không thực hiện CREATE/ALTER hoặc thay đổi dữ liệu.

Tham chiếu cú pháp: [Microsoft — Generate](https://learn.microsoft.com/en-us/sql/mdx/generate-mdx), [TopCount](https://learn.microsoft.com/en-us/sql/mdx/topcount-mdx), [Subselects](https://learn.microsoft.com/en-us/analysis-services/multidimensional-models/mdx/subselects-in-queries).
