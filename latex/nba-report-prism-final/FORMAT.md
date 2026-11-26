# Định dạng đối chiếu với tham khảo.pdf

Đã kiểm tra trực quan trang 1–4, 29 và 35; đọc thông tin phông chữ, vị trí chữ và kích thước các trang 1–4, 11–12, 29–30, 33–35, 41–42, 55 và 114. Các thông số dưới mô tả chính tệp PDF tham khảo, không phải quy định trình bày chính thức được giảng viên cung cấp.

| Thành phần | Quan sát từ PDF | Thiết lập LaTeX |
|---|---|---|
| Khổ giấy | 612 × 792 điểm PDF, tức Letter 8,5 × 11 inch | `letterpaper`, không phải A4 |
| Phông chữ thân bài | TimesNewRomanPSMT, phần lớn 12,96 pt | Times New Roman 13 bp; có đủ tệp thường, đậm, nghiêng, đậm nghiêng trong `fonts/` |
| Bề ngang nội dung | Trái x = 58,32; phải khoảng x = 566 | Lề trái 58,32 bp (~2,06 cm), phải 46 bp (~1,62 cm) |
| Đầu trang | Tên môn, cỡ 12 pt; đầu nét chữ ở y ~37,75 | Giữ tên môn, căn trái |
| Cuối trang | Đường kẻ mảnh ở y ~706; “Trang n” giữa trang ở y ~724 | Một đường kẻ ngang và số trang Ả Rập liên tục |
| Thân bài | Căn đều; dòng đầu thụt 36 pt; hai dòng liên tiếp cách khoảng 22,44 pt; giữa các đoạn thêm khoảng 8 pt | `parindent=36bp`, cỡ chữ 13 bp, baseline 22,44 bp, `parskip=8bp` |
| Tiêu đề cấp 1 | Khoảng 14 pt, đậm, in hoa, căn trái; dạng `1. GIỚI THIỆU` | Không có dòng “Chương 1”, không chừa khoảng trắng lớn đầu trang |
| Cấp 2–4 | Khoảng 13 pt, đậm; số dạng `1.2.`, `1.2.1.`, `1.2.1.1.` | Hỗ trợ đến `subsubsection`; nội dung giữ cấu trúc riêng của đề tài NBA |
| Chú thích | Khoảng 12 pt, nghiêng, căn giữa, màu xanh xám; bảng đặt trên, hình đặt dưới | Đánh số theo chương; dấu chấm sau nhãn |
| Bảng đặc tả | Khung ô đen; hàng tên bảng xanh đậm hơn, hàng tên cột xanh nhạt; 5 cột STT / tên thuộc tính / kiểu / ràng buộc / mô tả | Áp dụng cho bảy bảng vật lý; lặp hàng cột khi bảng sang trang |
| Bìa | Khung hoa văn xanh, logo UIT; tên trường 15 pt đậm; tên báo cáo/môn và đề tài 18 pt đậm; đề tài màu đỏ; thông tin nhóm 13 pt | Lấy riêng logo và lớp trang trí từ PDF, không mang theo nội dung đề tài hay danh tính nhóm mẫu |
| Thứ tự phần đầu | Bìa → nhận xét giảng viên → lời cảm ơn → mục lục → thuật ngữ → danh mục bảng → danh mục hình | Đã thay thứ tự cũ; không đánh số La Mã và không khởi động lại số trang ở chương 1 |

Vị trí và khoảng cách nêu trên là phép đo để tái dựng hình thức từ bản PDF. Không thể suy ra chắc chắn toàn bộ cấu hình của tệp Word gốc chỉ từ PDF. Bản LaTeX giữ nội dung và cách chia chương riêng của NBA, không sao chép câu văn của báo cáo mẫu. Mã SQL tiếp tục dùng phông đơn cách để đọc và sao chép được.

Các tệp điều khiển hình thức: `preamble.tex`, `frontmatter.tex`, `glossary.tex`. Tên đề tài và thành viên sửa tại `metadata.tex`. Tiếp tục dùng compiler XeLaTeX và tệp chính `main.tex`.
