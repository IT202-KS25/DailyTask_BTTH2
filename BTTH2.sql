CREATE database BOOK_WORM;
USE BOOK_WORM;

-- DROP DATABASE BOOK_WORM;

CREATE Table authors (
	id Int Primary key auto_increment,
    full_name Varchar(255) Not Null,
    birth_year Year Not Null,
    nationality Varchar(100) Not Null
);

CREATE Table books (
	id Int primary key auto_increment,
    book_name Varchar(255) Not Null,
    category Varchar(255) Not Null,
    author_id Int Not Null,
    price Decimal(18, 2) Not Null Default 0 Check (price >= 0) ,
    publish_year Year,
    Foreign Key (author_id) References authors(id) On Delete Cascade
);

CREATE Table customers (
	id Int primary key auto_increment,
    full_name Varchar(255) Not Null,
    email Varchar(255) Not null Unique,
    phone Varchar(15) Not Null Unique,
    registration_date Timestamp default current_timestamp
);

Insert Into authors (full_name, birth_year, nationality)
Values 
('Nguyễn Nhật Ánh', 1955, 'Việt Nam'),
('Eiichiro Oda', 1975, 'Nhật Bản'),
('Trần Đăng Khoa', 1958, 'Việt Nam');

Insert Into books (book_name, category, author_id, price, publish_year)
Values
('Mắt Biếc', 'Văn học', 1, 120000, 1990),
('Cho Tôi Xin Một Vé Đi Tuổi Thơ', 'Văn học', 1, 90000, 2008),
('Kính Vạn Hoa', 'Văn học', 1, 100000, 1995),
('Tôi Thấy Hoa Vàng Trên Cỏ Xanh', 'Văn học', 1, 130000, 2010),
('One Piece Vol.1', 'Manga', 2, 50000, 1997),
('One Piece Vol.2', 'Manga', 2, 50000, 1998),
('Góc Sân Và Khoảng Trời', 'Thơ', 3, 70000, 1968),
('Đảo Chìm', 'Thơ', 3, 80000, 1976);

Insert Into customers (full_name, email, phone)
Values
('Nguyễn Văn A', 'anv@gmail.com', '0900000011'),
('Trần Thị B', 'btt@gmail.com', '0900000012'),
('Lê Văn C', 'clv@gmail.com', '0900000013'),
('Phạm Thị D', 'dpt@gmail.com', '0900000014'),
('Hoàng Văn E', 'ehv@gmail.com', '0900000015');

-- -------- Thêm khách hàng nhưng có email trùng -------------
Insert Into customers (full_name, email, phone)
Values 
('Nguyễn Văn A', 'anv@gmail.com', '0900000011'),
('Trần Thị B', 'anv@gmail.com', '0900000012'),
('Lê Văn C', 'clv@gmail.com', '0900000013');

-- Giải thích: 
-- Vì Email được ràng buộc bởi Constraint UNIQUE, tức chỉ có một hay dễ hiểu hơn là giá trị ấy là DUY NHẤT không được trùng lặp với bất kì dữ liệu nào khác, 
-- nên vì thế khi chạy thử, MySQL sẽ báo lỗi "Duplicate Entry" tức là đang bị "TRÙNG LẶP" nên từ chối việc INSERT Dữ Liệu vào Table

