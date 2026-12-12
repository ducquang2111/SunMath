import random
from PyQt5.QtWidgets import (QMainWindow, QWidget, QVBoxLayout, QLabel,
                             QPushButton, QScrollArea, QButtonGroup, QRadioButton, QMessageBox, QApplication)
from PyQt5.QtCore import Qt
import pyodbc
import sys

class TracNghiemWindow(QMainWindow):
    def __init__(self, ma_bai, username):
        super().__init__()
        self.setWindowTitle("Kiểm tra trắc nghiệm")
        self.resize(1000, 800)

        self.setStyleSheet("""
            background-color: #f9f9f9;
            font-family: 'Segoe UI';
            font-size: 20px;
        """)

        self.ma_bai = ma_bai
        self.username = username
        self.conn = self.connect_db()
        self.questions = self.load_questions()
        self.user_answers = {}

        scroll = QScrollArea()
        scroll.setWidgetResizable(True)

        container = QWidget()
        self.layout = QVBoxLayout(container)

        self.render_questions()

        self.submit_button = QPushButton("Nộp bài")
        self.submit_button.setStyleSheet("""
            QPushButton {
                background-color: #1a73e8;
                color: white;
                border-radius: 6px;
                padding: 8px 16px;
                font-size: 15px;
            }
            QPushButton:hover {
                background-color: #0c59d7;
            }
        """)
        self.submit_button.clicked.connect(self.submit_exam)
        self.layout.addWidget(self.submit_button)

        scroll.setWidget(container)
        self.setCentralWidget(scroll)

    def connect_db(self):
        return pyodbc.connect(
            "Driver={SQL Server};"
            "Server=ASUS-VIVOBOOK;"
            "Database=TOANTHPT;"
            "Trusted_Connection=yes;"
        )

    def load_questions(self):
        cursor = self.conn.cursor()
        cursor.execute("SELECT TOP 20 * FROM CauHoi WHERE MaBai = ? ORDER BY NEWID()", (self.ma_bai,))
        return cursor.fetchall()

    def render_questions(self):
        self.button_groups = []
        for idx, question in enumerate(self.questions):
            ma_cau, noidung, daA, daB, daC, daD, dapan, diem, _ = question

            label = QLabel(f"<b style='color:#333;font-size:20px'>Câu {idx + 1}:</b> {noidung}")
            label.setWordWrap(True)
            label.setStyleSheet("""
                background-color: #ffffff;
                border: 1px solid #ddd;
                border-radius: 8px;
                padding: 10px;
                margin-top: 12px;
            """)
            self.layout.addWidget(label)

            group = QButtonGroup(self)
            for opt, text in zip(['A', 'B', 'C', 'D'], [daA, daB, daC, daD]):
                btn = QRadioButton(f"{opt}. {text}")
                group.addButton(btn)
                btn.setObjectName(opt)
                btn.setStyleSheet("""
                    QRadioButton {
                        padding-left: 10px;
                        spacing: 10px;
                        font-size: 20px;
                        background-color: transparent;
                    }
                    QRadioButton:hover {
                        color: #1a73e8;
                    }
                """)
                self.layout.addWidget(btn)
            self.button_groups.append((ma_cau, group, dapan, diem))

    def submit_exam(self):
        total_score = 0
        for ma_cau, group, correct_answer, diem in self.button_groups:
            selected_btn = group.checkedButton()
            if selected_btn:
                user_choice = selected_btn.objectName()
                self.user_answers[ma_cau] = user_choice
                if user_choice.strip().upper() == str(correct_answer).strip().upper():
                    total_score += diem
                    selected_btn.setStyleSheet("color: green; font-weight: bold;")
                else:
                    selected_btn.setStyleSheet("color: red; font-weight: bold;")
                    for btn in group.buttons():
                        if btn.objectName() == correct_answer.strip().upper():
                            btn.setStyleSheet("color: green; font-weight: bold;")
            else:
                for btn in group.buttons():
                    if btn.objectName() == correct_answer.strip().upper():
                        btn.setStyleSheet("color: green; font-weight: bold;")

        self.update_total_score(total_score)
        QMessageBox.information(self, "Kết quả", f"Bạn đã đạt được {total_score} điểm")
        self.submit_button.setEnabled(False)

    def update_total_score(self, score):
        cursor = self.conn.cursor()
        cursor.execute("UPDATE TaiKhoan SET TongDiem = ISNULL(TongDiem, 0) + ? WHERE TenDangNhap = ?", (score, self.username))
        self.conn.commit()


if __name__ == "__main__":
    app = QApplication(sys.argv)
    window = TracNghiemWindow("L10_1_Bai1", "Quốc Kỳ")
    window.show()
    sys.exit(app.exec_())
