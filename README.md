# SunMath

SunMath là ứng dụng desktop hỗ trợ học Toán THPT cho học sinh lớp 10, 11 và 12. Ứng dụng tổ chức nội dung theo khối, chương và bài, để học sinh có thể tra cứu lý thuyết, làm trắc nghiệm và theo dõi điểm tích lũy trong cùng một giao diện.

## Tính năng

- **Học theo khối lớp** với danh mục bài học, tìm kiếm theo tên bài và mở tài liệu PDF trong ứng dụng.
- **Luyện tập trắc nghiệm** với câu hỏi lấy từ cơ sở dữ liệu theo từng bài. Ứng dụng chấm bài và cập nhật điểm.
- **Tài khoản và xếp hạng** cho phép đăng ký, đăng nhập, xem điểm tích lũy và vị trí trên bảng xếp hạng.
- **Hỏi bài với Gemini** qua màn hình nhập câu hỏi. Tính năng này cần khóa API và một mô hình Gemini còn được hỗ trợ.

## Công nghệ

| Thành phần | Công nghệ |
| --- | --- |
| Giao diện desktop | Python, PyQt5, Qt Designer, Qt WebEngine |
| Hiển thị tài liệu | PyMuPDF |
| Tài khoản, bài học, câu hỏi và điểm | Microsoft SQL Server, pyodbc |
| Hỏi đáp Toán | Google Gemini API |

## Cấu trúc dự án

| Tệp hoặc thư mục | Nội dung |
| --- | --- |
| [main.py](main.py) | Điểm khởi chạy, màn hình đăng nhập và điều hướng ứng dụng |
| [SQLQuery3.sql](SQLQuery3.sql) | Cấu trúc bảng và dữ liệu mẫu cho cơ sở dữ liệu |
| [TracNghiemWindow.py](TracNghiemWindow.py) | Tải câu hỏi, chấm trắc nghiệm và lưu điểm |
| [Bangxephang.py](Bangxephang.py) | Hiển thị điểm và thứ hạng |
| [Hoibai.py](Hoibai.py) | Màn hình hỏi bài và tích hợp Gemini |
| [bgr.qrc](bgr.qrc), [bgr.py](bgr.py) và các tệp `.ui` | Tài nguyên ảnh và giao diện Qt |
| [L11/](L11/), [L12/](L12/) và các thư mục lý thuyết | Tài liệu PDF đi kèm |

## Cài đặt và chạy trên Windows

### 1. Tải mã nguồn và cài thư viện

Mở PowerShell. Bạn cần có Git, Python 3 và trình điều khiển ODBC cho SQL Server.

```powershell
git clone https://github.com/ducquang2111/SunMath.git
cd SunMath
py -3 -m venv .venv
.\.venv\Scripts\python.exe -m pip install PyQt5 PyQtWebEngine PyMuPDF pyodbc google-generativeai
```

### 2. Cấu hình SQL Server

1. Tạo cơ sở dữ liệu tên `TOANTHPT` trên SQL Server rồi chạy [SQLQuery3.sql](SQLQuery3.sql) bằng SQL Server Management Studio hoặc công cụ SQL tương đương.
2. Cập nhật giá trị `Server` trong các tệp [main.py](main.py), [Trangchu.py](Trangchu.py), [TracNghiemWindow.py](TracNghiemWindow.py) và [Bangxephang.py](Bangxephang.py) thành tên SQL Server của bạn. Nếu tên trình điều khiển ODBC khác `SQL Server`, cập nhật cả giá trị `Driver`. Chuỗi kết nối hiện dùng xác thực Windows.
3. Để mở PDF cho một bài, điền đường dẫn đến tệp có sẵn trên máy ở cột `Link` của bảng `Bai`. Để chạy trắc nghiệm, bổ sung câu hỏi vào bảng `CauHoi` với mã bài tương ứng. Script tạo bảng câu hỏi và chưa nạp câu hỏi mẫu.

Script có tài khoản mẫu để dùng với cơ sở dữ liệu thử nghiệm.

### 3. Khởi chạy ứng dụng

```powershell
.\.venv\Scripts\python.exe main.py
```

Từ màn hình đăng nhập, bạn có thể đăng ký tài khoản rồi chọn khối lớp để mở bài học hoặc làm trắc nghiệm.

### 4. Bật tính năng Hỏi bài nếu cần

Đặt biến môi trường sau trong cùng cửa sổ PowerShell trước khi chạy ứng dụng. Thay giá trị minh họa bằng khóa API của bạn.

```powershell
$env:GEMINI_API_KEY = "KHOA_API_CUA_BAN"
.\.venv\Scripts\python.exe main.py
```

Mã nguồn hiện gọi `gemini-1.5-flash`. Nếu API báo mô hình không còn khả dụng, hãy chọn một mô hình còn được hỗ trợ cho tài khoản của bạn và cập nhật tên mô hình trong [Hoibai.py](Hoibai.py). [Danh sách mô hình Gemini](https://ai.google.dev/gemini-api/docs/models).
