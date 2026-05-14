CREATE DATABASE book;
USE book;

CREATE TABLE Readers(
	reader_id VARCHAR(5) PRIMARY KEY,
    full_name VARCHAR(255) NOT NULL,
    email VARCHAR(100) NOT NULL UNIQUE,
    phone_number VARCHAR(15) NOT NULL UNIQUE,
    created_at DATETIME DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE Membership_Details (
	card_id VARCHAR(5) PRIMARY KEY,
    reader_id VARCHAR(5),
    FOREIGN KEY (reader_id) REFERENCES Readers(reader_id),
    card_rank ENUM ('Standard', 'VIP'),
    expiry_date DATE NOT NULL,
    citizen_id VARCHAR(50) NOT NULL UNIQUE
);

CREATE TABLE Categories (
	category_id VARCHAR(5) PRIMARY KEY,
    category_name VARCHAR(255) NOT NULL UNIQUE,
    description INT NOT NULL
);

CREATE TABLE Books (
	book_id VARCHAR(5) PRIMARY KEY,
    title VARCHAR(255) NOT NULL UNIQUE,
    author VARCHAR(255) NOT NULL,
    category_id VARCHAR(255),
    FOREIGN KEY (category_id) REFERENCES Categories(category_id),
    price DECIMAL(10,2) CHECK(price>0) NOT NULL,
    stock_quantity VARCHAR(100) CHECK(stock_quantity>0) NOT NULL
);

CREATE TABLE Loan_Records (
	loan_id VARCHAR(5) PRIMARY KEY,
    reader_id VARCHAR(255),
    FOREIGN KEY (reader_id) REFERENCES Readers(reader_id),
    book_id VARCHAR(255),
    FOREIGN KEY (book_id) REFERENCES Books(book_id),
    borrow_date DATE NOT NULL,
    due_date DATE CHECK(due_date>borrow_date) NOT NULL,
    return_date DATE 
);

INSERT INTO Readers(reader_id,full_name,email,phone_number,created_at) VALUES 
	(1,'Nguyen Van A','anv@gmail.com','901234567','2022-1-15'),
    (2,'Tran Thi B','btt@gmail.com','912345678','2022-5-20'),
    (3,'Le Van C','cle@yahoo.com','922334455','2023-2-10'),
    (4,'Pham Minh D','dpham@hotmail.com','933445566','2023-11-5'),
    (5,'Hoang Anh E','ehoang@gmail.com','944556677','2023-1-12');
    
INSERT INTO Membership_Details(card_id,reader_id,card_rank,expiry_date,citizen_id)
VALUES ('CARD-001',1,'Standard','2025-1-15',123456789),
		('CARD-002',2,'VIP','2025-5-20',123456789),
        ('CARD-003',3,'Standard','2024-2-10',123456789),
        ('CARD-004',4,'VIP','2025-11-5',123456789),
        ('CARD-005',5,'Standard','2026-1-12',123456789);

INSERT INTO Categories(category_id,category_name,description)
VALUES (1,'IT','Sách về công nghệ thông tin và lập trình'),
		(2,'Kinh Te','Sách kinh doanh, tài chính, khởi nghiệp'),
        (3,'Van Hoc','Tiểu thuyết, truyện ngắn, thơ'),
        (4,'Ngoai Ngu','Sách học tiếng Anh, Nhật, Hàn'),
        (5,'Lich Su','Sách nghiên cứu lịch sử, văn hóa');

INSERT INTO Books(book_id,title,author,category_id,price,stock_quantity)
VALUES (1,'Clean Code','Robert C. Martin',1,'450000',10),
		(2,'Dac Nhan Tam','Dale Carnegie',2,'150000',50),
        (3,'Harry Potter 1','J.K. Rowling',3,'250000',5),
        (4,'IELTS Reading','Cambridge',4,'180000',0),
        (5,'Dai Viet Su Ky','Le Van Huu',5,'300000',20);

INSERT INTO Loan_Records(loan_id,reader_id,book_id,borrow_date,due_date,return_date)
VALUES (101,1,1,'2023-11-15','2023-11-22','2023-11-20'),
		(102,2,2,'2023-12-1','2023-12-8','2023-12-5'),
        (103,1,3,'2024-1-10','2024-1-17',NULL),
        (104,3,4,'2023-5-20','2023-5-27',NULL),
        (105,4,1,'2023-1-18','2024-1-25',NULL);
        
-- Phần 2
-- Câu 1
SELECT book_id, title, price
FROM Categories
WHERE category_name = 'IT' AND price = 200000;

-- Câu 2
SELECT 



