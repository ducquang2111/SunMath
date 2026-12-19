# Cơ sở dữ liệu SQL Server

[SQLQuery3.sql](SQLQuery3.sql) là script tạo schema và chèn dữ liệu của database TOANTHPT. Tạo database trước khi chạy vì script bắt đầu bằng USE [TOANTHPT].

## Schema

| Bảng | Khóa chính | Cột chính và vai trò |
|---|---|---|
| Lop | MaLop | Khoi – danh mục lớp 10, 11, 12 |
| Chuong | MaChuong | TenChuong, MaLop – chương thuộc lớp |
| Bai | MaBai | TenBai, MaChuong, Diem, Link – bài và đường dẫn PDF |
| CauHoi | MaCauHoi | NoiDung, DaA–DaD, DapAn, Diem, MaBai – câu hỏi trắc nghiệm |
| TaiKhoan | MaTaiKhoan | TenDangNhap, MatKhau, Email, TongDiem, Hang – tài khoản và điểm |
| TaiKhoan_Lop | MaTaiKhoan + MaLop | Liên kết nhiều-nhiều giữa tài khoản và lớp |

```mermaid
erDiagram
    LOP ||--o{ CHUONG : gom
    CHUONG ||--o{ BAI : gom
    BAI ||--o{ CAUHOI : gom
    TAIKHOAN ||--o{ TAIKHOAN_LOP : dang_ky
    LOP ||--o{ TAIKHOAN_LOP : thuoc
```

## Dữ liệu khởi tạo trong script

| Bảng | Số dòng INSERT |
|---|---:|
| Lop | 3 |
| Chuong | 25 |
| Bai | 76 |
| CauHoi | 0 |
| TaiKhoan | 3 |
| TaiKhoan_Lop | 0 |

Cả 76 bài có Link là NULL, vì vậy cần gán đường dẫn tới tài liệu PDF trước khi mở bài trong ứng dụng. Tài khoản trong script dành cho dữ liệu thử nghiệm. Không đưa thông tin đăng nhập thật vào script.

## Cấu hình chạy

1. Tạo database TOANTHPT trong SQL Server; chạy script bằng SSMS hoặc công cụ hỗ trợ GO.
2. Cài driver ODBC phù hợp và cập nhật Server/Driver/Authentication trong các module dùng pyodbc: main.py, Trangchu.py, TracNghiemWindow.py, Bangxephang.py thuộc package sunmath.
3. Gán đường dẫn PDF theo đúng mã bài, chẳng hạn:

```sql
UPDATE dbo.Bai
SET Link = N'content/grade11/L11_1/L11_1_Bai1.pdf'
WHERE MaBai = N'L11_1_Bai1';
```

4. Bổ sung dữ liệu CauHoi có MaBai hợp lệ, đáp án A/B/C/D, điểm phù hợp. Kiểm tra nội dung trước khi nhập; file Word [111.docx](../docs/111.docx) chứa câu lệnh INSERT tham khảo nhưng chưa phải script chạy kèm repository.
5. Kiểm tra số bản ghi và các link bằng SELECT.

```sql
SELECT MaChuong, COUNT(*) AS SoBai
FROM dbo.Bai GROUP BY MaChuong;

SELECT MaBai, TenBai FROM dbo.Bai
WHERE Link IS NULL OR Link = N'';

SELECT MaBai, COUNT(*) AS SoCau FROM dbo.CauHoi
GROUP BY MaBai;
```

## Lưu ý bảo mật và nghiệp vụ

Ứng dụng dùng pyodbc với tham số ở các truy vấn chính. Mã đăng nhập so sánh MatKhau trực tiếp, chưa hash; không dùng database này làm hệ thống sản xuất. Bảng xếp hạng tính từ TongDiem bằng DENSE_RANK, không phụ thuộc hoàn toàn vào cột Hang lưu sẵn. Mỗi lần hoàn thành một màn hình quiz được cộng điểm, chưa có bảng lưu lịch sử lượt thi.
