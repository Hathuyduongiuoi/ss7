CREATE TABLE DanhMuc (
    MaDM INT PRIMARY KEY,
    TenDM NVARCHAR(100),
    MoTa NVARCHAR(255)
);


CREATE TABLE SanPham (
    MaSP INT PRIMARY KEY,
    TenSP NVARCHAR(100),
    Gia INT,
    MaDM INT,
    TrangThai NVARCHAR(50),
    FOREIGN KEY (MaDM) REFERENCES DanhMuc(MaDM)
);


INSERT INTO DanhMuc (MaDM, TenDM, MoTa) VALUES
(1, 'Điện thoại', 'Các sản phẩm điện thoại di động'),
(2, 'Laptop', 'Máy tính xách tay'),
(3, 'Phụ kiện', 'Phụ kiện công nghệ');

INSERT INTO SanPham (MaSP, TenSP, Gia, MaDM, TrangThai) VALUES
(101, 'iPhone 14', 22000000, 1, 'Còn hàng'),
(102, 'Samsung Galaxy S23', 18000000, 1, 'Còn hàng'),
(103, 'MacBook Air M2', 280000,1,'Còn hàng');