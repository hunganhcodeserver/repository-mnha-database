-- =============================================
-- CSDL QUAN LY SINH VIEN
-- =============================================

create database if not exists QlSinhVien
character set utf8mb4
collate utf8mb4_unicode_ci;

use QlSinhVien;

-- =============================================
-- 1. TAO BANG DMKHOA
-- =============================================

create table DMKhoa (
    MaKhoa char(2) primary key,
    TenKhoa varchar(30) not null
);

-- =============================================
-- 2. TAO BANG DMMONHOC
-- =============================================

create table DMMonHoc (
    MaMH char(2) primary key,
    TenMH varchar(25) not null,
    SoTiet tinyint unsigned,
    GhiChu varchar(50)
);

-- =============================================
-- 3. TAO BANG DSSINHVIEN
-- =============================================

create table DSSinhVien (
    MaSV char(3) primary key,
    HoSV varchar(15) not null,
    TenSV varchar(7) not null,
    Phai varchar(7),
    NgaySinh datetime not null,
    NoiSinh varchar(20),
    MaKhoa char(2),
    HocBong float,

    constraint DMKhoa_MaKhoa_fk
    foreign key (MaKhoa)
    references DMKhoa(MaKhoa)
);

-- =============================================
-- 4. TAO BANG KETQUA
-- =============================================

create table KetQua (
    MaSV char(3) not null,
    MaMH char(2) not null,
    LanThi tinyint unsigned not null,
    Diem decimal(4,2),

    constraint KetQua_MaSV_MaMH_LanThi_pk
    primary key (MaSV, MaMH, LanThi),

    constraint DMMH_MaMH_fk
    foreign key (MaMH)
    references DMMonHoc(MaMH),

    constraint KetQua_MaSV_fk
    foreign key (MaSV)
    references DSSinhVien(MaSV)
);

-- =============================================
-- 5. THEM DU LIEU DMKHOA
-- =============================================

insert into DMKhoa (MaKhoa, TenKhoa) values
('AV', 'Anh Văn'),
('TH', 'Tin Học'),
('TR', 'Triết'),
('VL', 'Vật Lý');

-- =============================================
-- 6. THEM DU LIEU DMMONHOC
-- =============================================

insert into DMMonHoc (MaMH, TenMH, SoTiet, GhiChu) values
('01', 'Cơ Sở Dữ Liệu', 45, null),
('02', 'Trí Tuệ Nhân Tạo', 45, null),
('03', 'Truyền Tin', 45, null),
('04', 'Đồ Họa', 60, null),
('05', 'Văn Phạm', 60, null);

-- =============================================
-- 7. THEM DU LIEU DSSINHVIEN
-- =============================================

insert into DSSinhVien
(MaSV, HoSV, TenSV, Phai, NgaySinh, NoiSinh, MaKhoa, HocBong)
values
('A01', 'Nguyễn Thị', 'Hải', 'Nữ', '2006-02-23', 'Hà Nội', 'TH', 130000),
('A02', 'Trần Văn', 'Chính', 'Nam', '2005-12-24', 'Bình Định', 'VL', 150000),
('A03', 'Lê Thu Bạch', 'Yến', 'Nữ', '2006-02-21', 'TP Hồ Chí Minh', 'TH', 200000),
('A04', 'Trần Anh', 'Tuấn', 'Nam', '2007-12-20', 'Hà Nội', 'AV', 80000),
('A05', 'Hoàng Khánh', 'Ngọc', 'Nữ', '2005-11-10', 'Hà Nội', 'TH', 300000),
('B01', 'Trần Thanh', 'Mai', 'Nữ', '2008-08-12', 'Hải Phòng', 'TR', 0),
('B02', 'Trần Thị Thu', 'Thủy', 'Nữ', '2008-01-02', 'TP Hồ Chí Minh', 'AV', 0),
('B03', 'Trần Thị', 'Hiền', 'Nữ', '2001-01-01', 'Hà Nội', 'AV', null),
('B04', 'Lê Văn', 'Hùng', 'Nam', '2005-02-01', 'Hà Nội', 'AV', null),
('B05', 'Lê Quang', 'Hưng', 'Nam', '2002-01-01', 'TP Hồ Chí Minh', 'VL', null),
('B06', 'Nguyễn Mai', 'Hương', 'Nữ', '2007-01-01', 'Hưng Yên', 'TH', null),
('B07', 'Hoàng Thanh', 'Hằng', 'Nữ', '2004-02-02', 'Thái Nguyên', 'TH', null);

-- =============================================
-- 8. THEM DU LIEU KETQUA
-- =============================================

insert into KetQua (MaSV, MaMH, LanThi, Diem) values
('A01', '01', 1, 3.00),
('A01', '01', 2, 6.00),
('A01', '02', 2, 6.00),
('A01', '03', 1, 5.00),

('A02', '01', 1, 4.50),
('A02', '01', 2, 7.00),
('A02', '03', 1, 10.00),
('A02', '05', 1, 9.00),

('A03', '01', 1, 2.00),
('A03', '01', 2, 5.00),
('A03', '03', 1, 2.50),
('A03', '03', 2, 4.00),

('A04', '05', 2, 10.00),

('B01', '01', 1, 7.00),
('B01', '03', 1, 2.50),
('B01', '03', 2, 5.00),

('B02', '02', 1, 6.00),
('B02', '04', 1, 10.00);

-- =============================================
-- 9. KIEM TRA DU LIEU
-- =============================================

select * from DMKhoa;
select * from DMMonHoc;
select * from DSSinhVien;
select * from KetQua;