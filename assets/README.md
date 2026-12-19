# Tài nguyên giao diện

- [bgr.qrc](bgr.qrc): file khai báo Qt Resource Collection với prefix `newPrefix`; dùng alias để giữ URL tài nguyên cũ khi hình ảnh chuyển vào thư mục images.
- [images/](images/README.md): 18 hình ảnh (12 JPEG, 5 PNG, 1 WebP), gồm ảnh nền, avatar, ảnh khối lớp và hình phục vụ giao diện.
- Module biên dịch: [sunmath/resources/bgr.py](../sunmath/resources/bgr.py).
 
Không phải mọi ảnh trong images đều được liệt kê trong QRC. Chỉ ảnh được khai báo và biên dịch mới chắc chắn có thể được truy cập qua URL tài nguyên Qt.
