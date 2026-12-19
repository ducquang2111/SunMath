# Giao diện Qt Designer

Mở các file dưới đây bằng Qt Designer. Đây là XML thiết kế bố cục, widget, button, label và tài nguyên; file Python tương ứng có thể chứa thêm nghiệp vụ.

| File UI | Vai trò / mã Python tương ứng |
|---|---|
| [Bangxephang.ui](Bangxephang.ui) | [Bangxephang.py](../sunmath/screens/Bangxephang.py) – Giao diện bảng điểm + lớp BangXepHangWindow; lấy top 5 theo TongDiem và tính hạng người dùng bằng DENSE_RANK(). |
| [Dangky.ui](Dangky.ui) | [Dangky.py](../sunmath/screens/Dangky.py) – Giao diện nhập tên đăng nhập, mật khẩu, email; nghiệp vụ ghi SQL nằm ở DangKyScreen. |
| [Dangnhap.ui](Dangnhap.ui) | [Dangnhap.py](../sunmath/screens/Dangnhap.py) – Khởi tạo giao diện ô username/password và nút đăng nhập; kiểm tra tài khoản thực hiện ở main.py. |
| [Hocbailop10.ui](Hocbailop10.ui) | [Hocbailop10.py](../sunmath/screens/Hocbailop10.py) – Danh mục nút học Toán 10 theo chương và bài; mã nút được main.py dùng truy vấn PDF. |
| [Hocbailop11.ui](Hocbailop11.ui) | [Hocbailop11.py](../sunmath/screens/Hocbailop11.py) – Danh mục giao diện học Toán 11, các nút theo mã bài L11_. |
| [Hocbailop12.ui](Hocbailop12.ui) | [Hocbailop12.py](../sunmath/screens/Hocbailop12.py) – Danh mục giao diện học Toán 12, các nút theo mã bài L12_. |
| [Hoibai.ui](Hoibai.ui) | [Hoibai.py](../sunmath/screens/Hoibai.py) – Giao diện SunAI; gui_cau_hoi lấy input, gọi Gemini, hiển thị câu hỏi/phản hồi hoặc lỗi. Đọc GEMINI_API_KEY từ môi trường. |
| [Kiemtra10.ui](Kiemtra10.ui) | [Kiemtra10.py](../sunmath/screens/Kiemtra10.py) – Danh mục chọn bài kiểm tra lớp 10; không tự chấm bài. |
| [Kiemtra11.ui](Kiemtra11.ui) | [Kiemtra11.py](../sunmath/screens/Kiemtra11.py) – Danh mục chọn bài kiểm tra lớp 11; chuyển mã bài cho TracNghiemWindow. |
| [Kiemtra12.ui](Kiemtra12.ui) | [Kiemtra12.py](../sunmath/screens/Kiemtra12.py) – Danh mục chọn bài kiểm tra lớp 12; chuyển mã bài cho TracNghiemWindow. |
| [Trangchu.ui](Trangchu.ui) | [Trangchu.py](../sunmath/screens/Trangchu.py) – Trang chủ dựng nhóm nút theo khối, ô tìm kiếm và gợi ý; có các hàm create_button, load_autocomplete_data, search, select_search_result. Truy vấn search còn thiếu FROM và tham số chưa khớp. |
| [Trogiup.ui](Trogiup.ui) | [Trogiup.py](../sunmath/screens/Trogiup.py) – Giao diện trợ giúp của ứng dụng. |
 
QRC tham chiếu `../assets/bgr.qrc`. Không ghi đè file Python hoạt động khi dùng pyuic5: sinh ra file tạm rồi tích hợp thay đổi, đặc biệt với Hoibai, Bangxephang và Trangchu. Mã chính import tài nguyên qua `sunmath.resources.bgr`.
