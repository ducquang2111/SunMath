# Tài nguyên Qt đã biên dịch

- [bgr.py](bgr.py): module do Qt resource compiler tạo, chứa dữ liệu ảnh được nhúng để truy cập theo URL `:/newPrefix/...`.
- [__init__.py](__init__.py): đánh dấu package.
- Nguồn khai báo nằm trong [assets/bgr.qrc](../../assets/bgr.qrc).

Khi đổi ảnh hoặc QRC, từ thư mục gốc có thể tái tạo bằng công cụ đi kèm PyQt5:

```bash
pyrcc5 assets/bgr.qrc -o sunmath/resources/bgr.py
```

Giữ nguyên alias và prefix để không làm hỏng các URL hiện có trong mã UI. Không chỉnh sửa dữ liệu nhị phân nhúng bằng tay.
