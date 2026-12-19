# Các màn hình và chức năng

| Tệp | Vai trò thực tế |
|---|---|
| [Dangnhap.py](Dangnhap.py) | Khởi tạo giao diện ô username/password và nút đăng nhập; kiểm tra tài khoản thực hiện ở main.py. |
| [Dangky.py](Dangky.py) | Giao diện nhập tên đăng nhập, mật khẩu, email; nghiệp vụ ghi SQL nằm ở DangKyScreen. |
| [Trangchu.py](Trangchu.py) | Trang chủ dựng nhóm nút theo khối, ô tìm kiếm và gợi ý; có các hàm create_button, load_autocomplete_data, search, select_search_result. Truy vấn search còn thiếu FROM và tham số chưa khớp. |
| [Hocbailop10.py](Hocbailop10.py) | Danh mục nút học Toán 10 theo chương và bài; mã nút được main.py dùng truy vấn PDF. |
| [Hocbailop11.py](Hocbailop11.py) | Danh mục giao diện học Toán 11, các nút theo mã bài L11_. |
| [Hocbailop12.py](Hocbailop12.py) | Danh mục giao diện học Toán 12, các nút theo mã bài L12_. |
| [Kiemtra10.py](Kiemtra10.py) | Danh mục chọn bài kiểm tra lớp 10; không tự chấm bài. |
| [Kiemtra11.py](Kiemtra11.py) | Danh mục chọn bài kiểm tra lớp 11; chuyển mã bài cho TracNghiemWindow. |
| [Kiemtra12.py](Kiemtra12.py) | Danh mục chọn bài kiểm tra lớp 12; chuyển mã bài cho TracNghiemWindow. |
| [Hoibai.py](Hoibai.py) | Giao diện SunAI; gui_cau_hoi lấy input, gọi Gemini, hiển thị câu hỏi/phản hồi hoặc lỗi. Đọc GEMINI_API_KEY từ môi trường. |
| [Trogiup.py](Trogiup.py) | Giao diện trợ giúp của ứng dụng. |
| [TracNghiemWindow.py](TracNghiemWindow.py) | Tải tối đa 20 câu theo MaBai bằng ORDER BY NEWID(), render bốn lựa chọn, chấm theo DapAn/Diem, cộng TongDiem và khóa nút nộp bài sau khi nộp. |
| [Bangxephang.py](Bangxephang.py) | Giao diện bảng điểm + lớp BangXepHangWindow; lấy top 5 theo TongDiem và tính hạng người dùng bằng DENSE_RANK(). |
| [__init__.py](__init__.py) | Đánh dấu package screens. |
 
## Luồng kiểm tra và chấm điểm

1. Mã điều hướng gán sự kiện cho nút bài kiểm tra.
2. TracNghiemWindow truy vấn CauHoi bằng MaBai (tối đa 20).
3. Người dùng chọn A/B/C/D, bấm Nộp bài; đáp án đúng được đánh dấu xanh, sai đỏ.
4. Điểm đúng cộng theo cột Diem, cập nhật TaiKhoan.TongDiem.
5. Bảng xếp hạng sắp theo TongDiem; DENSE_RANK cho phép đồng hạng.

Các file được sinh từ Qt Designer có `setupUi` và `retranslateUi`, một số file chứa logic bổ sung. Không ghi đè trực tiếp bằng pyuic5 nếu chưa sao lưu phần xử lý viết tay.
