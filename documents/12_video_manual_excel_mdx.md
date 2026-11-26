# Kịch bản quay video: SSAS Browser, Excel PivotTable và MDX

Đề tài: NBA DW. Tài liệu này là quy trình quay và đối chiếu bộ 15 câu đang dùng; danh sách chỉ gồm câu hỏi nằm ở [15_cau_hoi_truy_van_mdx.md](15_cau_hoi_truy_van_mdx.md).

## 1. Bộ câu dùng cho video và cách bàn giao

**Quay đủ 15 câu Q01–Q15 ở cả ba công cụ**, giữ cùng câu hỏi, bộ lọc và chỉ tiêu để đối chiếu. Q07 là câu chính, không phải phần tùy chọn. Các file minh chứng chuyển cấp/xoay chiều là phần quay thêm của cùng câu, không tính thành câu nghiệp vụ mới.

| Thứ tự quay | Mã câu | Nội dung và đặc tính chính |
| --- | --- | --- |
| 01 | Q01 | Trong các đội miền Tây thi đấu Regular Season năm lịch 2022, 5 đội nào có tỷ lệ thắng cao nhất? |
| 02 | Q02 | Trong các tháng 1, 2 và 3 năm 2023, ba phân khu Pacific, Atlantic và Southeast có điểm trung bình và hiệu số điểm trung bình ra sao? |
| 03 | Q03 | Ở miền Tây mùa 2022–23, số lượt đội–trận và tỷ lệ thắng thay đổi thế nào khi mở từ miền xuống phân khu rồi bang/tỉnh? |
| 04 | Q04 | Trong Playoffs, 10 đội nào có số kiến tạo trung bình mỗi lượt đội–trận cao nhất? |
| 05 | Q05 | Số quả ném ba điểm thành công trung bình trên các lượt đội–trận có dữ liệu thay đổi thế nào qua bốn kỷ nguyên NBA? |
| 06 | Q06 | Trong năm lịch 2023, Lakers, Warriors, Celtics, Heat và Nuggets ghi trung bình bao nhiêu điểm cận rổ mỗi lượt đội–trận? |
| 07 | Q07 | Trong Regular Season mùa 2022–23, ba đội nào có độ chính xác ném rổ cao nhất ở mỗi phân khu? |
| 08 | Q08 | Ở các trận thuộc năm lịch 2018–2023, số lần mất bóng trung bình trong trận thắng và trận thua khác nhau thế nào theo mùa? |
| 09 | Q09 | Mười trận có tổng điểm hai đội cao nhất là những trận nào và diễn ra ngày nào? |
| 10 | Q10 | Trong Playoffs, Lakers đã thắng và thua bao nhiêu lượt đội–trận khi gặp Celtics? |
| 11 | Q11 | Trong các năm lịch 2015–2023, 5 sân nào có điểm trung bình của đội chủ nhà cao nhất khi mỗi sân có ít nhất 50 lượt đội–trận sân nhà? |
| 12 | Q12 | Từ năm lịch 2020, số trận và điểm trung bình thay đổi thế nào khi mở từng năm xuống các quý? |
| 13 | Q13 | Trong mùa 2022–23, 10 đội nào có điểm phản công nhanh trung bình mỗi lượt đội–trận cao nhất? |
| 14 | Q14 | Mười đội nào có nhiều cầu thủ quốc tế nhất, và tỷ lệ thắng của họ trong các lượt đội–trận có cầu thủ quốc tế ra sân là bao nhiêu? |
| 15 | Q15 | Trong từng năm lịch 2018–2023, kết quả đối đầu khác miền theo hai hướng Đông–Tây và Tây–Đông khác nhau thế nào? |

### Phân công nhóm hai người

| Người phụ trách | Công việc | Sản phẩm bàn giao |
| --- | --- | --- |
| **Bạn** | Chạy và quay đủ 15 câu MDX; giải thích các thao tác OLAP/hàm hỗ trợ; tổng hợp đối chiếu; viết báo cáo, slide và thuyết trình toàn bộ | Video MDX Q01–Q15 và các cảnh chuyển cấp; mã đã chạy; nhận xét từ kết quả thật; báo cáo và slide |
| **Bạn cùng nhóm** | Thực hiện và quay đủ 15 câu SSAS manual + 15 câu Excel tương ứng; ghi kết quả; dựng video và cắt ảnh của cả ba phần | Video SSAS/Excel; workbook Q01–Q15 + DOI_CHIEU; ảnh có tên theo mã Q; video dựng và bảng mốc thời gian |
| **Cả hai** | Chốt câu hỏi/phiên bản truy vấn, cùng server/database/cube và thời điểm dữ liệu; kiểm tra chênh lệch trước khi hoàn thiện | Bảng đối chiếu có xác nhận và các ghi chú dữ liệu thiếu/đồng hạng |

**Thứ tự bàn giao:** bạn cùng nhóm gửi kết quả SSAS/Excel và ghi rõ filters; bạn chạy/quay MDX trên cùng phạm vi, cùng nhau đối chiếu. Bạn gửi video MDX cho bạn cùng nhóm dựng và cắt ảnh. Bạn nhận ảnh để viết báo cáo, làm slide và thuyết trình. Phần ghi hình không phân công lại cho bạn; bạn chỉ quay phần MDX.

**Không sửa kho hoặc SSIS trong lúc quay.** Dùng cube NBA DW và các calculated measures đã có trong project. Tài liệu này bắt đầu từ cube đã deploy/process; người quay không làm lại phần dựng kho.

**Trạng thái kiểm chứng:** tên đối tượng và mã MDX được đối chiếu với file project. Chưa chạy xác nhận toàn bộ trên server. Cần mở thử cube và chạy trước khi quay; không ghi “kết quả khớp” nếu chưa đo thật. Nếu server thiếu field hoặc measure, báo lại người phụ trách SSAS; không tự đổi sang measure khác để quay cho xong.

## 2. Chuẩn bị một lần trước khi quay

### 2.1. Mở đúng cube trong SSAS Browser

1. Mở Visual Studio → mở `nba_datawarehouse_ssas/nba_datawarehouse_ssas.dwproj` (hoặc solution đang dùng).
2. Solution Explorer → Cubes → mở `NBA DW.cube` → tab **Browser** → **Reconnect**.
3. Xác nhận đang xem cube **NBA DW**. Cube phải được Process thành công trước đó. Người quay chỉ reconnect vào bản đã chuẩn bị.
4. Nhìn ba vùng: **Metadata** bên trái; **Filter** ở trên bên phải; **Data** ở dưới bên phải. Trong các bảng bên dưới, “Data” luôn là vùng này, không phải Filter.
5. Mở Metadata → **Measures** để tìm chỉ số; mở tên dimension để tìm trường phân nhóm hoặc bộ lọc. Một số giao diện đặt calculated measures trong thư mục khác dưới Measures; tìm đúng caption ghi trong tài liệu.
6. Mỗi câu: xóa các field trong Data và các dòng Filter của câu trước; kéo theo bảng hướng dẫn; chọn giá trị; bấm **Execute Query** nếu chưa tự chạy.

**Browser không phải Excel:** nếu Browser chỉ có Filter và Data dạng bảng phẳng, không tìm vùng Rows/Columns/Values. Kéo cả dimension phân nhóm và measure vào Data. Ma trận hàng/cột thực hiện trong Excel hoặc MDX. Nếu phiên bản Browser có dấu + trên hierarchy thì mở/thu trực tiếp; nếu không, dùng cách thêm/bớt cấp được ghi ở Q12.

### 2.2. Tạo workbook Excel nối trực tiếp cube

1. Từ Browser chọn **Analyze in Excel** nếu có. Hoặc Excel → Data → Get Data/From Other Sources → **From Analysis Services**.
2. Nhập SSAS server mà nhóm đang dùng. Cấu hình dự án từng dùng `localhost\SSAS2022`; chỉ dùng khi Excel chạy trên cùng máy và instance này tồn tại. Không nhập địa chỉ SQL Database Engine thay cho SSAS.
3. Chọn database `nba_datawarehouse_ssas` → cube `NBA DW` → **PivotTable Report** → New Worksheet.
4. Bật **PivotTable Fields** nếu chưa thấy: chọn Pivot → PivotTable Analyze → Field List. Có bốn vùng **Filters, Columns, Rows, Values**.
5. Tạo đủ 15 sheet Q01–Q15; thêm sheet DOI_CHIEU. Q07 có thể thêm sáu sheet con theo Division; Q15 có thể đặt hai Pivot trên cùng sheet. Copy Pivot có kết nối rồi xóa fields để bắt đầu câu mới.
6. Trên mỗi sheet, chừa các dòng đầu ghi câu hỏi và bộ lọc. Không chỉ để giá trị mặc định “Multiple Items”: ghi danh sách đã chọn ngay trên bảng và quay mở dropdown chứng minh.
7. Tỷ lệ: chọn ô measure → Value Field Settings → Number Format → Percentage, 2 chữ số. Trung bình: Number, 2 chữ số; số trận: số nguyên. Không dùng Show Values As để thay Win Rate.
8. Dùng measures `Avg ...` từ cube. Excel nối OLAP không cho tự đổi measure SUM thành AVG như Pivot từ bảng thường.

### 2.3. Mở MDX

1. SSMS → Connect → **Analysis Services** → cùng SSAS server với Excel/Browser.
2. Chọn database `nba_datawarehouse_ssas` → New Query → **MDX**.
3. File → Open → File → chọn file trong `src/mdx/`; chạy **một câu mỗi lần** bằng Execute/F5.
4. Giữ cả câu lệnh và kết quả trong cảnh quay. File phụ cho Q08 dùng để quay chuyển bố cục; Q12 dùng câu chính để quay chuyển cấp, không cộng thành câu nghiệp vụ mới để đủ số lượng.

### 2.4. Phân biệt các “block” dễ kéo nhầm

| Mục đích | Field đúng | Cách dùng |
| --- | --- | --- |
| Tính số lượt đội–trận | Measures → Fact Team Game Count | Data của Browser / Values của Excel |
| Đếm trận không lặp toàn giải | Measures → Unique Games | Data / Values; không lấy Fact Team Game Count làm số trận toàn giải |
| Tính số thắng | Measures → Is Win | Data / Values |
| Chia thắng/thua thành nhóm | Fact Team Game → Is Win | Data / Rows hoặc Columns; 0 = thua, 1 = thắng |
| Chia nhà/khách thành nhóm | Fact Team Game → Is Home | Data / Rows hoặc Columns; 0 = khách, 1 = nhà |
| Mùa 2022–23 | Dim Season → Season Label | Filter / Filters; không dùng Season Display đang lưu mã mùa |
| Năm lịch 2023 | Dim Date → Year Number | Filter / Filters; khác với mùa 2022–23 |
| Đội đang xét | Dim Team → Full Name | Data / Rows |
| Đội đối thủ | Opponent → Full Name | Data / Rows; là vai trò khác của cùng dimension đội |

### 2.5. Quy tắc Top N cho Q01, Q04, Q13

Các câu này vẫn phải lấy Top N bằng thao tác manual trước khi đối chiếu MDX.

- **SSAS Browser:** hiển thị đủ bảng đội và measure xếp hạng trước. Nếu phiên bản có sort theo measure, sort giảm dần. Nếu không có, đọc và ghi lại giá trị của toàn bộ tập đội (tối đa 30), rồi xác định N đội lớn nhất bằng tay. Không chạy MDX để lấy sẵn danh sách trong phần “manual”. Quay bảng ứng viên và bảng ghi tay; sau đó thêm Filter `Dim Team → Full Name` và chọn đúng N đội vừa xác định để Browser chỉ còn kết quả cuối. Không mô tả bước chọn tay là chức năng Top N tự động của Browser.
- **Excel:** dropdown Full Name → Value Filters → Top 10… → chọn **Top**, nhập N, chọn **Items**, By đúng measure xếp hạng. Đặt bộ lọc nghiệp vụ trước khi làm Top N. Sau đó chọn ô measure → Sort → Largest to Smallest.
- **MDX:** chạy file Q tương ứng dùng TOPCOUNT. So giá trị chưa làm tròn nếu hai đội gần nhau. Nếu có đồng hạng ở ngưỡng, ghi rõ các đội đồng hạng và đối chiếu giá trị của từng đội; Excel Value Filters có thể hiện hơn N đội, còn TOPCOUNT lấy tối đa N đội. Giữ bảng ứng viên để giải thích khác biệt về tập đội ở ngưỡng.
- Nếu cần làm video hoàn toàn bằng kéo thả và không chọn Top N bằng tay, dùng bộ biến thể “toàn bộ đội” ở mục 7 cho cả ba công cụ. Không trộn câu Top N trong MDX với câu toàn bộ đội trong phần manual.

## 3. Thao tác chi tiết từng câu

### Q01. Trong các đội miền Tây thi đấu Regular Season năm lịch 2022, 5 đội nào có tỷ lệ thắng cao nhất?

**A. SSAS Browser — kéo đúng các block sau**

| Thứ tự | Block trong Metadata | Thả vào |
| --- | --- | --- |
| 1 | `Dim Team → Full Name` | Data |
| 2 | `Measures → Fact Team Game Count` | Data |
| 3 | `Measures → Is Win` | Data |
| 4 | `Measures → Win Rate` | Data |

**Đặt Filter trong Browser:** kéo hierarchy/attribute vào Filter rồi chọn Operator = Equal (hoặc In nếu phiên bản hỗ trợ nhiều giá trị); Filter Expression dùng member picker. Với nhiều giá trị, bật chọn nhiều hoặc tick các members trong cùng một dòng; không tạo các điều kiện AND loại trừ nhau trên cùng field.

| Dimension → trường | Giá trị phải chọn |
| --- | --- |
| `Dim Team → Conference` | Western Conference |
| `Dim Season → Season Type` | Regular Season |
| `Dim Date → Year Number` | 2022 |

Sau khi chọn xong, Execute Query; kiểm tra Data có đúng các cột.

**B. Excel PivotTable — đặt vùng như sau**

| Vùng | Block cần kéo |
| --- | --- |
| Rows | `Dim Team → Full Name` |
| Columns | `Để trống` |
| Values | `Fact Team Game Count; Is Win; Win Rate` |
| Filters / chọn member | Theo bảng lọc phía trên; trường đã nằm ở Rows/Columns thì chọn tại dropdown của trường đó |

**Thao tác tiếp và điều kiện cần giữ:** Áp dụng quy tắc Top N mục 2.5 với N = 5, measure Win Rate. Trước bước chọn Top 5, phải giữ đúng ba bộ lọc. Đây là năm lịch, có thể gồm các trận thuộc hai mùa thi đấu; không gọi kết quả này là bảng hạt giống của riêng mùa 2022–23.

**C. MDX — mở `src/mdx/Q01.mdx` và chạy riêng câu dưới đây**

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

**D. Đối chiếu và nhận xét**

So từng tên đội, số lượt đội–trận, số thắng và Win Rate. Ở mỗi đội, số lượt đội–trận chính là số trận đội đó chơi. Kiểm tra Win Rate = Is Win / Fact Team Game Count.

Nhận xét chỉ dùng sau khi kiểm chứng: Ba công cụ cần trả cùng tỷ lệ thắng cho cùng đội và cùng bộ lọc. Nếu khác danh sách ở ngưỡng Top 5, kiểm tra đồng hạng trước khi kết luận sai.

**E. Cảnh quay/ảnh báo cáo:** `Q01_SSAS` phải thấy Data và bộ lọc; `Q01_EXCEL` phải thấy Pivot và Field List; `Q01_MDX` phải thấy mã và kết quả. Giữ mỗi cảnh cuối đứng yên 5–8 giây, đủ đọc nhãn và số. Với Q01, quay thêm thay đổi bố cục/chuyển cấp nếu có hướng dẫn phía trên.

### Q02. Trong các tháng 1, 2 và 3 năm 2023, ba phân khu Pacific, Atlantic và Southeast có điểm trung bình và hiệu số điểm trung bình ra sao?

**A. SSAS Browser — kéo đúng các block sau**

| Thứ tự | Block trong Metadata | Thả vào |
| --- | --- | --- |
| 1 | `Dim Team → Division` | Data |
| 2 | `Dim Date → Month Number` | Data |
| 3 | `Measures → Avg Points` | Data |
| 4 | `Measures → Avg Plus Minus` | Data |

**Đặt Filter trong Browser:** kéo hierarchy/attribute vào Filter rồi chọn Operator = Equal (hoặc In nếu phiên bản hỗ trợ nhiều giá trị); Filter Expression dùng member picker. Với nhiều giá trị, bật chọn nhiều hoặc tick các members trong cùng một dòng; không tạo các điều kiện AND loại trừ nhau trên cùng field.

| Dimension → trường | Giá trị phải chọn |
| --- | --- |
| `Dim Team → Division` | Pacific; Atlantic; Southeast |
| `Dim Date → Year Number` | 2023 |
| `Dim Date → Month Number` | Tháng 1, 2, 3 thuộc năm 2023 |

Sau khi chọn xong, Execute Query; kiểm tra Data có đúng các cột.

**B. Excel PivotTable — đặt vùng như sau**

| Vùng | Block cần kéo |
| --- | --- |
| Rows | `Dim Team → Division` |
| Columns | `Dim Date → Month Number` |
| Values | `Avg Points; Avg Plus Minus` |
| Filters / chọn member | Theo bảng lọc phía trên; trường đã nằm ở Rows/Columns thì chọn tại dropdown của trường đó |

**Thao tác tiếp và điều kiện cần giữ:** Trong Browser, Month Number có thể hiển thị tên tháng do NameColumn; chọn đúng member thuộc năm 2023. Trong Excel đặt Year Number ở Filters; chỉ chọn ba Division ở Rows và ba tháng ở Columns. Không thêm Season Type. MDX dùng khóa tháng ghép &[2023]&[1], &[2023]&[2], &[2023]&[3].

**C. MDX — mở `src/mdx/Q02.mdx` và chạy riêng câu dưới đây**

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

**D. Đối chiếu và nhận xét**

Tối đa chín tổ hợp phân khu–tháng có dữ liệu. So đúng cặp Division–Month, không so theo vị trí dòng. Grand Total của trung bình phải tính lại từ dữ liệu gốc.

Nhận xét chỉ dùng sau khi kiểm chứng: Browser/MDX có thể hiện chín dòng, Excel hiện ma trận ba phân khu × ba tháng; bố cục khác nhưng giá trị cùng tổ hợp phải khớp.

**E. Cảnh quay/ảnh báo cáo:** `Q02_SSAS` phải thấy Data và bộ lọc; `Q02_EXCEL` phải thấy Pivot và Field List; `Q02_MDX` phải thấy mã và kết quả. Giữ mỗi cảnh cuối đứng yên 5–8 giây, đủ đọc nhãn và số. Với Q02, quay thêm thay đổi bố cục/chuyển cấp nếu có hướng dẫn phía trên.

### Q03. Ở miền Tây mùa 2022–23, số lượt đội–trận và tỷ lệ thắng thay đổi thế nào khi mở từ miền xuống phân khu rồi bang/tỉnh?

**A. SSAS Browser — kéo đúng các block sau**

| Thứ tự | Block trong Metadata | Thả vào |
| --- | --- | --- |
| 1 | `Dim Team → Conference` | Data |
| 2 | `Measures → Fact Team Game Count` | Data |
| 3 | `Measures → Win Rate` | Data |

**Filter:** `Dim Team → Conference` = `Western Conference`; `Dim Season → Season Label` = `2022-23`; Season Type để All. Execute và quay bảng ở cấp Conference. Sau đó kéo `Dim Team → Division` vào Data ngay dưới Conference, Execute và quay cấp phân khu. Cuối cùng kéo `Dim Team → State` dưới Division, Execute và quay cấp bang/tỉnh. Nếu Browser có dấu `+`, mở tuần tự Conference → Division → State.

**B. Excel PivotTable — đặt vùng như sau**

| Vùng | Block cần kéo |
| --- | --- |
| Rows | `Dim Team → Conference`, rồi `Dim Team → Division`, rồi `Dim Team → State` |
| Columns | Để trống |
| Values | `Fact Team Game Count; Win Rate` |
| Filters | `Dim Season → Season Label`: 2022-23; chọn Western Conference ở dropdown Rows |

Chọn Western Conference trong dropdown Rows nếu Conference đã nằm ở Rows; không kéo lại cùng field vào Filters. Thu gọn về Conference để quay cấp miền; mở xuống Division, rồi mở tiếp State. Giữ Season Type ở All. Chụp đủ ba mức với cùng hai measures.

**C. MDX — mở `src/mdx/Q03.mdx` và chạy riêng câu dưới đây**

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

Hai lần `DrilldownLevel` lần lượt mở Conference xuống Division rồi xuống State trong `Team Geography`.

**D. Đối chiếu và nhận xét**

So cùng Western Conference, các Division và State trực thuộc giữa Browser, Excel và MDX. Tỷ lệ thắng ở cấp cha được tính từ tổng trận thắng/tổng lượt đội–trận, không lấy trung bình tỷ lệ của các cấp con. State theo danh mục đội hiện có trong cube, không khẳng định là địa điểm lịch sử của từng trận.

**E. Cảnh quay/ảnh báo cáo:** lưu `Q03_SSAS_CONFERENCE`, `Q03_SSAS_DIVISION`, `Q03_SSAS_STATE`, `Q03_EXCEL_CONFERENCE`, `Q03_EXCEL_DIVISION`, `Q03_EXCEL_STATE` và `Q03_MDX`. Giữ cảnh kết quả đủ đọc nhãn và số.

### Q04. Trong Playoffs, 10 đội nào có số kiến tạo trung bình mỗi lượt đội–trận cao nhất?

**A. SSAS Browser — kéo đúng các block sau**

| Thứ tự | Block trong Metadata | Thả vào |
| --- | --- | --- |
| 1 | `Dim Team → Full Name` | Data |
| 2 | `Measures → Fact Team Game Count` | Data |
| 3 | `Measures → Avg Assists` | Data |
| 4 | `Measures → Win Rate` | Data |

**Đặt Filter trong Browser:** kéo hierarchy/attribute vào Filter rồi chọn Operator = Equal (hoặc In nếu phiên bản hỗ trợ nhiều giá trị); Filter Expression dùng member picker. Với nhiều giá trị, bật chọn nhiều hoặc tick các members trong cùng một dòng; không tạo các điều kiện AND loại trừ nhau trên cùng field.

| Dimension → trường | Giá trị phải chọn |
| --- | --- |
| `Dim Season → Season Type` | Playoffs |

Sau khi chọn xong, Execute Query; kiểm tra Data có đúng các cột.

**B. Excel PivotTable — đặt vùng như sau**

| Vùng | Block cần kéo |
| --- | --- |
| Rows | `Dim Team → Full Name` |
| Columns | `Để trống` |
| Values | `Fact Team Game Count; Avg Assists; Win Rate` |
| Filters / chọn member | Theo bảng lọc phía trên; trường đã nằm ở Rows/Columns thì chọn tại dropdown của trường đó |

**Thao tác tiếp và điều kiện cần giữ:** Không lọc năm hoặc Season Label: câu này xét toàn bộ Playoffs trong dữ liệu. Áp dụng mục 2.5 với N = 10, measure Avg Assists. Đội có AST thiếu cần kiểm tra dữ liệu rỗng; không đổi rỗng thành 0.

**C. MDX — mở `src/mdx/Q04.mdx` và chạy riêng câu dưới đây**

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

**D. Đối chiếu và nhận xét**

So đội, số trận Playoffs, AST trung bình và tỷ lệ thắng. Avg Assists dùng Ast Valid Count làm mẫu số; không tự lấy Ast chia số trận khi AST có NULL.

Nhận xét chỉ dùng sau khi kiểm chứng: Top 10 phải xếp theo Avg Assists, không theo tổng Ast. Chỉ nhận xét mối liên hệ quan sát được với tỷ lệ thắng, không khẳng định kiến tạo gây ra chiến thắng.

**E. Cảnh quay/ảnh báo cáo:** `Q04_SSAS` phải thấy Data và bộ lọc; `Q04_EXCEL` phải thấy Pivot và Field List; `Q04_MDX` phải thấy mã và kết quả. Giữ mỗi cảnh cuối đứng yên 5–8 giây, đủ đọc nhãn và số. Với Q04, quay thêm thay đổi bố cục/chuyển cấp nếu có hướng dẫn phía trên.

### Q05. Số quả ném ba điểm thành công trung bình trên các lượt đội–trận có dữ liệu thay đổi thế nào qua bốn kỷ nguyên NBA?

**A. SSAS Browser — kéo đúng các block sau**

| Thứ tự | Block trong Metadata | Thả vào |
| --- | --- | --- |
| 1 | `Dim Season → Era Label` | Data |
| 2 | `Measures → Unique Games` | Data |
| 3 | `Measures → Fact Team Game Count` | Data |
| 4 | `Measures → Fg3m Valid Count` | Data |
| 5 | `Measures → Avg 3PM` | Data |

**Đặt Filter trong Browser:** kéo hierarchy/attribute vào Filter rồi chọn Operator = Equal (hoặc In nếu phiên bản hỗ trợ nhiều giá trị); Filter Expression dùng member picker. Với nhiều giá trị, bật chọn nhiều hoặc tick các members trong cùng một dòng; không tạo các điều kiện AND loại trừ nhau trên cùng field.

| Dimension → trường | Giá trị phải chọn |
| --- | --- |
| `Dim Season → Era Label` | Early Pioneer Era; Jordan Era; Pace Space Era; 3-Point Revolution Era |

Sau khi chọn xong, Execute Query; kiểm tra Data có đúng các cột.

**B. Excel PivotTable — đặt vùng như sau**

| Vùng | Block cần kéo |
| --- | --- |
| Rows | `Dim Season → Era Label` |
| Columns | `Để trống` |
| Values | `Unique Games; Fact Team Game Count; Fg3m Valid Count; Avg 3PM` |
| Filters / chọn member | Theo bảng lọc phía trên; trường đã nằm ở Rows/Columns thì chọn tại dropdown của trường đó |

**Thao tác tiếp và điều kiện cần giữ:** Không lọc năm hoặc Season Type. Excel giữ bốn nhãn tại dropdown Rows; không kéo Era Label sang Filters nếu đang dùng ở Rows. Sort Avg 3PM giảm dần. Avg 3PM có đơn vị mỗi đội mỗi trận; Unique Games là số trận không trùng. Fg3m Valid Count cho biết số lượt đội-trận có dữ liệu ném ba điểm thành công.

**C. MDX — mở `src/mdx/Q05.mdx` và chạy riêng câu dưới đây**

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

**D. Đối chiếu và nhận xét**

So bốn nhãn và bốn chỉ tiêu. `Avg 3PM` là tổng số quả ném ba điểm thành công chia cho `Fg3m Valid Count`. So `Fg3m Valid Count` với `Fact Team Game Count` để thấy độ phủ dữ liệu ở mỗi kỷ nguyên trước khi nhận xét xu hướng.

Nhận xét chỉ dùng sau khi kiểm chứng: Ba công cụ cần khớp số trận, số lượt đội-trận, số lượt có dữ liệu hợp lệ và trung bình 3PM. Không dùng `3P Accuracy` của cube để nhận xét kỷ nguyên Early Pioneer vì mẫu `fg3m` và `fg3a` không đồng nhất.

**E. Cảnh quay/ảnh báo cáo:** `Q05_SSAS` phải thấy Data và bộ lọc; `Q05_EXCEL` phải thấy Pivot và Field List; `Q05_MDX` phải thấy mã và kết quả. Giữ mỗi cảnh cuối đứng yên 5–8 giây, đủ đọc nhãn và số. Với Q05, quay thêm thay đổi bố cục/chuyển cấp nếu có hướng dẫn phía trên.

### Q06. Trong năm lịch 2023, Lakers, Warriors, Celtics, Heat và Nuggets ghi trung bình bao nhiêu điểm cận rổ mỗi lượt đội–trận?

**A. SSAS Browser — kéo đúng các block sau**

| Thứ tự | Block trong Metadata | Thả vào |
| --- | --- | --- |
| 1 | `Dim Team → Full Name` | Data |
| 2 | `Measures → Fact Team Game Count` | Data |
| 3 | `Measures → Avg Paint Points` | Data |
| 4 | `Measures → Avg Points` | Data |

**Đặt Filter trong Browser:** kéo hierarchy/attribute vào Filter rồi chọn Operator = Equal (hoặc In nếu phiên bản hỗ trợ nhiều giá trị); Filter Expression dùng member picker. Với nhiều giá trị, bật chọn nhiều hoặc tick các members trong cùng một dòng; không tạo các điều kiện AND loại trừ nhau trên cùng field.

| Dimension → trường | Giá trị phải chọn |
| --- | --- |
| `Dim Team → Full Name` | Los Angeles Lakers; Golden State Warriors; Boston Celtics; Miami Heat; Denver Nuggets |
| `Dim Date → Year Number` | 2023 |

Sau khi chọn xong, Execute Query; kiểm tra Data có đúng các cột.

**B. Excel PivotTable — đặt vùng như sau**

| Vùng | Block cần kéo |
| --- | --- |
| Rows | `Dim Team → Full Name` |
| Columns | `Để trống` |
| Values | `Fact Team Game Count; Avg Paint Points; Avg Points` |
| Filters / chọn member | Theo bảng lọc phía trên; trường đã nằm ở Rows/Columns thì chọn tại dropdown của trường đó |

**Thao tác tiếp và điều kiện cần giữ:** Excel đặt Year Number ở Filters và chọn năm đội ngay dropdown Full Name ở Rows. Sort Avg Paint Points giảm dần. Không thêm Regular Season vì câu gốc không giới hạn loại mùa. Để chẩn đoán ô rỗng, có thể tạm kéo Paint Valid Count rồi bỏ trước cảnh kết quả chuẩn.

**C. MDX — mở `src/mdx/Q06.mdx` và chạy riêng câu dưới đây**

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

**D. Đối chiếu và nhận xét**

Tối đa năm đội. So số trận, điểm cận rổ trung bình, tổng điểm trung bình. Avg Paint Points chỉ dùng các dòng có thống kê hợp lệ.

Nhận xét chỉ dùng sau khi kiểm chứng: Ô trống của điểm cận rổ không tự động có nghĩa đội ghi 0 điểm cận rổ. Nhận xét đội cao/thấp nhất dựa trên kết quả đã chạy.

**E. Cảnh quay/ảnh báo cáo:** `Q06_SSAS` phải thấy Data và bộ lọc; `Q06_EXCEL` phải thấy Pivot và Field List; `Q06_MDX` phải thấy mã và kết quả. Giữ mỗi cảnh cuối đứng yên 5–8 giây, đủ đọc nhãn và số. Với Q06, quay thêm thay đổi bố cục/chuyển cấp nếu có hướng dẫn phía trên.

### Q07. Trong Regular Season mùa 2022–23, ba đội nào có độ chính xác ném rổ cao nhất ở mỗi phân khu?

**A. SSAS Browser**

| Block trong Metadata | Vùng thả | Vai trò |
| --- | --- | --- |
| Dim Team → Division | Data | Nhãn phân khu |
| Dim Team → Full Name | Data, sau Division | Đội trong phân khu |
| Measures → FG Accuracy | Data | Chỉ tiêu xếp hạng |
| Measures → Is Win | Data | Số trận thắng |
| Dim Season → Season Label | Filter = 2022-23 | Mùa thi đấu |
| Dim Season → Season Type | Filter = Regular Season | Loại mùa |

Hiển thị đủ đội trong từng Division trước. Xác định ba đội FG Accuracy cao nhất bằng tay, rồi lọc Division và Full Name để trình bày lần lượt sáu bảng cuối. Không lấy Top 3 toàn giải. Quay thêm bảng cấp Division trước khi thêm Full Name để có cảnh drill-down. Chi tiết từng thao tác ở mục 5.

**B. Excel PivotTable**

| Vùng | Block/giá trị |
| --- | --- |
| Rows | Dim Team → Full Name |
| Columns | Trống |
| Values | FG Accuracy; Is Win |
| Filters | Dim Team → Division: chọn một phân khu; Dim Season → Season Label: 2022-23; Dim Season → Season Type: Regular Season |

Dropdown Full Name → Value Filters → Top 10… → Top / 3 / Items / By FG Accuracy. Sort giảm dần. Copy Pivot cho đủ Atlantic, Central, Southeast, Northwest, Pacific, Southwest. Đặt sáu bảng trên Q07 hoặc sáu sheet phụ. Không áp dụng Top 3 toàn bộ Rows có Division rồi mặc định rằng đó là Top 3 từng nhóm.

**C. MDX — bạn quay `src/mdx/Q07.mdx`**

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

Quay thêm `Q07_division.mdx` → `Q07_drilldown.mdx` để minh chứng chuyển cấp. GENERATE duyệt Division, EXISTS chọn đội đúng phân khu, TOPCOUNT lấy tối đa ba đội theo FG Accuracy. Khi đồng hạng ở ngưỡng, không khẳng định giữ hết đồng hạng.

**D. Đối chiếu:** từng Division–Team và hai chỉ tiêu phải khớp giữa manual, Excel và MDX. Ghi chú nếu tập đội khác do đồng hạng; không so FG% Division với FG% một đội.

**E. Cảnh bàn giao:** Q07_SSAS_DIVISION, Q07_SSAS_TEAMS, sáu bảng Top 3; Q07_EXCEL đủ sáu Pivot; Q07_MDX và Q07_GENERATE. Giữ rõ hai bộ lọc mùa.

### Q08. Ở các trận thuộc năm lịch 2018–2023, số lần mất bóng trung bình trong trận thắng và trận thua khác nhau thế nào theo mùa?

**A. SSAS Browser — kéo đúng các block sau**

| Thứ tự | Block trong Metadata | Thả vào |
| --- | --- | --- |
| 1 | `Dim Season → Season Label` | Data |
| 2 | `Fact Team Game → Is Win` | Data |
| 3 | `Measures → Avg Turnovers` | Data |

**Đặt Filter trong Browser:** kéo hierarchy/attribute vào Filter rồi chọn Operator = Equal (hoặc In nếu phiên bản hỗ trợ nhiều giá trị); Filter Expression dùng member picker. Với nhiều giá trị, bật chọn nhiều hoặc tick các members trong cùng một dòng; không tạo các điều kiện AND loại trừ nhau trên cùng field.

| Dimension → trường | Giá trị phải chọn |
| --- | --- |
| `Dim Date → Year Number` | 2018; 2019; 2020; 2021; 2022; 2023 |
| `Fact Team Game → Is Win` | 0; 1 |

Sau khi chọn xong, Execute Query; kiểm tra Data có đúng các cột.

**B. Excel PivotTable — đặt vùng như sau**

| Vùng | Block cần kéo |
| --- | --- |
| Rows | `Dim Season → Season Label` |
| Columns | `Fact Team Game → Is Win` |
| Values | `Avg Turnovers` |
| Filters / chọn member | Theo bảng lọc phía trên; trường đã nằm ở Rows/Columns thì chọn tại dropdown của trường đó |

**Thao tác tiếp và điều kiện cần giữ:** Browser hiển thị bảng phẳng Season Label–Is Win. Excel: trước tiên đặt Season Label rồi Is Win ở Rows, Columns trống; quay cảnh A. Sau đó kéo chính block Is Win từ Rows sang Columns; quay cảnh B. Year Number vẫn ở Filters, chọn sáu năm. Không thay measure hoặc bộ lọc giữa hai cảnh. Ngoài Pivot có thể ghi chênh lệch = TOV thua − TOV thắng, chỉ tính khi cả hai ô có số.

**C. MDX — mở `src/mdx/Q08.mdx` và chạy riêng câu dưới đây**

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

**D. Đối chiếu và nhận xét**

Chạy Q08_pivot_rows.mdx rồi Q08_pivot_columns.mdx để đối chiếu từng ô trước/sau xoay; chạy thêm Q08.mdx để có cột TOV Difference. Season 2017–18 có thể xuất hiện với phần trận từ 01/01/2018; đây không phải bộ lọc mùa trọn vẹn.

Nhận xét chỉ dùng sau khi kiểm chứng: Pivot đổi cách đặt trường, không đổi giá trị của cùng mùa và trạng thái thắng/thua. Chênh lệch MDX phải bằng TOV thua trừ TOV thắng từ bảng manual.

**E. Cảnh quay/ảnh báo cáo:** `Q08_SSAS` phải thấy Data và bộ lọc; `Q08_EXCEL` phải thấy Pivot và Field List; `Q08_MDX` phải thấy mã và kết quả. Giữ mỗi cảnh cuối đứng yên 5–8 giây, đủ đọc nhãn và số. Với Q08, quay thêm thay đổi bố cục/chuyển cấp nếu có hướng dẫn phía trên.

### Q09. Mười trận có tổng điểm hai đội cao nhất là những trận nào và diễn ra ngày nào?

**A. SSAS Browser — bảng ứng viên**

| Block trong Metadata | Vùng thả | Mục đích |
| --- | --- | --- |
| Fact Team Game → Game Id | Data | Một dòng cho một trận |
| Measures → Pts | Data | Tổng điểm hai đội ở cấp Game Id |
| Measures → Fact Team Game Count | Data | Phải bằng 2 |
| Measures → Is Home | Data | Tổng cờ sân nhà phải bằng 1 |

**Filter ban đầu: không có**, toàn bộ dữ liệu. Lưu ý Is Home ở đây là **measure dưới Measures**, không phải attribute dùng để lọc.

1. Lấy bảng điểm ở cấp Game Id. Nếu Browser có sort theo số, sort Pts giảm dần; nếu không có, việc chọn Top 10 phải dựa trên rà soát đầy đủ bảng ứng viên bằng tay. Không lấy mười dòng đầu mặc định hoặc dùng kết quả MDX làm đầu vào phần manual.
2. Xét ứng viên theo tổng Pts giảm dần. Giữ trận có Fact Team Game Count = 2 và Is Home = 1. Không lọc attribute Is Home = 1, vì sẽ bỏ dòng đội khách và làm tổng điểm sai.
3. Với từng ứng viên, Filter `Fact Team Game → Game Id` = mã trận đang kiểm tra. Tạm thêm `Dim Team → Team Id` vào Data: phải có hai đội khác nhau, mỗi đội một dòng Fact. Sau đó bỏ Team Id, thêm `Dim Date → Full Date`: phải chỉ có một ngày. Ghi lại các kiểm tra này cho các ứng viên.
4. Nếu ứng viên không hợp lệ, bỏ và xét trận tiếp theo; tiếp tục đến khi đủ 10 trận hợp lệ. Chỉ kiểm tra mười ứng viên đầu rồi dừng có thể thiếu kết quả.
5. Chọn 10 Game Id hợp lệ bằng member picker, bỏ các field kiểm tra chia nhỏ trận; Data cuối = Game Id, Full Date, Pts, Fact Team Game Count. Quay kết quả cuối. Không thêm Arena.

**B. Excel PivotTable**

| Vùng | Block/giá trị |
| --- | --- |
| Rows | Fact Team Game → Game Id |
| Columns | Trống |
| Values | Pts; Fact Team Game Count; measure Is Home để kiểm tra |
| Filters | Không có, ngoài Game Id khi kiểm tra từng ứng viên |

1. Sort Pts giảm dần. Chưa dùng Top 10 khi chưa xét hợp lệ. Kiểm tra đủ hai đội, một ngày và một đội nhà như Browser bằng Pivot phụ lọc từng Game Id, Rows = Team Id hoặc Full Date, Values = Fact Team Game Count.
2. Giữ danh sách Game Id hợp lệ. Nếu dữ liệu toàn kho đã có biên bản kiểm tra đủ các điều kiện thì có thể dùng biên bản đó; nếu chưa có, không giả định mọi trận đều hợp lệ. Truy vấn số đếm = 2 riêng lẻ chưa đủ chứng minh hai đội khác nhau và cùng ngày.
3. Áp dụng Top 10 by Pts trên **tập hợp lệ**, hoặc chọn tay đúng 10 trận hợp lệ cao nhất đã kiểm tra. Gỡ measure Is Home khỏi bảng cuối để khớp MDX.
4. Thêm Full Date dưới Game Id ở Rows → Design → Report Layout → Show in Tabular Form. Không thêm Team Id vào bảng cuối vì sẽ tách tổng điểm hai đội. Các kiểm tra vẫn giữ ở sheet phụ Q09_CHECK.

**C. MDX — bạn quay `src/mdx/Q09.mdx`**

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

Giải thích: FILTER kiểm tra hợp lệ ở cấp trận trước; TOPCOUNT xếp hạng tổng Pts; CROSSJOIN bổ sung ngày sau khi chọn tập trận. Trong Results của SSMS, hai cột ngoài cùng bên trái (tiêu đề trống) lần lượt là Game Id và Full Date trên trục ROWS. Quay rõ mã và kết quả.

**D. Đối chiếu:** so cùng Game Id, Full Date và tổng Pts. Điều kiện số dòng Fact = 2 vẫn nằm trong FILTER, không cần hiển thị thành cột kết quả MDX. Tổng Pts là tổng hai đội, không phải điểm của đội chủ nhà. Nếu hòa điểm tại vị trí thứ 10, ghi chú TOPCOUNT có thể chọn tập khác ở ngưỡng. Không sửa kho để bổ sung sân lịch sử.

**E. Cảnh bàn giao:** Q09_SSAS_CANDIDATES, Q09_CHECK cho ứng viên, Q09_SSAS cuối; Q09_EXCEL và Q09_CHECK; Q09_MDX. Q09 có nhiều Game Id nên cần chạy thử và chuẩn bị bảng ứng viên đầy đủ trước khi quay. Nếu Browser không hỗ trợ sort, ghi rõ cách rà soát manual và thời gian chuẩn bị; không mô tả đây là tác vụ kéo thả Top N tự động.

### Q10. Trong Playoffs, Lakers đã thắng và thua bao nhiêu lượt đội–trận khi gặp Celtics?

**A. SSAS Browser — kéo đúng các block sau**

| Thứ tự | Block trong Metadata | Thả vào |
| --- | --- | --- |
| 1 | `Dim Team → Full Name` | Data |
| 2 | `Opponent → Full Name` | Data |
| 3 | `Measures → Fact Team Game Count` | Data |
| 4 | `Measures → Is Win` | Data |
| 5 | `Measures → Losses` | Data |

**Đặt Filter trong Browser:** kéo hierarchy/attribute vào Filter rồi chọn Operator = Equal (hoặc In nếu phiên bản hỗ trợ nhiều giá trị); Filter Expression dùng member picker. Với nhiều giá trị, bật chọn nhiều hoặc tick các members trong cùng một dòng; không tạo các điều kiện AND loại trừ nhau trên cùng field.

| Dimension → trường | Giá trị phải chọn |
| --- | --- |
| `Dim Team → Abbreviation` | LAL |
| `Opponent → Abbreviation` | BOS |
| `Dim Season → Season Type` | Playoffs |

Sau khi chọn xong, Execute Query; kiểm tra Data có đúng các cột.

**B. Excel PivotTable — đặt vùng như sau**

| Vùng | Block cần kéo |
| --- | --- |
| Rows | `Dim Team → Full Name; tiếp theo Opponent → Full Name` |
| Columns | `Để trống` |
| Values | `Fact Team Game Count; Is Win; Losses` |
| Filters / chọn member | Theo bảng lọc phía trên; trường đã nằm ở Rows/Columns thì chọn tại dropdown của trường đó |

**Thao tác tiếp và điều kiện cần giữ:** Excel đặt đủ ba fields bộ lọc vào Filters. Đội chủ thể là Lakers; đối thủ là Celtics. Không lọc Is Home, không chọn LAL và BOS cùng trên Dim Team. Nếu field list hiển thị caption khác, nhận diện đúng dimension có tên Opponent.

**C. MDX — mở `src/mdx/Q10.mdx` và chạy riêng câu dưới đây**

```mdx
SELECT
  {[Measures].[Fact Team Game Count], [Measures].[Is Win], [Measures].[Losses]} ON COLUMNS,
  NON EMPTY {([Dim Team].[Full Name].&[Los Angeles Lakers],
              [Opponent].[Full Name].&[Boston Celtics])} ON ROWS
FROM [NBA DW]
WHERE ([Dim Season].[Season Type].&[Playoffs]);
```

**D. Đối chiếu và nhận xét**

Thường có một cặp đội có dữ liệu. Is Win là số trận Lakers thắng, Losses là số trận Celtics thắng; tổng hai số bằng Fact Team Game Count. Không chia số trận cho 2 vì đã cố định một phía.

Nhận xét chỉ dùng sau khi kiểm chứng: Role-playing dimension cho phép lọc đội và đối thủ độc lập. Cùng bộ lọc Playoffs, ba công cụ cần khớp cả số trận và số thắng mỗi bên.

**E. Cảnh quay/ảnh báo cáo:** `Q10_SSAS` phải thấy Data và bộ lọc; `Q10_EXCEL` phải thấy Pivot và Field List; `Q10_MDX` phải thấy mã và kết quả. Giữ mỗi cảnh cuối đứng yên 5–8 giây, đủ đọc nhãn và số. Với Q10, quay thêm thay đổi bố cục/chuyển cấp nếu có hướng dẫn phía trên.

### Q11. Trong các năm lịch 2015–2023, 5 sân nào có điểm trung bình của đội chủ nhà cao nhất khi mỗi sân có ít nhất 50 lượt đội–trận sân nhà?

**A. SSAS Browser**

| Block trong Metadata | Vùng thả | Giá trị/mục đích |
| --- | --- | --- |
| Dim Arena → Arena Name | Data | Nhãn sân theo danh mục hiện có |
| Measures → Fact Team Game Count | Data | Số trận nhà trong phạm vi lọc |
| Measures → Avg Points | Data | Điểm chủ nhà trung bình |
| Fact Team Game → Is Home | Filter | 1, chọn attribute trong dimension |
| Dim Date → Year Number | Filter | 2015, 2016, 2017, 2018, 2019, 2020, 2021, 2022, 2023 |

1. Execute bảng tất cả sân với đúng bộ lọc. Ghi lại các sân có Fact Team Game Count >=50.
2. Chỉ trong tập đó, xếp Avg Points giảm dần bằng sort nếu có, hoặc đọc bảng để chọn tay. Giữ năm sân cao nhất.
3. Thêm Filter `Dim Arena → Arena Name`, chọn đúng năm sân đã xác định. Quay kết quả và bảng ứng viên đủ điều kiện. Không lấy Top 5 trước rồi bỏ sân dưới 50 trận.
4. Sân được hiểu theo danh mục hiện có của kho, không khẳng định đó là địa điểm lịch sử chính xác của từng trận.

**B. Excel PivotTable**

| Vùng | Block/giá trị |
| --- | --- |
| Rows | Dim Arena → Arena Name |
| Columns | Trống |
| Values | Fact Team Game Count; Avg Points |
| Filters | Fact Team Game → Is Home = 1; Dim Date → Year Number = chín năm 2015–2023 |

1. Dropdown Arena Name → Value Filters → Greater Than Or Equal To → Fact Team Game Count → 50.
2. Ghi danh sách sân đủ điều kiện. Xóa value filter tạm rồi chọn lại đúng danh sách đó bằng checkbox Arena Name để giữ tập ứng viên.
3. Nếu cần, PivotTable Options → Totals & Filters → Allow multiple filters per field để giữ lựa chọn member cùng value filter.
4. Dropdown Arena Name → Value Filters → Top 10… → Top / 5 / Items / By Avg Points. Sort giảm dần; kiểm tra cả năm sân vẫn >=50 trận. Nếu phiên bản không giữ được hai loại filter, chọn tay năm sân từ bảng ứng viên đủ điều kiện và quay bảng kiểm tra thay vì để filter này ghi đè filter kia.

**C. MDX — bạn quay `src/mdx/Q11.mdx`**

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

**D. Đối chiếu:** cùng Arena Name, số trận nhà, Avg Points. Nhấn mạnh `FILTER >=50` nằm bên trong TOPCOUNT. Không thêm City vào bảng đối chiếu chính vì MDX hiện nhóm theo Arena Name; có thể ghi mô tả thành phố riêng nếu cần.

**E. Cảnh bàn giao:** Q11_SSAS_ELIGIBLE, Q11_SSAS; Q11_EXCEL_ELIGIBLE, Q11_EXCEL; Q11_MDX. Cần thấy rõ Is Home = 1 và đủ chín năm được chọn.

### Q12. Từ năm lịch 2020, số trận và điểm trung bình thay đổi thế nào khi mở từng năm xuống các quý?

**A. SSAS Browser — kéo đúng các block sau**

| Thứ tự | Block trong Metadata | Thả vào |
| --- | --- | --- |
| 1 | `Dim Date → Year Number` | Data |
| 2 | `Dim Date → Quarter Number` | Data |
| 3 | `Measures → Unique Games` | Data |
| 4 | `Measures → Avg Points` | Data |

**Đặt Filter trong Browser:** kéo hierarchy/attribute vào Filter rồi chọn Operator = Equal (hoặc In nếu phiên bản hỗ trợ nhiều giá trị); Filter Expression dùng member picker. Với nhiều giá trị, bật chọn nhiều hoặc tick các members trong cùng một dòng; không tạo các điều kiện AND loại trừ nhau trên cùng field.

| Dimension → trường | Giá trị phải chọn |
| --- | --- |
| `Dim Date → Year Number` | Tất cả các năm có dữ liệu từ 2020 trở đi |

Sau khi chọn xong, Execute Query; kiểm tra Data có đúng các cột.

**B. Excel PivotTable — đặt vùng như sau**

| Vùng | Block cần kéo |
| --- | --- |
| Rows | `Dim Date → Year Number; tiếp theo Dim Date → Quarter Number` |
| Columns | `Để trống` |
| Values | `Unique Games; Avg Points` |
| Filters / chọn member | Theo bảng lọc phía trên; trường đã nằm ở Rows/Columns thì chọn tại dropdown của trường đó |

**Thao tác tiếp và điều kiện cần giữ:** Excel đặt Year Number trước Quarter Number ở Rows. Chọn các năm >=2020 ngay dropdown Year Number ở Rows, không kéo thêm cùng field vào Filters. Quay cấp năm rồi mở xuống cấp quý. Chi tiết cách quay Browser/MDX ở mục 4.

**C. MDX — mở `src/mdx/Q12.mdx` và chạy riêng câu dưới đây**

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

**D. Đối chiếu và nhận xét**

Unique Games là số trận thực. Avg Points là điểm mỗi đội mỗi trận. Cấp năm phải tính lại Avg Points từ các dòng Fact, không lấy trung bình không trọng số các quý.

Nhận xét chỉ dùng sau khi kiểm chứng: Drill-down tăng mức chi tiết từ năm xuống quý. Số trận và điểm trung bình cần khớp giữa manual, Excel và MDX ở cùng mức.

**E. Cảnh quay/ảnh báo cáo:** `Q12_SSAS` phải thấy Data và bộ lọc; `Q12_EXCEL` phải thấy Pivot và Field List; `Q12_MDX` phải thấy mã và kết quả. Giữ mỗi cảnh cuối đứng yên 5–8 giây, đủ đọc nhãn và số. Với Q12, quay thêm thay đổi bố cục/chuyển cấp nếu có hướng dẫn phía trên.

### Q13. Trong mùa 2022–23, 10 đội nào có điểm phản công nhanh trung bình mỗi lượt đội–trận cao nhất?

**A. SSAS Browser — kéo đúng các block sau**

| Thứ tự | Block trong Metadata | Thả vào |
| --- | --- | --- |
| 1 | `Dim Team → Full Name` | Data |
| 2 | `Measures → Avg Fast Break Points` | Data |
| 3 | `Measures → Avg Points` | Data |
| 4 | `Measures → Win Rate` | Data |

**Đặt Filter trong Browser:** kéo hierarchy/attribute vào Filter rồi chọn Operator = Equal (hoặc In nếu phiên bản hỗ trợ nhiều giá trị); Filter Expression dùng member picker. Với nhiều giá trị, bật chọn nhiều hoặc tick các members trong cùng một dòng; không tạo các điều kiện AND loại trừ nhau trên cùng field.

| Dimension → trường | Giá trị phải chọn |
| --- | --- |
| `Dim Season → Season Label` | 2022-23 |

Sau khi chọn xong, Execute Query; kiểm tra Data có đúng các cột.

**B. Excel PivotTable — đặt vùng như sau**

| Vùng | Block cần kéo |
| --- | --- |
| Rows | `Dim Team → Full Name` |
| Columns | `Để trống` |
| Values | `Avg Fast Break Points; Avg Points; Win Rate` |
| Filters / chọn member | Theo bảng lọc phía trên; trường đã nằm ở Rows/Columns thì chọn tại dropdown của trường đó |

**Thao tác tiếp và điều kiện cần giữ:** Season Type giữ All, không tự thêm Regular Season. Áp dụng mục 2.5 với N = 10, measure Avg Fast Break Points. Nếu nhiều ô trống, tạm thêm Fast Break Valid Count để kiểm tra độ phủ rồi bỏ khỏi kết quả chuẩn.

**C. MDX — mở `src/mdx/Q13.mdx` và chạy riêng câu dưới đây**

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

**D. Đối chiếu và nhận xét**

So đúng đội và cả ba chỉ tiêu; điểm phản công dùng mẫu số hợp lệ. Win Rate vẫn tính từ tổng thắng/tổng lượt đội trong mùa được lọc.

Nhận xét chỉ dùng sau khi kiểm chứng: Xếp hạng theo Avg Fast Break Points, không phải Avg Points. Không diễn giải ô rỗng thành 0 hoặc suy ra quan hệ nhân quả từ bảng xếp hạng.

**E. Cảnh quay/ảnh báo cáo:** `Q13_SSAS` phải thấy Data và bộ lọc; `Q13_EXCEL` phải thấy Pivot và Field List; `Q13_MDX` phải thấy mã và kết quả. Giữ mỗi cảnh cuối đứng yên 5–8 giây, đủ đọc nhãn và số. Với Q13, quay thêm thay đổi bố cục/chuyển cấp nếu có hướng dẫn phía trên.

### Q14. Mười đội nào có nhiều cầu thủ quốc tế nhất, và tỷ lệ thắng của họ trong các lượt đội–trận có cầu thủ quốc tế ra sân là bao nhiêu?

**A. SSAS Browser**

| Block trong Metadata | Vùng thả | Mục đích |
| --- | --- | --- |
| Dim Team → Full Name | Data | Đội bóng |
| Measures → Player Count | Data | Cầu thủ quốc tế khác nhau |
| Measures → Fact Team Game Count | Data | Lượt đội–trận có ít nhất một người trong tập quốc gia được chọn |
| Measures → Is Win | Data | Số thắng trong tập lượt đội–trận đó |
| Measures → Win Rate | Data | Tỷ lệ thắng không nhân theo số cầu thủ |
| Dim Player → Country | Filter | Chọn các quốc gia hợp lệ khác USA; bỏ giá trị trống, Unknown/UNKNOWN |

1. Mở member picker Country, chọn nhiều giá trị; bỏ USA, giá trị trống và Unknown. Quay danh sách đã chọn. Không chỉ chọn một quốc gia bất kỳ rồi gọi đó là toàn bộ quốc tế.
2. Không lọc Date, Season hoặc Is Win. Cube hiện có giới hạn liên kết thời gian của Player Count; câu này chủ động xét toàn bộ dữ liệu, không yêu cầu sửa cấu hình.
3. Execute, lấy bảng ứng viên; xác định Top 10 theo **Player Count**, áp dụng cách chọn tay như mục 2.5. Thêm Filter Full Name chọn mười đội để quay kết quả cuối.
4. Cube cần có quan hệ cầu nối qua Fact Id đã lưu trong project. Lọc thử Country và kiểm tra measures Fact phản ánh đúng tập có cầu thủ tham gia; nếu field lọc không tác động đúng thì báo người phụ trách SSAS, không sửa SSIS hoặc dùng số đếm cầu thủ thay số trận.

**B. Excel PivotTable**

| Vùng | Block/giá trị |
| --- | --- |
| Rows | Dim Team → Full Name |
| Columns | Trống |
| Values | Player Count; Fact Team Game Count; Is Win; Win Rate |
| Filters | Dim Player → Country: cùng tập quốc gia hợp lệ khác USA như Browser |

Dropdown Country → Select Multiple Items → chọn đúng tập đã dùng ở Browser. Dropdown Full Name → Value Filters → Top 10… → Top / 10 / Items / By Player Count; sort giảm dần. Không kéo Country vào Rows rồi cộng các quốc gia để tính số trận, vì một trận có thể có nhiều quốc tịch. Không dùng Player Game Count thay Player Count.

**C. MDX — bạn quay `src/mdx/Q14.mdx`**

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

**D. Đối chiếu:** so đội, Player Count, số lượt đội–trận, số thắng và Win Rate. Player Count là cầu thủ khác nhau, không phải số lượt ra sân. Win Rate = Is Win / Fact Team Game Count trên các lượt đội–trận không nhân bản. Không cộng Player Count của các đội để suy ra cầu thủ toàn giải vì cầu thủ có thể chuyển đội. Không lọc riêng trận thắng, nếu không tỷ lệ sẽ luôn 100%.

**E. Cảnh bàn giao:** Q14_COUNTRY_SELECTION, Q14_SSAS_CANDIDATES, Q14_SSAS; Q14_EXCEL; Q14_MDX. Khi quay phải hiện bộ lọc quốc gia và tên cả bốn measures.

### Q15. Trong từng năm lịch 2018–2023, kết quả đối đầu khác miền theo hai hướng Đông–Tây và Tây–Đông khác nhau thế nào?

**A. SSAS Browser — thực hiện hai lượt, không chọn cả hai miền cùng lúc ở hai filters**

| Block trong Metadata | Vùng thả | Mục đích |
| --- | --- | --- |
| Dim Date → Year Number | Data | Năm lịch |
| Measures → Fact Team Game Count | Data | Số trận của phía đội đang xét |
| Measures → Is Win | Data | Số trận thắng |
| Measures → Win Rate | Data | Tỷ lệ thắng |
| Measures → Avg Plus Minus | Data | Hiệu số trung bình |
| Dim Date → Year Number | Filter | 2018, 2019, 2020, 2021, 2022, 2023 |
| Dim Team → Conference | Filter | Lượt A: Eastern Conference; lượt B: Western Conference |
| Opponent → Conference | Filter | Lượt A: Western Conference; lượt B: Eastern Conference |

1. Lượt A: Team = Eastern, Opponent = Western; Execute. Quay Q15_SSAS_EAST, ghi rõ Đông đối đầu Tây.
2. Chỉ đổi hai bộ lọc miền: Team = Western, Opponent = Eastern; giữ năm và measures. Execute; quay Q15_SSAS_WEST.
3. Nếu muốn hiện nhãn miền ngay trong Data, thêm Team Conference và Opponent Conference; các bộ lọc vẫn giữ mỗi lượt một hướng.
4. Chọn cả Eastern lẫn Western trong cả hai filters sẽ giữ cả đối đầu cùng miền, không đúng câu hỏi.

**B. Excel PivotTable — hai bảng cạnh nhau trên Q15**

| Vùng | Block/giá trị |
| --- | --- |
| Rows | Dim Date → Year Number, chọn sáu năm 2018–2023 ngay dropdown |
| Columns | Trống |
| Values | Fact Team Game Count; Is Win; Win Rate; Avg Plus Minus |
| Filters | Dim Team → Conference; Opponent → Conference |

Pivot A: Team Eastern / Opponent Western. Copy thành Pivot B: Team Western / Opponent Eastern. Đặt tiêu đề rõ phía trên mỗi bảng. Không cộng số trận của hai bảng thành số trận duy nhất toàn giải.

**C. MDX — bạn quay `src/mdx/Q15.mdx`**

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

**D. Đối chiếu:** theo từng năm và từng hướng, so đủ bốn measures với bảng manual/Excel tương ứng. Nếu dữ liệu đủ hai phía: số trận A = B; thắng A + thắng B = số trận A; Win Rate A + B = 100%; Avg Plus Minus A và B đối dấu. MDX có thể hiện cả hai hướng trong một bảng tối đa 12 dòng, còn manual/Excel dùng hai bảng sáu dòng.

**E. Cảnh bàn giao:** Q15_SSAS_EAST, Q15_SSAS_WEST; Q15_EXCEL thấy cả hai Pivot và bộ lọc; Q15_MDX. Chỉ diễn giải phân loại miền theo danh mục hiện có của kho.

## 4. Quay rõ drill-down từ năm xuống quý trong Q12

### 4.1. SSAS Browser

Cách dùng được cả khi Browser trả bảng phẳng:

1. Reset câu cũ. Data chỉ gồm `Dim Date → Year Number`, `Measures → Unique Games`, `Measures → Avg Points`.
2. Filter Year Number: chọn tất cả năm >=2020 đang có dữ liệu. Execute. Quay cảnh **Q12_SSAS_YEAR**: mỗi năm một dòng.
3. Giữ nguyên bộ lọc và measures; kéo thêm `Dim Date → Quarter Number` vào Data ngay sau Year Number. Execute. Quay **Q12_SSAS_QUARTER**: đã tăng chi tiết từ năm xuống quý. Đây là drill-down bằng bổ sung cấp phân tích; không mô tả là đã bấm dấu + nếu phiên bản không hỗ trợ.
4. Nếu Browser hỗ trợ hierarchy có dấu +: có thể dùng `Dim Date → Calendar Hierarchy` trong Data và mở Year → Quarter. Quay rõ nhãn cấp và dấu +. Không đặt hierarchy này cùng các attributes năm/quý vào bảng khiến cấp bị lặp. Giới hạn tới Quarter, không mở Month/Date khi đang minh họa câu 12.

### 4.2. Excel

1. Data layout theo bảng Q12: Rows = Year Number rồi Quarter Number; Columns để trống; Values = Unique Games, Avg Points.
2. Chuột phải nhãn năm → Expand/Collapse → **Collapse Entire Field** để chỉ còn năm; quay **Q12_EXCEL_YEAR**.
3. Chuột phải nhãn năm → Expand/Collapse → **Expand Entire Field** để thấy các quý; quay **Q12_EXCEL_QUARTER**.
4. Nếu dấu +/− đang tắt, bật PivotTable Analyze → +/− Buttons. Nếu giao diện không cho expand/collapse các attribute riêng, thêm Quarter Number vào Rows sau Year Number.
5. Tại mỗi mức, đối chiếu cùng năm và cùng quý nếu có với Browser. Không đối chiếu Grand Total của cả năm với một quý.

### 4.3. MDX

1. Chạy `Q12.mdx`: `DrilldownLevel` hiển thị dòng năm cùng các quý con trên Calendar Hierarchy.
2. Quay rõ dòng năm rồi các quý ngay bên dưới; dòng năm là tổng cấp cha, không cộng thêm vào các quý khi kiểm tra tổng.

## 5. Hướng dẫn quay sâu Q07 — GENERATE lấy Top 3 FG% từng Division

Q07 thuộc bộ 15 câu bắt buộc quay. Mục này mô tả chi tiết các cảnh minh chứng cho Q07, không phải câu nghiệp vụ thứ 16.

### 5.1. SSAS Browser — cấp tổng hợp và chi tiết

| Block kéo | Vùng thả | Mục đích |
| --- | --- | --- |
| Dim Team → Division | Data | Phân nhóm theo phân khu |
| Measures → FG Accuracy | Data | Tỷ lệ tổng FGM/tổng FGA |
| Measures → Is Win | Data | Tổng số thắng |
| Dim Season → Season Label | Filter: 2022-23 | Mùa thi đấu |
| Dim Season → Season Type | Filter: Regular Season | Mùa chính thức |

1. Execute và quay **Q07_SSAS_DIVISION** với sáu Division.
2. Giữ nguyên filter và measures. Thêm `Dim Team → Full Name` vào Data sau Division; Execute. Quay **Q07_SSAS_TEAMS**: thấy đội bên trong từng phân khu. Đây là minh chứng drill-down trước khi chọn Top 3.
3. Với mỗi Division, đọc FG Accuracy đầy đủ của các đội, xác định ba đội cao nhất bằng tay. Ghi lại bảng Division, Team, FG Accuracy, Is Win.
4. Để quay kết quả cuối trong Browser: Filter Division = một phân khu; Filter Full Name = ba đội đã chọn trong phân khu ấy; giữ hai bộ lọc mùa. Quay một bảng cho mỗi Division: Atlantic, Central, Southeast, Northwest, Pacific, Southwest. Không chọn một Top 3 toàn giải rồi gọi là Top 3 từng Division.
5. Nếu không có dữ liệu đồng hạng tại ngưỡng, các bảng cuối phải có cùng đội với MDX. Nếu đồng hạng, ghi lại giá trị và nguyên nhân chọn đội khác.

### 5.2. Excel — sáu Pivot riêng

| Vùng | Block |
| --- | --- |
| Rows | Dim Team → Full Name |
| Columns | Để trống |
| Values | FG Accuracy; Is Win |
| Filters | Dim Team → Division; Dim Season → Season Label; Dim Season → Season Type |

1. Filters: Division = Atlantic; Season Label = 2022-23; Season Type = Regular Season.
2. Dropdown Full Name → Value Filters → Top 10… → **Top / 3 / Items / By FG Accuracy**. Sort FG Accuracy giảm dần.
3. Copy Pivot sang năm vị trí/sheet khác; đổi Division lần lượt Central, Southeast, Northwest, Pacific, Southwest.
4. Quay đủ sáu bảng cuối, giữ rõ Division trong Filters. Nếu Excel giữ thêm đội đồng hạng, đối chiếu với TOPCOUNT và chọn tối đa ba đội phù hợp với quy tắc đã ghi; không diễn giải thành truy vấn giữ hết đồng hạng.
5. Muốn có ảnh drill-down: tạo Pivot phụ Rows = Division rồi Full Name, Values = FG Accuracy, Is Win; bỏ Top N; quay thu gọn rồi mở rộng. Pivot phụ không dùng để thay sáu bảng Top 3.

### 5.3. MDX

- `Q07_division.mdx`: FG% và số thắng ở cấp Division.
- `Q07_drilldown.mdx`: dùng DESCENDANTS để xem đến Team Id. Hierarchy hiện có là Conference → Division → State → Team Id, nên bản này đi qua State để tới Team; không giả định Team là cấp con ngay dưới Division.
- `Q07.mdx`: GENERATE duyệt từng Division, EXISTS lấy các đội thuộc Division hiện tại, TOPCOUNT chọn ba đội cao nhất. CROSSJOIN giữ nhãn Division cạnh tên đội.

```mdx
-- Q07; cube NBA DW; run in SSMS Analysis Services / New Query / MDX.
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

**Đối chiếu:** từng cặp Division–Team phải khớp FG Accuracy và Is Win giữa bảng manual, sáu Pivot và MDX. Nếu mỗi Division có đủ đội hợp lệ và không có vấn đề lọc, bản TOPCOUNT có tối đa 18 dòng. Không so FG% của Division với FG% một đội hoặc lấy trung bình FG% các đội để thay FG% Division.

## 6. Ghi kết quả đối chiếu và nhận xét dùng trong báo cáo

### 6.1. Workbook ghi số thực tế

Tạo thêm sheet **DOI_CHIEU**. Với mỗi câu, chép ít nhất ba ô đại diện (hoặc toàn bộ ô nếu bảng nhỏ). Chọn cả đầu/cuối bảng, nhiều nhóm, nhiều measures. Đây là kiểm tra mẫu nếu chưa đối chiếu toàn bảng; ghi rõ phạm vi đó.

| Cột | Nội dung điền |
| --- | --- |
| Query | Q01, Q02, … theo danh sách quay |
| Khóa so sánh | Đội; Division–tháng; miền–nhà/khách; mùa–thắng/thua; năm–quý–loại ngày |
| Measure | Tên chỉ tiêu đúng trong cube |
| SSAS | Giá trị thật từ Browser |
| Excel | Giá trị thật từ Pivot |
| MDX | Giá trị thật từ SSMS |
| Excel − SSAS | Chênh lệch giá trị số gốc |
| MDX − SSAS | Chênh lệch giá trị số gốc |
| Kết luận | Khớp / khác / chưa kiểm tra, kèm nguyên nhân |

Tỷ lệ phải cùng thang đo: 0.65 và 65% là một giá trị; 65 và 0.65 không cùng thang đo. Số đếm phải bằng tuyệt đối. Các phép tính số thực có thể có sai khác rất nhỏ; nếu dùng ngưỡng thì công bố ngưỡng, ví dụ 1e-8 trên giá trị gốc. Không kết luận khớp toàn bộ chỉ vì hai ô cùng hiện 2 chữ số thập phân. Giá trị rỗng cần đối chiếu là rỗng, không tự đổi thành 0 trong bảng kiểm tra.

### 6.2. Mẫu nhận xét để điền sau khi chạy

> Câu [Qxx] được thực hiện trên cùng cube [tên cube], với bộ lọc [ghi rõ giá trị]. Nhóm đối chiếu [số ô/nhóm đã kiểm tra] theo khóa [ghi khóa] và các chỉ tiêu [tên measures]. Kết quả [khớp/khác]; chênh lệch lớn nhất là [giá trị, cùng thang đo]. SSAS hiển thị [bảng phẳng/cấp phân tích], Excel hiển thị [bố cục Pivot], MDX dùng [hàm chính]. Kết quả nghiệp vụ quan sát được là [nhận xét từ số thật]. [Nếu có khác biệt, ghi nguyên nhân đã xác minh].

Đây là mẫu điền, không phải kết luận có sẵn. Với cùng cube, việc ba công cụ khớp chứng minh chúng dùng thống nhất ngữ cảnh lọc và measure; chưa chứng minh nguồn dữ liệu hoặc ETL hoàn toàn đúng. Không viết sẵn tên đội cao nhất hay chiều tăng/giảm trước khi chạy.

**Quy tắc đối chiếu đầu ra:** Sau khi process cube, Refresh PivotTable và dùng cùng cube cho cả ba công cụ. Với mỗi câu, giữ cùng bộ lọc, cùng tập phần tử và cùng measure; so theo khóa phân nhóm thay vì vị trí dòng, vì Browser là bảng phẳng còn Excel/MDX có thể là ma trận. So số nguyên đúng tuyệt đối và so tỷ lệ/trung bình theo giá trị chưa làm tròn trước khi trình bày 2 chữ số. Q03 so riêng Conference, Division và State; Q12 so riêng năm và từng quý; Q08 so từng cặp mùa–thắng/thua; Q15 so từng cặp năm–hướng đối đầu. Q09 chỉ so các Game Id vượt đủ điều kiện hợp lệ; Q07 chọn Top 3 trong từng Division, không lấy Top 3 toàn giải.

### 6.3. Nếu số liệu khác nhau

| Dấu hiệu | Kiểm tra và xử lý |
| --- | --- |
| Cùng đội nhưng khác Win Rate | Cùng mùa/năm lịch? Season Type All hay Regular Season? Có filter còn sót từ câu trước? |
| Số trận toàn giải gấp đôi | So nhầm Fact Team Game Count với Unique Games |
| Trung bình khác ở Grand Total | Có đang lấy trung bình các trung bình hoặc trung bình các tỷ lệ không? Dùng calculated measure của cube |
| Q02 tháng giống nhau nhưng số khác | Kiểm tra khóa tháng có cùng năm 2023 và Year Number filter |
| Q08 thiếu mùa hoặc nhiều mùa hơn | Năm lịch 2018–2023 có thể cắt qua nhiều mùa; không lọc Season Label thay cho năm |
| Q03/Q13 khác bản MDX | Kiểm tra có tự thêm Regular Season trong Excel/Browser trong khi MDX giữ All |
| Q10 số trận không hợp lý | Đã lọc LAL trên Dim Team và BOS trên Opponent, không lọc thêm Is Home? |
| Top N khác tên đội ở ngưỡng | Kiểm tra đồng hạng, số chưa làm tròn và đúng measure xếp hạng; ghi rõ khác tập do tie |
| Avg ... không xuất hiện | Đang nối sai database/cube hoặc server chưa có cấu hình đã chuẩn bị; báo người phụ trách SSAS |
| Excel không đổi theo filter | Refresh, kiểm tra kết nối đúng cube, kiểm tra field đặt ở đúng dimension |

## 7. Phương án quay chỉ kéo thả nếu Browser không có sort/Top N

Nếu không muốn đọc và chọn Top N bằng tay, dùng ba biến thể **xếp bảng toàn bộ đội** dưới đây. Bộ quay vẫn có 15 câu vì mỗi biến thể thay câu Top N tương ứng, không cộng thành câu mới. Dùng thống nhất phiên bản này trong manual, Excel và MDX, và đổi câu hỏi trên video/báo cáo.

| Thay câu | Câu hỏi dùng khi quay | File MDX |
| --- | --- | --- |
| Q01 | Tỷ lệ thắng của tất cả đội miền Tây trong các trận Regular Season thuộc năm lịch 2022 | video/Q01_all_teams.mdx |
| Q04 | Kiến tạo trung bình và tỷ lệ thắng của các đội từng thi đấu Playoffs trong dữ liệu | video/Q04_all_teams.mdx |
| Q13 | Điểm phản công trung bình và tỷ lệ thắng của tất cả đội mùa 2022–23 | video/Q13_all_teams.mdx |

Browser dùng chính fields/filters trong hướng dẫn, dừng trước bước chọn Top N. Excel dùng cùng Rows/Values/Filters, bỏ Top 10 Value Filter. MDX chạy file biến thể; sort chỉ đổi thứ tự, không giảm tập đội. Ghi rõ “toàn bộ đội”, không giữ tiêu đề Top N. Các file này chỉ thay phạm vi truy vấn cho video, không sửa cube hoặc kho.

## 8. Kịch bản quay và danh sách ảnh bàn giao

### 8.1. Thứ tự quay đề xuất

1. Quay mở đầu: tên đề tài, cube NBA DW, ba tác vụ sẽ thực hiện và danh sách 15 câu Q01–Q15. Ghi rõ dùng bộ gốc hay biến thể ở mục 7.
2. Quay toàn bộ SSAS manual: lần lượt 15 câu; nói mã câu, câu hỏi, bộ lọc, tên chỉ tiêu trước khi kéo. Với Top N, ghi lại kết quả manual trước khi mở MDX để giữ tính độc lập của đối chiếu.
3. Quay Excel: cùng thứ tự 15 câu, có Field List trong cảnh kéo; quay kết quả từng sheet. Q08 có trước/sau xoay; Q12 có trước/sau chuyển cấp.
4. Quay MDX: cùng thứ tự, mở từng file; dừng ở mã và kết quả. Q08 quay thêm file phụ; Q12 chạy Q12.mdx; Q07 quay đủ GENERATE và cấp Division → Team. Bạn là người quay toàn bộ phần MDX này.
5. Quay sheet DOI_CHIEU: nêu số mẫu đã kiểm tra, chênh lệch, nguyên nhân nếu khác. Kết thúc bằng nhận xét từ số thật.
6. Có thể dựng video theo từng câu (SSAS → Excel → MDX → đối chiếu) để người xem dễ theo dõi, dù quay nguồn theo từng công cụ.

### 8.2. Ảnh tối thiểu để đưa vào báo cáo

| Nhóm ảnh | Cần thấy rõ | Tên file gợi ý |
| --- | --- | --- |
| Kết nối | SSAS server/database/cube đang dùng | SETUP_CUBE.png |
| Manual | Field trong Data, bộ lọc, tên measure và kết quả | Qxx_SSAS.png |
| Excel | Filters, Pivot, Field List đủ bốn vùng | Qxx_EXCEL.png |
| MDX | Câu lệnh, database đang chọn, kết quả | Qxx_MDX.png |
| Slice & dice | Q02 với bộ lọc ba phân khu, ba tháng và năm | Q02_DICE.png |
| Pivot trước/sau | Q08 Is Win ở Rows rồi Columns | Q08_PIVOT_A.png; Q08_PIVOT_B.png |
| Drill-down | Q12 năm → quý, hoặc Q07 Division → Team | Q12_YEAR.png; Q12_QUARTER.png |
| Roll-up | Q05 tổng hợp theo Era Label | Q05_ROLLUP.png |
| Hàm hỗ trợ | Q07 phần GENERATE/EXISTS/TOPCOUNT và bảng kết quả | Q07_GENERATE.png |
| Đối chiếu | Khóa so sánh, ba giá trị, chênh lệch và kết luận thật | DOI_CHIEU.png |

Lưu đủ 45 ảnh kết quả cho 15 câu × ba công cụ, cộng ảnh thao tác trước/sau. Nếu một bảng quá cao, lấy hai ảnh có phần nhãn chồng nhau; không cắt mất bộ lọc. Đây là danh sách ảnh để chọn nguồn, không bắt buộc chèn toàn bộ ảnh vào báo cáo nếu trang quá dài.

### 8.3. Chất lượng cảnh quay để cắt ảnh

- Quay màn hình ít nhất 1920×1080 nếu thiết bị cho phép; phóng chữ đủ đọc. Không để bảng bị cắt tên đội hoặc số thập phân.
- Mở dropdown bộ lọc một lần để quay giá trị chọn; đóng dropdown trước khi giữ cảnh kết quả. Không để con trỏ che số cần cắt.
- Giữ mỗi cảnh cuối 5–8 giây; các cảnh Q08/Q12 trước/sau giữ riêng. Không rê chuột liên tục trong khoảng giữ ảnh.
- Ghi file theo mã câu/công cụ; nếu dùng một video dài, bàn giao thêm bảng mốc thời gian. Không điền mốc dự kiến thành mốc thực tế.

| Mã cảnh | Mốc bắt đầu thật | Mốc kết thúc thật | Nội dung |
| --- | --- | --- | --- |
| Q01_SSAS | Điền sau quay | Điền sau quay | Bộ lọc và bảng kết quả manual |
| Q01_EXCEL | Điền sau quay | Điền sau quay | Field List và Pivot |
| Q01_MDX | Điền sau quay | Điền sau quay | Lệnh và kết quả |
| Q08_PIVOT_A/B | Điền sau quay | Điền sau quay | Trước/sau xoay |
| Q12_YEAR/QUARTER | Điền sau quay | Điền sau quay | Chuyển cấp |

### 8.4. Gói bàn giao cho người viết báo cáo

- Video gốc và video dựng nếu có; bảng mốc thời gian thật.
- Workbook có đủ 15 sheet Q01–Q15 và DOI_CHIEU; Q07 có đủ sáu phân khu, Q15 có cả hai hướng đối đầu. Workbook giữ kết nối cube nên máy mở lại cần quyền truy cập cùng SSAS server; ảnh/video vẫn dùng được khi không kết nối.
- Thư mục ảnh đặt tên theo mã ở trên.
- Các file MDX đã chạy, ghi rõ file gốc hay biến thể toàn bộ đội.
- Ghi chú server/database/cube, thời điểm refresh và các trường hợp đồng hạng/dữ liệu thiếu.

## 9. Tham chiếu thao tác

- [Microsoft — Browse data and metadata in Cube](https://learn.microsoft.com/en-us/analysis-services/multidimensional-models/browse-data-and-metadata-in-cube): Metadata, Filter, Data và thao tác xem cube.
- [Microsoft — Browsing the Cube](https://learn.microsoft.com/en-us/analysis-services/multidimensional-tutorial/lesson-2-6-browsing-the-cube): Browser/Reconnect.
- [Microsoft — Overview of OLAP](https://support.microsoft.com/en-us/excel/overview-of-online-analytical-processing-olap): Excel nhận tổng hợp từ OLAP server, không tự đổi hàm tổng hợp của value field.
- [Microsoft — PivotTable options](https://support.microsoft.com/en-gb/excel/pivottable-options): hiển thị và bộ lọc PivotTable.
- [Microsoft — Generate](https://learn.microsoft.com/en-us/sql/mdx/generate-mdx): áp dụng biểu thức tập theo từng phần tử.

Các vị trí menu có thể khác theo phiên bản. Tên field trong hướng dẫn được lấy từ project hiện tại, không phải ảnh chụp trực tiếp của phiên bản đang mở trên máy người quay.
