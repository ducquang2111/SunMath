# Mã nguồn SunMath

Package chứa mã khởi tạo, điều hướng và các cửa sổ ứng dụng. Chạy từ thư mục gốc bằng `python main.py`, không cần chạy từng file riêng lẻ.

| Thành phần | Chức năng |
|---|---|
| [main.py](main.py) | Kết nối SQL, điều khiển màn hình, đăng nhập/đăng ký, mở PDF, tìm bài và chuyển giữa các khối |
| [paths.py](paths.py) | Giữ đường dẫn hợp lệ, thử từ thư mục dự án, tìm PDF theo tên tệp cũ nếu kết quả duy nhất |
| [__init__.py](__init__.py) | Đánh dấu package Python |
| [screens/](screens/README.md) | Các màn hình và xử lý trắc nghiệm/xếp hạng/hỏi bài |
| [resources/](resources/README.md) | Tài nguyên Qt đã biên dịch |

## Các lớp và hàm chính

- `connect_db()`: kết nối database TOANTHPT qua ODBC.
- `PDFViewerWindow`: mở PDF bằng fitz, render thành pixmap để đọc theo vùng cuộn.
- `open_pdf_from_db(mabai)`: truy vấn cột Link theo mã bài, giữ tham chiếu cửa sổ PDF.
- `DangNhapScreen`: kiểm tra username/password, chuyển tới trang chủ.
- `DangKyScreen`: kiểm tra thông tin không trống, tạo mã tài khoản tiếp theo, lưu tài khoản và gán lớp L10.
- `TrangChuScreen`: liên kết các mục, tìm bài chính xác theo tên, mở bảng xếp hạng khi con trỏ vào avatar.
- `GenericWindow`: điều hướng, gán sự kiện nút theo mã bài L10_/L11_/L12_, mở trắc nghiệm hoặc PDF và chuyển lớp.

Mã hiện trộn xử lý nghiệp vụ và giao diện ở nhiều file. Khi mở rộng có thể tách lớp truy cập dữ liệu riêng, nhưng cấu trúc hiện tại giữ nguyên cách hoạt động của đồ án.
