import sys
import pyodbc
import random
import os
import fitz
import unicodedata
from PyQt5.QtWidgets import ( QApplication, QMainWindow, QPushButton, 
                          QMessageBox, QHBoxLayout, QLabel, QScrollArea, 
                          QWidget, QVBoxLayout, QListWidget, QListWidgetItem, QCompleter)
from PyQt5.QtWebEngineWidgets import QWebEngineView
from PyQt5.QtCore import QUrl, Qt, QStringListModel
from PyQt5 import QtCore
# Import các giao diện
from Dangnhap import Ui_MainWindow as Ui_DangNhap
from Dangky import Ui_MainWindow as Ui_DangKy
from Trangchu_Q import Ui_MainWindow as Ui_TrangChu
from Hocbailop10 import Ui_MainWindow as Ui_Hocbai10
from Hocbailop11 import Ui_MainWindow as Ui_Hocbai11
from Hocbailop12 import Ui_MainWindow as Ui_Hocbai12
from Kiemtra10 import Ui_MainWindow as Ui_Kiemtra10
from Kiemtra11 import Ui_MainWindow as Ui_Kiemtra11
from Kiemtra12 import Ui_MainWindow as Ui_Kiemtra12
from Hoibai import Ui_MainWindow as Ui_Hoibai
from Trogiup import Ui_MainWindow as Ui_Trogiup
from TracNghiemWindow import TracNghiemWindow

from Bangxephang import BangXepHangWindow

from PyQt5.QtGui import QPixmap, QImage, QFont
import bgr


def connect_db():
    return pyodbc.connect(
        "Driver={SQL Server};"
        "Server=ASUS-VIVOBOOK;"
        "Database=TOANTHPT;"
        "Trusted_Connection=yes;"
    )


class PDFViewerWindow(QMainWindow):
    def __init__(self, pdf_path):
        super().__init__()
        self.setWindowTitle("Xem bài học - SUNMATH")
        self.resize(1000, 800)

        scroll = QScrollArea()
        scroll.setWidgetResizable(True)

        container = QWidget()
        layout = QVBoxLayout(container)

        try:
            if not os.path.exists(pdf_path):
                raise FileNotFoundError("File không tồn tại.")

            doc = fitz.open(pdf_path)
            zoom = 1.6
            mat = fitz.Matrix(zoom, zoom)

            for page in doc:
                pix = page.get_pixmap(matrix=mat)  # để mặc định alpha=True

                # Tự động chọn định dạng ảnh phù hợp
                if pix.alpha:
                    img = QImage(pix.samples, pix.width, pix.height, pix.stride, QImage.Format_RGBA8888)
                else:
                    img = QImage(pix.samples, pix.width, pix.height, pix.stride, QImage.Format_RGB888)

                label = QLabel()
                label.setPixmap(QPixmap.fromImage(img))
                layout.addWidget(label)

            doc.close()

        except Exception as e:
            label = QLabel(f"<h3 style='color:red'>Lỗi đọc PDF: {e}</h3>")
            layout.addWidget(label)

        scroll.setWidget(container)
        self.setCentralWidget(scroll)


def open_pdf_from_db(mabai):
    try:
        conn = connect_db()
        cursor = conn.cursor()
        cursor.execute("SELECT Link FROM Bai WHERE MaBai = ?", (mabai,))
        result = cursor.fetchone()
        conn.close()

        if result and result[0]:
            pdf_path = result[0]
            viewer = PDFViewerWindow(pdf_path)
            viewer.show()
            globals().setdefault("__pdf_windows__", []).append(viewer)
        else:
            QMessageBox.warning(None, "Không tìm thấy", f"Không tìm thấy PDF cho mã bài: {mabai}")
    except Exception as e:
        QMessageBox.critical(None, "Lỗi", f"Lỗi khi mở PDF: {str(e)}")




class DangNhapScreen(QMainWindow):
    def __init__(self):
        super().__init__()
        self.ui = Ui_DangNhap()
        self.ui.setupUi(self)
        self.ui.loginButton.clicked.connect(self.login)
        self.ui.pushButton.clicked.connect(self.go_to_register)

    def login(self):
        username = self.ui.usernameInput.text()
        password = self.ui.passwordInput.text()

        conn = connect_db()
        cursor = conn.cursor()
        cursor.execute("SELECT * FROM TaiKhoan WHERE TenDangNhap = ? AND MatKhau = ?", (username, password))
        user = cursor.fetchone()
        conn.close()

        if user:
            self.trangchu = TrangChuScreen(username)
            self.trangchu.show()
            self.close()
        else:
            QMessageBox.warning(self, "Lỗi đăng nhập", "Sai tên đăng nhập hoặc mật khẩu!")

    def go_to_register(self):
        self.register = DangKyScreen()
        self.register.show()
        self.close()


class DangKyScreen(QMainWindow):
    def __init__(self):
        super().__init__()
        self.ui = Ui_DangKy()
        self.ui.setupUi(self)
        self.ui.loginButton.clicked.connect(self.register)
        self.ui.pushButton.clicked.connect(self.go_to_login)

    def register(self):
        username = self.ui.usernameInput.text()
        password = self.ui.passwordInput.text()
        email = self.ui.lineEdit.text()

        if not username or not password or not email:
            QMessageBox.warning(self, "Thiếu thông tin", "Vui lòng điền đầy đủ thông tin.")
            return

        conn = connect_db()
        cursor = conn.cursor()
        cursor.execute("SELECT MAX(MaTaiKhoan) FROM TaiKhoan")
        max_id = cursor.fetchone()[0]
        new_id = max_id + 1 if max_id else 1

        try:
            cursor.execute("""
                INSERT INTO TaiKhoan (MaTaiKhoan, TenDangNhap, MatKhau, Email, TongDiem, Hang)
                VALUES (?, ?, ?, ?, 0, NULL)
            """, (new_id, username, password, email))
            cursor.execute("INSERT INTO TaiKhoan_Lop (MaTaiKhoan, MaLop) VALUES (?, 'L10')", (new_id,))
            conn.commit()
            QMessageBox.information(self, "Thành công", "Đăng ký thành công!")
            self.go_to_login()
        except Exception as e:
            QMessageBox.critical(self, "Lỗi", f"Không thể đăng ký: {str(e)}")
            conn.rollback()
        finally:
            conn.close()

    def go_to_login(self):
        self.login = DangNhapScreen()
        self.login.show()
        self.close()
    
class TrangChuScreen(QMainWindow):
    def __init__(self, username):
        super().__init__()
        self.username = username
        self.ui = Ui_TrangChu()
        self.ui.setupUi(self)
        self.ui.Tcn.setText(username)
    
        self.ui.Hocbai.clicked.connect(lambda: self.open_window(Ui_Hocbai10, "hocbai"))
        self.ui.Kiemtra.clicked.connect(lambda: self.open_window(Ui_Kiemtra10, "kiemtra"))
        self.ui.Hoibai.clicked.connect(lambda: self.open_window(Ui_Hoibai, "hoibai"))
        self.ui.Trogiup.clicked.connect(lambda: self.open_window(Ui_Trogiup, "trogiup"))

        self.ui.pushButton_6.clicked.connect(lambda: self.open_window(Ui_Hocbai10, "hocbai"))
        self.ui.pushButton_7.clicked.connect(lambda: self.open_window(Ui_Hocbai11, "hocbai"))
        self.ui.pushButton_8.clicked.connect(lambda: self.open_window(Ui_Hocbai12, "hocbai"))
        self.ui.Avt.installEventFilter(self)

        # Tìm kiếm bài học
        self.load_autocomplete_data()
        self.ui.Timkiem.textChanged.connect(self.search)
        self.ui.GuiTK.clicked.connect(self.open_pdf_by_tenbai)
        self.search_results_list = QListWidget(self)
        self.search_results_list.setGeometry(270, 110, 460, 200)
        self.search_results_list.setFont(QFont("Arial", 9))
        self.search_results_list.setStyleSheet("""
            QListWidget {
                background-color: white;
                border: 1px solid #ccc;
                border-radius: 8px;
                padding: 4px;
            }
            QListWidget::item {
                padding: 6px;
            }
            QListWidget::item:hover {
                background-color: #e6f0ff;
            }
            QListWidget::item:selected {
                background-color: #cce0ff;
                font-weight: bold;
            }
        """)
        self.search_results_list.setVerticalScrollBarPolicy(Qt.ScrollBarAsNeeded)
        self.search_results_list.setHorizontalScrollBarPolicy(Qt.ScrollBarAsNeeded)
        self.search_results_list.hide()
        self.search_results_list.itemClicked.connect(self.select_search_result)
    def open_window(self, ui_class, giao_dien_goc):
        self.window = GenericWindow(ui_class, self.username, giao_dien_goc)
        self.window.show()
        self.close()

    def eventFilter(self, obj, event):
        if obj == self.ui.Avt and event.type() == QtCore.QEvent.Enter:
            self.bxh = BangXepHangWindow(self.username)
            self.bxh.show()
            return True
        return super().eventFilter(obj, event)
    
    def select_search_result(self, item):
        self.ui.Timkiem.setText(item.text())
        self.search_results_list.hide()
        self.open_pdf_by_tenbai()
     
    def load_autocomplete_data(self):
        try:
            conn = connect_db()
            cursor = conn.cursor()
            cursor.execute("SELECT DISTINCT TenBai FROM Bai")
            rows = cursor.fetchall()
            conn.close()
            suggestions = [row[0] for row in rows if row[0]]
            completer = QCompleter(suggestions)
            completer.setCaseSensitivity(Qt.CaseInsensitive)
            completer.setFilterMode(Qt.MatchContains)
            self.ui.Timkiem.setCompleter(completer)
        except Exception as e:
            print("Lỗi autocomplete:", e)

    def search(self):
        search_text = self.ui.Timkiem.text().strip()
        try:
            conn = connect_db()
            cursor = conn.cursor()
            cursor.execute("SELECT TenBai FROM Bai WHERE TenBai LIKE ?", ('%' + search_text + '%',))
            results = cursor.fetchall()
            conn.close()

    
            if results:
                
                for row in results:
                    self.search_results_list.addItem(row[0])
            else:
                self.search_results_list.hide()
        except Exception as e:
            print("Lỗi tìm kiếm:", e)
            self.search_results_list.hide()
    def open_pdf_by_tenbai(self):
        tenbai = self.ui.Timkiem.text().strip()
        if not tenbai:
            QMessageBox.warning(self, "Thiếu thông tin", "Vui lòng nhập tên bài học để tìm.")
            return

        try:
            conn = connect_db()
            cursor = conn.cursor()
            cursor.execute("SELECT Link FROM Bai WHERE TenBai = ?", (tenbai,))
            result = cursor.fetchone()
            conn.close()

            if result:
                pdf_path = result[0]
                viewer = PDFViewerWindow(pdf_path)
                viewer.show()
                globals().setdefault("__pdf_windows__", []).append(viewer)
            else:
                QMessageBox.warning(self, "Không tìm thấy", f"Không có bài học nào tên '{tenbai}'")
        except Exception as e:
            QMessageBox.critical(self, "Lỗi", f"Đã xảy ra lỗi khi mở bài học: {str(e)}")


class GenericWindow(QMainWindow):
    def __init__(self, ui_class, username, giao_dien_goc=None):
        super().__init__()
        self.username = username
        self.giao_dien_goc = giao_dien_goc
        self.ui = ui_class()
        self.ui.setupUi(self)
        self.ui.Avt.installEventFilter(self)
        
        # Nếu là giao diện trợ giúp thì gán nội dung vào label
        if self.giao_dien_goc == "trogiup" and hasattr(self.ui, "label"):
            self.ui.label.setText("""
                <h2 style='color:#2e86de'>🌞 SUNMATH - Ứng dụng học Toán THPT thông minh</h2>
                <p style='font-size:13pt;'>
                <b>SUNMATH</b> là ứng dụng học Toán dành cho học sinh lớp 10, 11, 12. Ứng dụng giúp bạn:
                </p>
                <ul style='font-size:12pt;'>
                    <li>📘 Học bài qua tài liệu PDF trực quan, rõ ràng</li>
                    <li>📝 Làm bài kiểm tra trắc nghiệm theo từng bài học</li>
                    <li>💬 Đặt câu hỏi và nhận giải đáp tức thì từ AI</li>
                    <li>🔍 Tìm kiếm nhanh bài học theo tên hoặc từ khóa</li>
                    <li>🏆 Xem bảng xếp hạng điểm số theo tài khoản</li>
                </ul>
                <p style='font-size:13pt;'>Trải nghiệm học tập hiệu quả và tiện lợi – chỉ có tại <b>SUNMATH</b>!</p>
            """)
            self.ui.label.setWordWrap(True)


        if hasattr(self.ui, "Tcn"):
            self.ui.Tcn.setText(username)

        if hasattr(self.ui, "Sunmath"):
            self.ui.Sunmath.clicked.connect(self.go_home)

        if hasattr(self.ui, "Hocbai"):
            self.ui.Hocbai.clicked.connect(lambda: self.switch(Ui_Hocbai10, "hocbai"))
        if self.giao_dien_goc == "hoibai" and hasattr(self.ui, "GuiBtn"):
            self.ui.GuiBtn.clicked.connect(self.ui.gui_cau_hoi)

        if hasattr(self.ui, "Kiemtra"):
            self.ui.Kiemtra.clicked.connect(lambda: self.switch(Ui_Kiemtra10, "kiemtra"))
        if hasattr(self.ui, "Hoibai"):
            self.ui.Hoibai.clicked.connect(lambda: self.switch(Ui_Hoibai, "hoibai"))
        if hasattr(self.ui, "Trogiup"):
            self.ui.Trogiup.clicked.connect(lambda: self.switch(Ui_Trogiup, "trogiup"))

        self.giao_dien_map = {
            "hocbai": {
                "Lop10": Ui_Hocbai10,
                "Lop11": Ui_Hocbai11,
                "Lop12": Ui_Hocbai12
            },
            "kiemtra": {
                "Lop10": Ui_Kiemtra10,
                "Lop11": Ui_Kiemtra11,
                "Lop12": Ui_Kiemtra12
            },
            "hoibai": {
                "Lop10": Ui_Hoibai,
                "Lop11": Ui_Hoibai,
                "Lop12": Ui_Hoibai
            },
            "trogiup": {
                "Lop10": Ui_Trogiup,
                "Lop11": Ui_Trogiup,
                "Lop12": Ui_Trogiup
            }
        }

        if hasattr(self.ui, "Lop10"):
            self.ui.Lop10.clicked.connect(lambda: self.switch_lop("Lop10"))
        if hasattr(self.ui, "Lop11"):
            self.ui.Lop11.clicked.connect(lambda: self.switch_lop("Lop11"))
        if hasattr(self.ui, "Lop12"):
            self.ui.Lop12.clicked.connect(lambda: self.switch_lop("Lop12"))

        # Tự động gán sự kiện mở PDF nếu là giao diện học bài
        if self.giao_dien_goc == "hocbai":
            self.attach_pdf_events()
        # Tự động gán sự kiện kiểm tra nếu là giao diện kiểm tra
        if self.giao_dien_goc == "kiemtra":
            self.attach_kiemtra_events()

    def attach_pdf_events(self):
        for btn in self.findChildren(QPushButton):
            mabai = btn.objectName()
            if mabai.startswith("L10_") or mabai.startswith("L11_") or mabai.startswith("L12_"):
                btn.clicked.connect(lambda _, m=mabai: open_pdf_from_db(m))
    
    def attach_kiemtra_events(self):
        for btn in self.findChildren(QPushButton):
            mabai = btn.objectName()
            if mabai.startswith("L10_") or mabai.startswith("L11_") or mabai.startswith("L12_"):
                btn.clicked.connect(lambda _, m=mabai: self.mo_bai_kiemtra(m))

    def mo_bai_kiemtra(self, mabai):
        self.trac_nghiem = TracNghiemWindow(mabai, self.username)
        self.trac_nghiem.show()

    def go_home(self):
        self.trangchu = TrangChuScreen(self.username)
        self.trangchu.show()
        self.close()

    def switch(self, ui_class, giao_dien_goc):
        self.next = GenericWindow(ui_class, self.username, giao_dien_goc)
        self.next.show()
        self.close()

    def switch_lop(self, lop_key):
        if self.giao_dien_goc and self.giao_dien_goc in self.giao_dien_map:
            lop_map = self.giao_dien_map[self.giao_dien_goc]
            if lop_key in lop_map:
                next_ui = lop_map[lop_key]
                self.next = GenericWindow(next_ui, self.username, self.giao_dien_goc)
                self.next.show()
                self.close()
    def eventFilter(self, obj, event):
        if obj == self.ui.Avt and event.type() == QtCore.QEvent.Enter:
            self.bxh = BangXepHangWindow(self.username)
            self.bxh.show()
            return True
        return super().eventFilter(obj, event)


if __name__ == "__main__":
    app = QApplication(sys.argv)
    window = DangNhapScreen()
    window.show()
    sys.exit(app.exec_())
