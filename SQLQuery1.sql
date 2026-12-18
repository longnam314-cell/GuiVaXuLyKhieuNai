
CREATE DATABASE QuanLyKhieuNai;
GO

USE QuanLyKhieuNai;
GO

USE QuanLyKhieuNai;
GO

-- 1. BANG KHACH HANG
CREATE TABLE KhachHang (
    MaKH INT IDENTITY(1,1) PRIMARY KEY,
    HoTen NVARCHAR(100) NOT NULL,
    Email VARCHAR(100),
    SDT VARCHAR(15)
);
GO

-- 2. BANG NHAN VIEN
CREATE TABLE NhanVien (
    MaNV INT IDENTITY(1,1) PRIMARY KEY,
    HoTen NVARCHAR(100) NOT NULL,
    ChucVu NVARCHAR(50),
    Email VARCHAR(100)
);
GO

-- 3. BANG KHIEU NAI
CREATE TABLE KhieuNai (
    MaKN INT IDENTITY(1,1) PRIMARY KEY,
    MaKH INT NOT NULL,
    MaNV INT NULL,
    NoiDung NVARCHAR(MAX) NOT NULL,
    NgayGui DATETIME DEFAULT GETDATE(),
    TrangThai NVARCHAR(50) DEFAULT N'Cho xu ly',

    FOREIGN KEY (MaKH) REFERENCES KhachHang(MaKH),
    FOREIGN KEY (MaNV) REFERENCES NhanVien(MaNV)
);
GO

-- 4. BANG PHAN HOI
CREATE TABLE PhanHoi (
    MaPH INT IDENTITY(1,1) PRIMARY KEY,
    MaKN INT NOT NULL,
    MaNV INT NOT NULL,
    NoiDung NVARCHAR(MAX),
    NgayTraLoi DATETIME DEFAULT GETDATE(),

    FOREIGN KEY (MaKN) REFERENCES KhieuNai(MaKN),
    FOREIGN KEY (MaNV) REFERENCES NhanVien(MaNV)
);
GO

USE QuanLyKhieuNai;
GO

INSERT INTO KhachHang (HoTen, Email, SDT)
VALUES
(N'Nguyen Van An', 'an@gmail.com', '0901234567'),
(N'Tran Thi Binh', 'binh@gmail.com', '0912345678');

INSERT INTO NhanVien (HoTen, ChucVu, Email)
VALUES
(N'Le Minh Tuan', N'Nhan vien CSKH', 'tuan@gmail.com'),
(N'Pham Thu Ha', N'Quan ly', 'ha@gmail.com');

INSERT INTO KhieuNai (MaKH, MaNV, NoiDung)
VALUES
(1, 1, N'Chua nhan duoc hang'),
(2, 2, N'San pham bi loi');

INSERT INTO PhanHoi (MaKN, MaNV, NoiDung)
VALUES
(1, 1, N'Don hang dang duoc kiem tra'),
(2, 2, N'Shop se ho tro doi san pham');
GO

SELECT * FROM KhachHang;
SELECT * FROM NhanVien;
SELECT * FROM KhieuNai;
SELECT * FROM PhanHoi;
