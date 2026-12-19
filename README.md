# SunMath – Ứng dụng hỗ trợ học Toán THPT tích hợp AI

SunMath là đồ án cuối kỳ môn **Lập trình Python cơ bản**, ngành Khoa học dữ liệu, Trường Đại học Sài Gòn. Ứng dụng desktop cung cấp môi trường học, ôn luyện và hỏi bài Toán cho học sinh lớp 10, 11 và 12.

- **Nhóm thực hiện:** Nhóm 1 – DDU1231
- **Giảng viên hướng dẫn:** Nguyễn Lê Thanh Trúc
- **Thời điểm báo cáo gốc:** tháng 4/2025
- **Repository:** [ducquang2111/SunMath](https://github.com/ducquang2111/SunMath)

## Nội dung

- [Tính năng](#tính-năng)
- [Kiến trúc và quy trình](#kiến-trúc-và-quy-trình)
- [Dữ liệu thực tế](#dữ-liệu-thực-tế)
- [Cấu trúc mã nguồn](#cấu-trúc-mã-nguồn)
- [Cài đặt và chạy](#cài-đặt-và-chạy)
- [Giới hạn hiện tại](#giới-hạn-hiện-tại)

## Tính năng

| Chức năng | Hoạt động trong mã nguồn |
|---|---|
| Đăng ký, đăng nhập | Tạo tài khoản trong SQL Server, kiểm tra thông tin đăng nhập và mở trang chủ |
| Học theo lớp | Màn hình bài học lớp 10, 11, 12; chọn bài theo mã bài, đọc PDF bằng PyMuPDF |
| Tìm bài học | Trang chủ có ô tìm kiếm, truy vấn tên bài và mở PDF qua cột `Bai.Link`; phần tìm gợi ý có hạn chế được nêu bên dưới |
| Kiểm tra trắc nghiệm | Lấy tối đa 20 câu/ngẫu nhiên theo mã bài, chọn A–D, đối chiếu đáp án và cộng điểm |
| Bảng xếp hạng | Hiển thị 5 người có tổng điểm cao nhất và thứ hạng người dùng bằng `DENSE_RANK()` |
| SunAI – Hỏi bài | Gửi câu hỏi tới Gemini API và hiển thị phản hồi trong khung hội thoại |
| Trợ giúp | Màn hình hướng dẫn sử dụng giao diện học tập |

## Kiến trúc và quy trình

Ứng dụng tổ chức theo giao diện desktop kết hợp mã điều hướng và các truy vấn dữ liệu. SQL Server lưu thông tin người dùng và danh mục học tập; PDF nằm trên hệ thống tệp, không lưu nội dung PDF vào bảng SQL.

```mermaid
flowchart TD
    A[main.py] --> B[Đăng nhập / Đăng ký]
    B --> C[Trang chủ]
    C --> D[Học bài / Tìm kiếm]
    C --> E[Kiểm tra]
    C --> F[Hỏi bài]
    C --> G[Bảng xếp hạng]
    C --> H[Trợ giúp]
    B --> I[(SQL Server)]
    D --> I
    D --> J[Tài liệu PDF]
    E --> I
    G --> I
    F --> K[Gemini API]
```

| Thành phần | Công nghệ |
|---|---|
| Ngôn ngữ | Python |
| Giao diện | PyQt5, Qt Designer |
| Thư viện giao diện bổ sung | PyQtWebEngine (được import trong mã điều hướng) |
| Xử lý PDF | PyMuPDF / fitz |
| Lưu trữ, truy vấn | Microsoft SQL Server, pyodbc |
| Hỏi đáp | Google Gemini API qua google-generativeai |

## Dữ liệu thực tế

| Khối lớp | Chương trong SQL | Bài trong SQL | File PDF hiện có |
|---|---:|---:|---:|
| 10 | 10 | 28 | 39 |
| 11 | 9 | 31 | 30 |
| 12 | 6 | 17 | 19 |
| **Tổng** | **25** | **76** | **88** |

Các số liệu trên được đếm từ script SQL và thư mục tài liệu, không phải số liệu người dùng thực tế hay kết quả đánh giá. PDF gồm các bài riêng lẻ và một số tài liệu tổng hợp chương; số PDF không phải số bài học độc lập. Script SQL tạo 6 bảng, có 3 tài khoản mẫu, chưa chèn dữ liệu vào bảng `CauHoi` và có 76/76 bản ghi bài với `Link = NULL`. Bản Word chứa 80 dòng câu hỏi tham khảo thuộc 4 bài, được lưu trong [docs/111.docx](docs/111.docx) và chưa được nhập vào script chính.

## Cấu trúc mã nguồn

```text
SunMath/
├── main.py
├── requirements.txt
├── README.md
├── .gitignore
├── sunmath/
│   ├── main.py
│   ├── paths.py
│   ├── screens/
│   └── resources/
├── ui/
├── assets/
│   ├── bgr.qrc
│   └── images/
├── content/
│   ├── grade10/
│   │   ├── algebra/
│   │   └── geometry/
│   ├── grade11/
│   └── grade12/
├── database/
├── docs/
└── archive/
```

| Tệp/thư mục | Vai trò |
|---|---|
| [main.py](main.py) | Điểm chạy duy nhất được hỗ trợ |
| [requirements.txt](requirements.txt) | Danh sách thư viện cần cài |
| [.gitignore](.gitignore) | Bỏ qua cache, môi trường ảo, bí mật cấu hình, các file Word ngoài danh mục cho phép, ZIP và tệp tạm |
| [sunmath/](sunmath/README.md) | Điều hướng, xử lý đường dẫn, các màn hình |
| [sunmath/screens/](sunmath/screens/README.md) | Chi tiết từng module màn hình và nghiệp vụ |
| [sunmath/resources/](sunmath/resources/README.md) | Mã tài nguyên Qt đã biên dịch |
| [ui/](ui/README.md) | 12 file thiết kế giao diện |
| [assets/](assets/README.md) | QRC và hình ảnh |
| [content/](content/README.md) | Danh mục PDF theo khối/chương |
| [database/](database/README.md) | Schema, bảng, cấu hình và dữ liệu SQL |
| [docs/](docs/README.md) | Báo cáo đồ án và tài liệu câu hỏi Word |
| [archive/](archive/README.md) | Mã các phiên bản thử nghiệm, không phải điểm chạy chính |

## Cài đặt và chạy

Mã hiện dùng SQL Server với Windows Authentication, vì vậy **Windows là môi trường cấu hình thuận tiện nhất**. Trên macOS/Linux cần tự cấu hình SQL Server khả dụng, driver ODBC và phương thức xác thực tương ứng; không có đảm bảo chạy trực tiếp chỉ bằng pip.

### 1. Tải mã nguồn và thư viện (PowerShell)

```powershell
git clone https://github.com/ducquang2111/SunMath.git
cd SunMath
py -3 -m venv .venv
.\.venv\Scripts\python.exe -m pip install -r requirements.txt
```

### 2. Chuẩn bị SQL Server

- Cài SQL Server và driver ODBC thích hợp.
- Tạo database `TOANTHPT`, sau đó chạy [database/SQLQuery3.sql](database/SQLQuery3.sql) bằng công cụ hỗ trợ batch `GO`, ví dụ SSMS.
- Thay tên server và driver trong `sunmath/main.py`, `sunmath/screens/Trangchu.py`, `TracNghiemWindow.py` và `Bangxephang.py` thuộc thư mục screens. Mã có nhiều cấu hình server khác nhau; tất cả cần trỏ tới cùng database.
- Cập nhật `Bai.Link` bằng đường dẫn tương đối tính từ thư mục dự án hoặc đường dẫn tuyệt đối tới PDF. Thêm câu hỏi đã kiểm tra vào `CauHoi`.
- Dùng tài khoản thử nghiệm hoặc đăng ký tài khoản mới; không sử dụng mật khẩu thật.

Chi tiết: [hướng dẫn database](database/README.md).

### 3. Khởi chạy

```powershell
.\.venv\Scripts\python.exe main.py
```

### 4. Bật hỏi bài AI (tùy chọn)

```powershell
$env:GEMINI_API_KEY = "KHOA_API_CUA_BAN"
.\.venv\Scripts\python.exe main.py
```

Mã nguồn hiện gọi mô hình `gemini-1.5-flash`. Cần kiểm tra tính khả dụng của mô hình và phiên bản SDK với tài khoản Gemini; nếu không còn được hỗ trợ, đổi mô hình trong [Hoibai.py](sunmath/screens/Hoibai.py). Không đưa khóa API lên GitHub.

### 5. Quy trình demo

1. Đăng ký hoặc đăng nhập bằng dữ liệu test.
2. Chọn lớp và bài có đường dẫn PDF đã cấu hình.
3. Mở mục kiểm tra với bài có câu hỏi trong SQL, nộp bài để xem điểm.
4. Mở bảng xếp hạng để kiểm tra tổng điểm.
5. Nếu cấu hình Gemini hợp lệ, gửi một câu hỏi trong mục Hỏi bài.

## Giới hạn hiện tại

- Đây là đồ án desktop học tập, chưa phải hệ thống triển khai sản xuất. Mật khẩu lưu dạng trực tiếp trong bảng SQL; cần hash và tăng cường kiểm tra tài khoản trước khi sử dụng thực tế.
- Script SQL chưa cung cấp bộ câu hỏi sẵn để chạy quiz và còn nhiều liên kết PDF trống; không suy ra tất cả bài đã chạy được.
- Một truy vấn gợi ý tìm kiếm trong `Trangchu.py` còn thiếu mệnh đề `FROM` và có tham số không khớp; tìm kiếm bằng nút gửi ở mã điều hướng dùng truy vấn chính xác theo tên bài.
- API Gemini phụ thuộc khóa, kết nối mạng, hạn mức và mô hình khả dụng; câu trả lời AI cần được kiểm chứng.
- Hai file Word trong `docs/` được theo dõi; ZIP, cache, khóa API và các file bị `.gitignore` loại trừ không có trong bản clone. Các phiên bản archive không được hỗ trợ chạy trực tiếp.
- Việc sắp xếp thư mục được kiểm tra tĩnh; chưa xác nhận chạy toàn bộ GUI với SQL Server và API thật trong môi trường mới.
