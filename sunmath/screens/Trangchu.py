from PyQt5 import QtCore, QtGui, QtWidgets
from PyQt5.QtCore import Qt
from PyQt5.QtGui import QFont
import pyodbc
from PyQt5.QtWidgets import (
    QApplication, QMainWindow, QMessageBox, QScrollArea,
    QLabel, QVBoxLayout, QWidget, QPushButton
)
class Ui_MainWindow(object):
    def setupUi(self, MainWindow):
        MainWindow.setObjectName("MainWindow")
        MainWindow.resize(1001, 663)
        MainWindow.setStyleSheet("background-color: rgb(255, 255, 255);")

        self.centralwidget = QtWidgets.QWidget(MainWindow)

        # Thanh tiêu đề
        self.widget = QtWidgets.QWidget(self.centralwidget)
        self.widget.setGeometry(QtCore.QRect(0, -50, 1001, 111))
        self.widget.setStyleSheet("background-color: rgb(77, 77, 239);")

        self.Timkiem = QtWidgets.QLineEdit(self.widget)
        self.Timkiem.setGeometry(QtCore.QRect(290, 61, 391, 41))
        font = QtGui.QFont()
        font.setPointSize(11)
        font.setBold(True)
        self.Timkiem.setFont(font)
        self.Timkiem.setStyleSheet("color: white; border-radius: 13px; border: 2px solid #2c3e50;")
        self.Timkiem.setPlaceholderText(" Tìm kiếm bài học, bài tập,...")

        self.GuiTK = QtWidgets.QPushButton(self.widget)
        self.GuiTK.setGeometry(QtCore.QRect(720, 61, 51, 41))
        font = QtGui.QFont()
        font.setPointSize(13)
        font.setBold(False)
        font.setWeight(50)
        self.GuiTK.setFont(font)
        self.GuiTK.setCursor(QtGui.QCursor(QtCore.Qt.PointingHandCursor))
        self.GuiTK.setStyleSheet("color: rgb(255, 255, 255);\n"
                                 " color: white; \n"
                                 "  border-radius: 13px;\n"
                                 "border-color: rgb(85, 85, 0);\n"
                                 "  border: 2px solid white; ")
        self.GuiTK.setObjectName("GuiTK")

        self.search_results_list = QtWidgets.QListWidget(self.centralwidget)
        self.search_results_list.setGeometry(QtCore.QRect(250, 120, 550, 220))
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
        self.search_results_list.setVerticalScrollBarPolicy(Qt.ScrollBarAlwaysOff)
        self.search_results_list.setHorizontalScrollBarPolicy(Qt.ScrollBarAlwaysOff)
        self.Avt = QtWidgets.QPushButton(self.widget)
        self.Avt.setGeometry(QtCore.QRect(880, 60, 41, 41))
        self.Avt.setStyleSheet("border-image: url(:/newPrefix/avatar-trang-4.jpg); border-radius: 20px;")

        self.Tcn = QtWidgets.QLabel(self.widget)
        self.Tcn.setGeometry(QtCore.QRect(930, 70, 61, 21))
        self.Tcn.setFont(QtGui.QFont("Calibri", 10))
        self.Tcn.setStyleSheet("color: white;")
        self.Tcn.setText("Quốc Kỳ")

        self.Sunmath = QtWidgets.QPushButton(self.widget)
        self.Sunmath.setGeometry(QtCore.QRect(70, 60, 211, 41))
        font.setPointSize(18)
        font.setBold(True)
        self.Sunmath.setFont(font)
        self.Sunmath.setStyleSheet("color: white; border-radius: 10px;")
        self.Sunmath.setText("SUNMATH")

        # Các nút vào lớp 10-11-12
        self.pushButton_6 = self.create_button(self.centralwidget, QtCore.QRect(60, 240, 260, 260), ":/newPrefix/10.jpg")
        self.pushButton_7 = self.create_button(self.centralwidget, QtCore.QRect(370, 240, 260, 260), ":/newPrefix/11.jpg")
        self.pushButton_8 = self.create_button(self.centralwidget, QtCore.QRect(680, 240, 260, 260), ":/newPrefix/12.jpg")

        # Nhóm menu chức năng
        self.groupBox = QtWidgets.QGroupBox(self.centralwidget)
        self.groupBox.setGeometry(QtCore.QRect(-10, 60, 1021, 61))
        self.groupBox.setFont(QtGui.QFont("Calibri", 12, QtGui.QFont.Bold))
        self.groupBox.setStyleSheet("border-radius: 10px;")

        self.Hocbai = self.create_group_button(self.groupBox, QtCore.QRect(180, 10, 131, 31), "📘HỌC BÀI")
        self.Hoibai = self.create_group_button(self.groupBox, QtCore.QRect(370, 10, 101, 28), "💬 HỎI BÀI")

        self.Kiemtra = self.create_group_button(self.groupBox, QtCore.QRect(560, 10, 121, 28), "📝KIỂM TRA")
        self.Trogiup = self.create_group_button(self.groupBox, QtCore.QRect(730, 10, 121, 28), "❓TRỢ GIÚP")

        self.backgr = QtWidgets.QLabel(self.centralwidget)
        self.backgr.setGeometry(QtCore.QRect(0, 120, 1001, 511))
        self.backgr.setStyleSheet("border-image: url(:/newPrefix/7.jpg);")

        self.widget.raise_()
        self.pushButton_6.raise_()
        self.pushButton_7.raise_()
        self.pushButton_8.raise_()
        self.groupBox.raise_()


        MainWindow.setCentralWidget(self.centralwidget)
        self.menubar = QtWidgets.QMenuBar(MainWindow)
        MainWindow.setMenuBar(self.menubar)
        self.statusbar = QtWidgets.QStatusBar(MainWindow)
        MainWindow.setStatusBar(self.statusbar)

        self.retranslateUi(MainWindow)
        QtCore.QMetaObject.connectSlotsByName(MainWindow)

        # Gợi ý & Tìm kiếm
        self.Timkiem.textChanged.connect(self.search)
        self.search_results_list.itemClicked.connect(self.select_search_result)
        self.load_autocomplete_data()

    def create_button(self, parent, geometry, image_path):
        btn = QtWidgets.QPushButton(parent)
        btn.setGeometry(geometry)
        btn.setStyleSheet(f"border-image: url({image_path}); border-radius: 13px; border: 6px solid #2c3e50;")
        btn.setText("")
        return btn

    def create_group_button(self, parent, geometry, text):
        btn = QtWidgets.QPushButton(parent)
        btn.setGeometry(geometry)
        btn.setFont(QtGui.QFont("Calibri", 12, QtGui.QFont.Bold))
        btn.setStyleSheet("border-radius: 10px;")
        btn.setText(text)
        return btn

    def retranslateUi(self, MainWindow):
        _translate = QtCore.QCoreApplication.translate
        MainWindow.setWindowTitle(_translate("MainWindow", "Trang Chủ"))
        self.Tcn.setText(_translate("MainWindow", "Quốc Kỳ"))
        self.Sunmath.setText(_translate("MainWindow", "SUNMATH"))
        self.Hocbai.setText(_translate("MainWindow", "📘HỌC BÀI"))
        self.GuiTK.setText(_translate("MainWindow", "🔍"))
        self.Hoibai.setText(_translate("MainWindow", "💬 HỎI BÀI"))
        self.Kiemtra.setText(_translate("MainWindow", "📝KIỂM TRA"))
        self.Trogiup.setText(_translate("MainWindow", "❓TRỢ GIÚP"))

    def load_autocomplete_data(self):
        try:
            conn = pyodbc.connect(
                'DRIVER={SQL Server};'
                'SERVER=DESKTOP-RDIM15K\\MSSQ;'
                'DATABASE=TOANTHPT;'
                'Trusted_Connection=yes;'
            )
            cursor = conn.cursor()
            cursor.execute("""
               
                SELECT DISTINCT TenBai FROM Bai
            """)
            rows = cursor.fetchall()
            conn.close()

            suggestions = [row[0] for row in rows if row[0]]
            completer = QtWidgets.QCompleter(suggestions)
            completer.setCaseSensitivity(Qt.CaseInsensitive)
            completer.setFilterMode(Qt.MatchContains)
            self.Timkiem.setCompleter(completer)
        except Exception as e:
            print("Lỗi khi tải dữ liệu gợi ý:", e)

    def search(self):
        search_text = self.Timkiem.text().strip()
        if search_text:
            try:
                conn = pyodbc.connect(
                    'DRIVER={SQL Server};'
                    'SERVER=DESKTOP-RDIM15K\\MSSQ;'
                    'DATABASE=TOANTHPT;'
                    'Trusted_Connection=yes;'
                )
                cursor = conn.cursor()
                cursor.execute(""" 
                    SELECT TenBai 
                    WHERE TenBai LIKE ?
                """, ('%' + search_text + '%', '%' + search_text + '%'))
                results = cursor.fetchall()
                conn.close()
                self.search_results_list.clear()
                for row in results:
                    self.search_results_list.addItem(f"{row[0]} - {row[1]}")
            except Exception as e:
                pass

    def select_search_result(self, item):
            # Lấy tên bài học từ item đã được chọn
            selected_text = item.text()