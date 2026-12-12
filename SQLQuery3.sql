USE [TOANTHPT]
GO
/****** Object:  Table [dbo].[Bai]    Script Date: 5/12/2025 5:08:59 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[Bai](
	[MaBai] [nvarchar](20) NOT NULL,
	[TenBai] [nvarchar](100) NULL,
	[MaChuong] [nvarchar](20) NULL,
	[Diem] [int] NULL,
	[Link] [nvarchar](max) NULL,
PRIMARY KEY CLUSTERED 
(
	[MaBai] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY] TEXTIMAGE_ON [PRIMARY]
GO
/****** Object:  Table [dbo].[CauHoi]    Script Date: 5/12/2025 5:08:59 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[CauHoi](
	[MaCauHoi] [nvarchar](20) NOT NULL,
	[NoiDung] [nvarchar](max) NULL,
	[DaA] [nvarchar](255) NULL,
	[DaB] [nvarchar](255) NULL,
	[DaC] [nvarchar](255) NULL,
	[DaD] [nvarchar](255) NULL,
	[DapAn] [char](1) NULL,
	[Diem] [int] NULL,
	[MaBai] [nvarchar](20) NULL,
PRIMARY KEY CLUSTERED 
(
	[MaCauHoi] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY] TEXTIMAGE_ON [PRIMARY]
GO
/****** Object:  Table [dbo].[Chuong]    Script Date: 5/12/2025 5:08:59 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[Chuong](
	[MaChuong] [nvarchar](20) NOT NULL,
	[TenChuong] [nvarchar](100) NULL,
	[MaLop] [nvarchar](20) NULL,
PRIMARY KEY CLUSTERED 
(
	[MaChuong] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO
/****** Object:  Table [dbo].[Lop]    Script Date: 5/12/2025 5:08:59 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[Lop](
	[MaLop] [nvarchar](20) NOT NULL,
	[Khoi] [nvarchar](10) NULL,
PRIMARY KEY CLUSTERED 
(
	[MaLop] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO
/****** Object:  Table [dbo].[TaiKhoan]    Script Date: 5/12/2025 5:08:59 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[TaiKhoan](
	[MaTaiKhoan] [int] NOT NULL,
	[TenDangNhap] [nvarchar](50) NULL,
	[MatKhau] [nvarchar](50) NULL,
	[Email] [nvarchar](100) NULL,
	[TongDiem] [float] NULL,
	[Hang] [int] NULL,
PRIMARY KEY CLUSTERED 
(
	[MaTaiKhoan] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO
/****** Object:  Table [dbo].[TaiKhoan_Lop]    Script Date: 5/12/2025 5:08:59 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[TaiKhoan_Lop](
	[MaTaiKhoan] [int] NOT NULL,
	[MaLop] [nvarchar](20) NOT NULL,
PRIMARY KEY CLUSTERED 
(
	[MaTaiKhoan] ASC,
	[MaLop] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO
INSERT [dbo].[Bai] ([MaBai], [TenBai], [MaChuong], [Diem], [Link]) VALUES (N'L10_1_Bai1', N'Bài 1. Mệnh đề', N'L10_1', 0, NULL)
GO
INSERT [dbo].[Bai] ([MaBai], [TenBai], [MaChuong], [Diem], [Link]) VALUES (N'L10_1_Bai2', N'Bai 2. Tập hợp', N'L10_1', 0, NULL)
GO
INSERT [dbo].[Bai] ([MaBai], [TenBai], [MaChuong], [Diem], [Link]) VALUES (N'L10_1_Bai3', N'Bài 3. Các phép toán trên tập hợp', N'L10_1', 0, NULL)
GO
INSERT [dbo].[Bai] ([MaBai], [TenBai], [MaChuong], [Diem], [Link]) VALUES (N'L10_2_Bai1', N'Bài 1. Giá trị lượng giác của một góc từ 0° đến 180°', N'L10_2', 0, NULL)
GO
INSERT [dbo].[Bai] ([MaBai], [TenBai], [MaChuong], [Diem], [Link]) VALUES (N'L10_2_Bai2', N'Bài 2. Hệ bất phương trình bậc nhất hai ẩn', N'L10_2', 0, NULL)
GO
INSERT [dbo].[Bai] ([MaBai], [TenBai], [MaChuong], [Diem], [Link]) VALUES (N'L10_3_Bai1', N'Bài 1. Hàm số và đồ thị', N'L10_3', 0, NULL)
GO
INSERT [dbo].[Bai] ([MaBai], [TenBai], [MaChuong], [Diem], [Link]) VALUES (N'L10_3_Bai2', N'Bài 2. Hàm số bậc hai', N'L10_3', 0, NULL)
GO
INSERT [dbo].[Bai] ([MaBai], [TenBai], [MaChuong], [Diem], [Link]) VALUES (N'L10_4_Bai2', N'Bài 2. Định lí côsin và định lí sin', N'L10_4', 0, NULL)
GO
INSERT [dbo].[Bai] ([MaBai], [TenBai], [MaChuong], [Diem], [Link]) VALUES (N'L10_4_Bai3', N'Bài 3. Giải tam giác và ứng dụng thực tế.', N'L10_4', 0, NULL)
GO
INSERT [dbo].[Bai] ([MaBai], [TenBai], [MaChuong], [Diem], [Link]) VALUES (N'L10_5_Bai1', N'Bài 1. Khái niệm vectơ', N'L10_5', 0, NULL)
GO
INSERT [dbo].[Bai] ([MaBai], [TenBai], [MaChuong], [Diem], [Link]) VALUES (N'L10_5_Bai2', N'Bài 2. Tổng và hiệu của hai vectơ', N'L10_5', 0, NULL)
GO
INSERT [dbo].[Bai] ([MaBai], [TenBai], [MaChuong], [Diem], [Link]) VALUES (N'L10_5_Bai3', N'Bài 3. Tích của một số với một vectơ', N'L10_5', 0, NULL)
GO
INSERT [dbo].[Bai] ([MaBai], [TenBai], [MaChuong], [Diem], [Link]) VALUES (N'L10_5_Bai4', N'Bài 4. Tích vô hướng của hai vectơ', N'L10_5', 0, NULL)
GO
INSERT [dbo].[Bai] ([MaBai], [TenBai], [MaChuong], [Diem], [Link]) VALUES (N'L10_6_Bai1', N'Bài 1. Số gần đúng và sai số', N'L10_6', 0, NULL)
GO
INSERT [dbo].[Bai] ([MaBai], [TenBai], [MaChuong], [Diem], [Link]) VALUES (N'L10_6_Bai2', N'Bài 2. Mô tả và biểu diễn dữ liệu trên các bảng và biểu đồ', N'L10_6', 0, NULL)
GO
INSERT [dbo].[Bai] ([MaBai], [TenBai], [MaChuong], [Diem], [Link]) VALUES (N'L10_6_Bai3', N'Bài 3. Các số đặc trưng đo xu thế trung tâm của mẫu số liệu', N'L10_6', 0, NULL)
GO
INSERT [dbo].[Bai] ([MaBai], [TenBai], [MaChuong], [Diem], [Link]) VALUES (N'L10_6_Bai4', N'Bài 4. Các số đặc trưng đo mức độ phân tán của mẫu số liệu', N'L10_6', 0, NULL)
GO
INSERT [dbo].[Bai] ([MaBai], [TenBai], [MaChuong], [Diem], [Link]) VALUES (N'L10_7_Bai1', N'Bài 1. Dấu của tam thức bậc hai', N'L10_7', 0, NULL)
GO
INSERT [dbo].[Bai] ([MaBai], [TenBai], [MaChuong], [Diem], [Link]) VALUES (N'L10_7_Bai2', N'Bài 2. Giải bất phương trình bậc hai một ẩn', N'L10_7', 0, NULL)
GO
INSERT [dbo].[Bai] ([MaBai], [TenBai], [MaChuong], [Diem], [Link]) VALUES (N'L10_7_Bai3', N'Bài 3. Phương trình quy về phương trình bậc hai', N'L10_7', 0, NULL)
GO
INSERT [dbo].[Bai] ([MaBai], [TenBai], [MaChuong], [Diem], [Link]) VALUES (N'L10_8_Bai1', N'Bài 1. Quy tắc cộng và quy tắc nhân', N'L10_8', 0, NULL)
GO
INSERT [dbo].[Bai] ([MaBai], [TenBai], [MaChuong], [Diem], [Link]) VALUES (N'L10_8_Bai2', N'Bài 2. Hoán vị, chỉnh hợp và tổ hợp', N'L10_8', 0, NULL)
GO
INSERT [dbo].[Bai] ([MaBai], [TenBai], [MaChuong], [Diem], [Link]) VALUES (N'L10_8_Bai3', N'Bài 3. Nhị thức Newton', N'L10_8', 0, NULL)
GO
INSERT [dbo].[Bai] ([MaBai], [TenBai], [MaChuong], [Diem], [Link]) VALUES (N'L10_9_Bai1', N'Bài 1. Toạ độ của vectơ', N'L10_9', 0, NULL)
GO
INSERT [dbo].[Bai] ([MaBai], [TenBai], [MaChuong], [Diem], [Link]) VALUES (N'L10_9_Bai2', N'Bài 2. Đường thẳng trong mặt phẳng toạ độ.
', N'L10_9', 0, NULL)
GO
INSERT [dbo].[Bai] ([MaBai], [TenBai], [MaChuong], [Diem], [Link]) VALUES (N'L10_9_Bai3', N'Bài 3. Đường tròn trong mặt phẳng toạ độ.
', N'L10_9', 0, NULL)
GO
INSERT [dbo].[Bai] ([MaBai], [TenBai], [MaChuong], [Diem], [Link]) VALUES (N'L10_9_Bai4', N'Bài 4. Ba đường conic trong mặt phẳng toạ độ', N'L10_9', 0, NULL)
GO
INSERT [dbo].[Bai] ([MaBai], [TenBai], [MaChuong], [Diem], [Link]) VALUES (N'L10_M_Bai1', N'Bài 1. Không gian mẫu và biến cố', N'L10_10', 0, NULL)
GO
INSERT [dbo].[Bai] ([MaBai], [TenBai], [MaChuong], [Diem], [Link]) VALUES (N'L11_1_Bai1', N'Bài 1. Góc lượng giác', N'L11_1', 0, NULL)
GO
INSERT [dbo].[Bai] ([MaBai], [TenBai], [MaChuong], [Diem], [Link]) VALUES (N'L11_1_Bai2', N'Bài 2. Giá trị lượng giác của một góc lượng giác.
', N'L11_1', 0, NULL)
GO
INSERT [dbo].[Bai] ([MaBai], [TenBai], [MaChuong], [Diem], [Link]) VALUES (N'L11_1_Bai3', N'Bài 3. Các công thức lượng giác.', N'L11_1', 0, NULL)
GO
INSERT [dbo].[Bai] ([MaBai], [TenBai], [MaChuong], [Diem], [Link]) VALUES (N'L11_1_Bai4', N'Bài 4. Hàm số lượng giác và đồ thị', N'L11_1', 0, NULL)
GO
INSERT [dbo].[Bai] ([MaBai], [TenBai], [MaChuong], [Diem], [Link]) VALUES (N'L11_1_Bai5', N'Bài 5. Phương trình lượng giác cơ bản', N'L11_1', 0, NULL)
GO
INSERT [dbo].[Bai] ([MaBai], [TenBai], [MaChuong], [Diem], [Link]) VALUES (N'L11_2_Bai1', N'Bài 1. Dãy số', N'L11_2', 0, NULL)
GO
INSERT [dbo].[Bai] ([MaBai], [TenBai], [MaChuong], [Diem], [Link]) VALUES (N'L11_2_Bai2', N'Bài 2. Cấp số cộng', N'L11_2', 0, NULL)
GO
INSERT [dbo].[Bai] ([MaBai], [TenBai], [MaChuong], [Diem], [Link]) VALUES (N'L11_2_Bai3', N'Bài 3. Cấp số nhân', N'L11_2', 0, NULL)
GO
INSERT [dbo].[Bai] ([MaBai], [TenBai], [MaChuong], [Diem], [Link]) VALUES (N'L11_3_Bai1', N'Bài 1. Giới hạn của dãy số', N'L11_3', 0, NULL)
GO
INSERT [dbo].[Bai] ([MaBai], [TenBai], [MaChuong], [Diem], [Link]) VALUES (N'L11_3_Bai2', N'Bài 2. Giới hạn của hàm số', N'L11_3', 0, NULL)
GO
INSERT [dbo].[Bai] ([MaBai], [TenBai], [MaChuong], [Diem], [Link]) VALUES (N'L11_3_Bai3', N'Bài 3. Hàm số liên tục', N'L11_3', 0, NULL)
GO
INSERT [dbo].[Bai] ([MaBai], [TenBai], [MaChuong], [Diem], [Link]) VALUES (N'L11_4_Bai1', N'Bài 1. Điểm, đường thẳng và mặt phẳng trong không gian', N'L11_4', 0, NULL)
GO
INSERT [dbo].[Bai] ([MaBai], [TenBai], [MaChuong], [Diem], [Link]) VALUES (N'L11_4_Bai2', N'Bài 2. Hai đường thẳng song song', N'L11_4', 0, NULL)
GO
INSERT [dbo].[Bai] ([MaBai], [TenBai], [MaChuong], [Diem], [Link]) VALUES (N'L11_4_Bai3', N'Bài 3. Đường thẳng và mặt phẳng song song', N'L11_4', 0, NULL)
GO
INSERT [dbo].[Bai] ([MaBai], [TenBai], [MaChuong], [Diem], [Link]) VALUES (N'L11_4_Bai4', N'Bài 4. Hai mặt phẳng song song.
', N'L11_4', 0, NULL)
GO
INSERT [dbo].[Bai] ([MaBai], [TenBai], [MaChuong], [Diem], [Link]) VALUES (N'L11_4_Bai5', N'Bài 5. Phép chiếu song song', N'L11_4', 0, NULL)
GO
INSERT [dbo].[Bai] ([MaBai], [TenBai], [MaChuong], [Diem], [Link]) VALUES (N'L11_5_Bai1', N'Bài 1. Số trung bình và mốt của mẫu số liệu ghép nhóm', N'L11_5', 0, NULL)
GO
INSERT [dbo].[Bai] ([MaBai], [TenBai], [MaChuong], [Diem], [Link]) VALUES (N'L11_5_Bai2', N'Bài 2. Trung vị và tứ phân vị của mẫu số liệu ghép nhóm', N'L11_5', 0, NULL)
GO
INSERT [dbo].[Bai] ([MaBai], [TenBai], [MaChuong], [Diem], [Link]) VALUES (N'L11_6_Bai1', N'Bài 1. Phép tính luỹ thừa', N'L11_6', 0, NULL)
GO
INSERT [dbo].[Bai] ([MaBai], [TenBai], [MaChuong], [Diem], [Link]) VALUES (N'L11_6_Bai2', N'Bài 2. Phép tính lôgarit', N'L11_6', 0, NULL)
GO
INSERT [dbo].[Bai] ([MaBai], [TenBai], [MaChuong], [Diem], [Link]) VALUES (N'L11_6_Bai3', N'Bài 3. Hàm số mũ. Hàm số lôgarit', N'L11_6', 0, NULL)
GO
INSERT [dbo].[Bai] ([MaBai], [TenBai], [MaChuong], [Diem], [Link]) VALUES (N'L11_6_Bai4', N'Bài 4. Phương trình, bất phương trình mũ và lôgarit', N'L11_6', 0, NULL)
GO
INSERT [dbo].[Bai] ([MaBai], [TenBai], [MaChuong], [Diem], [Link]) VALUES (N'L11_7_Bai1', N'Bài 1. Đạo hàm', N'L11_7', 0, NULL)
GO
INSERT [dbo].[Bai] ([MaBai], [TenBai], [MaChuong], [Diem], [Link]) VALUES (N'L11_7_Bai2', N'Bài 2. Các quy tắc tính đạo hàm', N'L11_7', 0, NULL)
GO
INSERT [dbo].[Bai] ([MaBai], [TenBai], [MaChuong], [Diem], [Link]) VALUES (N'L11_8_Bai1', N'Bài 1. Hai đường thẳng vuông góc', N'L11_8', 0, NULL)
GO
INSERT [dbo].[Bai] ([MaBai], [TenBai], [MaChuong], [Diem], [Link]) VALUES (N'L11_8_Bai2', N'Bài 2. Đường thăng vuông góc với mặt phẳng', N'L11_8', 0, NULL)
GO
INSERT [dbo].[Bai] ([MaBai], [TenBai], [MaChuong], [Diem], [Link]) VALUES (N'L11_8_Bai3', N'Bài 3. Hai mặt phẳng vuông góc', N'L11_8', 0, NULL)
GO
INSERT [dbo].[Bai] ([MaBai], [TenBai], [MaChuong], [Diem], [Link]) VALUES (N'L11_8_Bai4', N'Bài 4. Khoảng cách trong không gian', N'L11_8', 0, NULL)
GO
INSERT [dbo].[Bai] ([MaBai], [TenBai], [MaChuong], [Diem], [Link]) VALUES (N'L11_8_Bai5', N'Bài 5. Góc giữa đường thẳng và mặt phẳng. Góc nhị diện', N'L11_8', 0, NULL)
GO
INSERT [dbo].[Bai] ([MaBai], [TenBai], [MaChuong], [Diem], [Link]) VALUES (N'L11_9_Bai1', N'Bài 1. Biến cố giao và quy tắc nhân xác suất', N'L11_9', 0, NULL)
GO
INSERT [dbo].[Bai] ([MaBai], [TenBai], [MaChuong], [Diem], [Link]) VALUES (N'L11_9_Bai2', N'Bài 2. Biến cố hợp và quy tắc cộng xác suất', N'L11_9', 0, NULL)
GO
INSERT [dbo].[Bai] ([MaBai], [TenBai], [MaChuong], [Diem], [Link]) VALUES (N'L12_1_Bai1', N'Bài 1. Tính đơn điệu và cực trị của hàm số', N'L12_1', 0, NULL)
GO
INSERT [dbo].[Bai] ([MaBai], [TenBai], [MaChuong], [Diem], [Link]) VALUES (N'L12_1_Bai2', N'Bài 2. Giá trị lớn nhất, giá trị nhỏ nhất của hàm số', N'L12_1', 0, NULL)
GO
INSERT [dbo].[Bai] ([MaBai], [TenBai], [MaChuong], [Diem], [Link]) VALUES (N'L12_1_Bai3', N'Bài 3. Đường tiệm cận của đồ thị hàm số', N'L12_1', 0, NULL)
GO
INSERT [dbo].[Bai] ([MaBai], [TenBai], [MaChuong], [Diem], [Link]) VALUES (N'L12_1_Bai4', N'Bài 4. Khảo sát và vẽ đồ thị một số hàm số cơ bản', N'L12_1', 0, NULL)
GO
INSERT [dbo].[Bai] ([MaBai], [TenBai], [MaChuong], [Diem], [Link]) VALUES (N'L12_2_Bai1', N'Bài 1. Vectơ và các phép toán trong không gian', N'L12_2', 0, NULL)
GO
INSERT [dbo].[Bai] ([MaBai], [TenBai], [MaChuong], [Diem], [Link]) VALUES (N'L12_2_Bai2', N'Bài 2. Toạ độ của vectơ trong không gian ', N'L12_2', 0, NULL)
GO
INSERT [dbo].[Bai] ([MaBai], [TenBai], [MaChuong], [Diem], [Link]) VALUES (N'L12_2_Bai3', N'Bài 3. Biểu thức toạ độ của các phép toán vectơ', N'L12_2', 0, NULL)
GO
INSERT [dbo].[Bai] ([MaBai], [TenBai], [MaChuong], [Diem], [Link]) VALUES (N'L12_3_Bai1', N'Bài 1. Khoảng biến thiên và khoảng tứ phân vị của mẫu số liệu ghép nhóm', N'L12_3', 0, NULL)
GO
INSERT [dbo].[Bai] ([MaBai], [TenBai], [MaChuong], [Diem], [Link]) VALUES (N'L12_3_Bai2', N'Bài 2. Phương sai và độ lệch chuẩn của mẫu số liệu ghép nhóm', N'L12_3', 0, NULL)
GO
INSERT [dbo].[Bai] ([MaBai], [TenBai], [MaChuong], [Diem], [Link]) VALUES (N'L12_4_Bai1', N'Bài 1. Nguyên hàm', N'L12_4', 0, NULL)
GO
INSERT [dbo].[Bai] ([MaBai], [TenBai], [MaChuong], [Diem], [Link]) VALUES (N'L12_4_Bai2', N'Bài 2. Tích phân', N'L12_4', 0, NULL)
GO
INSERT [dbo].[Bai] ([MaBai], [TenBai], [MaChuong], [Diem], [Link]) VALUES (N'L12_4_Bai3', N'Bài 3. Ứng dụng hình học của tích phân', N'L12_4', 0, NULL)
GO
INSERT [dbo].[Bai] ([MaBai], [TenBai], [MaChuong], [Diem], [Link]) VALUES (N'L12_5_Bai1', N'Bài 1. Phương trình mặt phẳng', N'L12_5', 0, NULL)
GO
INSERT [dbo].[Bai] ([MaBai], [TenBai], [MaChuong], [Diem], [Link]) VALUES (N'L12_5_Bai2', N'Bài 2. Phương trình đường thẳng trong không gian', N'L12_5', 0, NULL)
GO
INSERT [dbo].[Bai] ([MaBai], [TenBai], [MaChuong], [Diem], [Link]) VALUES (N'L12_5_Bai3', N'Bài 3. Phương trình mặt cầu ', N'L12_5', 0, NULL)
GO
INSERT [dbo].[Bai] ([MaBai], [TenBai], [MaChuong], [Diem], [Link]) VALUES (N'L12_6_Bai1', N'Bài 1. Xác suất có điều kiện', N'L12_6', 0, NULL)
GO
INSERT [dbo].[Bai] ([MaBai], [TenBai], [MaChuong], [Diem], [Link]) VALUES (N'L12_6_Bai2', N'Bài 2. Công thức xác suất toàn phần và công thức Bayes ', N'L12_6', 0, NULL)
GO
INSERT [dbo].[Chuong] ([MaChuong], [TenChuong], [MaLop]) VALUES (N'L10_1', N'Chương I. MỆNH ĐỀ VÀ TẬP HỢP
', N'L10')
GO
INSERT [dbo].[Chuong] ([MaChuong], [TenChuong], [MaLop]) VALUES (N'L10_10', N'Chương X. XÁC SUẤT', N'L10')
GO
INSERT [dbo].[Chuong] ([MaChuong], [TenChuong], [MaLop]) VALUES (N'L10_2', N'Chương II. BẤT PHƯƠNG TRÌNH VÀ HỆ BẤT PHƯƠNG TRÌNH BẬC NHẤT HAI ẨN', N'L10')
GO
INSERT [dbo].[Chuong] ([MaChuong], [TenChuong], [MaLop]) VALUES (N'L10_3', N'Chương III.
 HÀM SỐ BẬC HAI VÀ ĐỒ THỊ
', N'L10')
GO
INSERT [dbo].[Chuong] ([MaChuong], [TenChuong], [MaLop]) VALUES (N'L10_4', N'Chương IV. HỆ THỨC LƯỢNG TRONG TAM GIÁC', N'L10')
GO
INSERT [dbo].[Chuong] ([MaChuong], [TenChuong], [MaLop]) VALUES (N'L10_5', N'Chương V. VECTƠ', N'L10')
GO
INSERT [dbo].[Chuong] ([MaChuong], [TenChuong], [MaLop]) VALUES (N'L10_6', N'Chương VI. THỐNG KÊ', N'L10')
GO
INSERT [dbo].[Chuong] ([MaChuong], [TenChuong], [MaLop]) VALUES (N'L10_7', N'Chương VII. BẤT PHƯƠNG TRÌNH BẬC HAI MỘT ẨN', N'L10')
GO
INSERT [dbo].[Chuong] ([MaChuong], [TenChuong], [MaLop]) VALUES (N'L10_8', N'Chương VIII. ĐẠI SỐ TỔ HỢP', N'L10')
GO
INSERT [dbo].[Chuong] ([MaChuong], [TenChuong], [MaLop]) VALUES (N'L10_9', N'Chương IX. PHƯƠNG PHÁP TOẠ ĐỘ TRONG MẶT PHẲNG', N'L10')
GO
INSERT [dbo].[Chuong] ([MaChuong], [TenChuong], [MaLop]) VALUES (N'L11_1', N'Chương I. HÀM SỐ LƯỢNG GIÁC VÀ PHƯƠNG TRÌNH LƯỢNG GIÁC', N'L11')
GO
INSERT [dbo].[Chuong] ([MaChuong], [TenChuong], [MaLop]) VALUES (N'L11_2', N'Chương II. DÃY SỐ. CẤP SỐ CỘNG. CẤP SỐ NHÂN', N'L11')
GO
INSERT [dbo].[Chuong] ([MaChuong], [TenChuong], [MaLop]) VALUES (N'L11_3', N'Chương III. GIỚI HẠN. HÀM SỐ LIÊN TỤC', N'L11')
GO
INSERT [dbo].[Chuong] ([MaChuong], [TenChuong], [MaLop]) VALUES (N'L11_4', N'Chương IV. ĐƯỜNG THẲNG VÀ MẶT PHẲNG. QUAN HỆ SONG SONG TRONG KHÔNG GIAN', N'L11')
GO
INSERT [dbo].[Chuong] ([MaChuong], [TenChuong], [MaLop]) VALUES (N'L11_5', N'Chương V. CÁC SỐ ĐẶC TRƯNG ĐO XU THẾ TRUNG TÂM CHO MẪU SỐ LIỆU GHÉP NHÓM', N'L11')
GO
INSERT [dbo].[Chuong] ([MaChuong], [TenChuong], [MaLop]) VALUES (N'L11_6', N'Chương VI. HÀM SỐ MŨ VÀ HÀM SỐ LÔGARIT', N'L11')
GO
INSERT [dbo].[Chuong] ([MaChuong], [TenChuong], [MaLop]) VALUES (N'L11_7', N'Chương VII. ĐẠO HÀM', N'L11')
GO
INSERT [dbo].[Chuong] ([MaChuong], [TenChuong], [MaLop]) VALUES (N'L11_8', N'Chương VIII. QUAN HỆ VUÔNG GÓC TRONG KHÔNG GIAN', N'L11')
GO
INSERT [dbo].[Chuong] ([MaChuong], [TenChuong], [MaLop]) VALUES (N'L11_9', N'Chương IX. XÁC SUẤT', N'L11')
GO
INSERT [dbo].[Chuong] ([MaChuong], [TenChuong], [MaLop]) VALUES (N'L12_1', N'Chương I. ỨNG DỤNG ĐẠO HÀM ĐỂ KHẢO SÁT HÀM SỐ ', N'L12')
GO
INSERT [dbo].[Chuong] ([MaChuong], [TenChuong], [MaLop]) VALUES (N'L12_2', N'Chương II. VECTƠ VÀ HỆ TOẠ ĐỘ TRONG KHÔNG GIAN', N'L12')
GO
INSERT [dbo].[Chuong] ([MaChuong], [TenChuong], [MaLop]) VALUES (N'L12_3', N'Chương III. CÁC SỐ ĐẶC TRƯNG ĐO MỨC ĐỘ PHÂN TÁN CHO MẪU SỐ LIỆU GHÉP NHÓM', N'L12')
GO
INSERT [dbo].[Chuong] ([MaChuong], [TenChuong], [MaLop]) VALUES (N'L12_4', N'Chương IV. NGUYÊN HÀM. TÍCH PHÂN', N'L12')
GO
INSERT [dbo].[Chuong] ([MaChuong], [TenChuong], [MaLop]) VALUES (N'L12_5', N'Chương V. PHƯƠNG TRÌNH MẶT PHẲNG, ĐƯỜNG THẲNG, MẶT CẦU', N'L12')
GO
INSERT [dbo].[Chuong] ([MaChuong], [TenChuong], [MaLop]) VALUES (N'L12_6', N'Chương VI. XÁC SUẤT CÓ ĐIỀU KIỆN', N'L12')
GO
INSERT [dbo].[Lop] ([MaLop], [Khoi]) VALUES (N'L10', N'10')
GO
INSERT [dbo].[Lop] ([MaLop], [Khoi]) VALUES (N'L11', N'11')
GO
INSERT [dbo].[Lop] ([MaLop], [Khoi]) VALUES (N'L12', N'12')
GO
INSERT [dbo].[TaiKhoan] ([MaTaiKhoan], [TenDangNhap], [MatKhau], [Email], [TongDiem], [Hang]) VALUES (1, N'Quốc Kỳ', N'123', N'quocky123', 0, NULL)
GO
INSERT [dbo].[TaiKhoan] ([MaTaiKhoan], [TenDangNhap], [MatKhau], [Email], [TongDiem], [Hang]) VALUES (2, N'Đức Quang', N'456', N'ducquang456', 0, NULL)
GO
INSERT [dbo].[TaiKhoan] ([MaTaiKhoan], [TenDangNhap], [MatKhau], [Email], [TongDiem], [Hang]) VALUES (3, N'Hiếu Ngân', N'789', N'hieungan789', 0, NULL)
GO
ALTER TABLE [dbo].[Bai] ADD  DEFAULT ((0)) FOR [Diem]
GO
ALTER TABLE [dbo].[CauHoi] ADD  DEFAULT ((0)) FOR [Diem]
GO
ALTER TABLE [dbo].[TaiKhoan] ADD  DEFAULT ((0)) FOR [TongDiem]
GO
ALTER TABLE [dbo].[Bai]  WITH CHECK ADD FOREIGN KEY([MaChuong])
REFERENCES [dbo].[Chuong] ([MaChuong])
GO
ALTER TABLE [dbo].[CauHoi]  WITH CHECK ADD FOREIGN KEY([MaBai])
REFERENCES [dbo].[Bai] ([MaBai])
GO
ALTER TABLE [dbo].[Chuong]  WITH CHECK ADD FOREIGN KEY([MaLop])
REFERENCES [dbo].[Lop] ([MaLop])
GO
ALTER TABLE [dbo].[TaiKhoan_Lop]  WITH CHECK ADD FOREIGN KEY([MaLop])
REFERENCES [dbo].[Lop] ([MaLop])
GO
ALTER TABLE [dbo].[TaiKhoan_Lop]  WITH CHECK ADD FOREIGN KEY([MaTaiKhoan])
REFERENCES [dbo].[TaiKhoan] ([MaTaiKhoan])
GO
ALTER TABLE [dbo].[Bai]  WITH CHECK ADD CHECK  (([Diem]<=(200)))
GO
