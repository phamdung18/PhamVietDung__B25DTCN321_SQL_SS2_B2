
-- 1. Bắt buộc có tên
ALTER TABLE Customers
MODIFY FullName VARCHAR(100) NOT NULL;

-- 2. Bắt buộc có email
ALTER TABLE Customers
MODIFY Email VARCHAR(100) NOT NULL;

-- 3. Email không được trùng
ALTER TABLE Customers
ADD CONSTRAINT UQ_Customers_Email UNIQUE (Email);

-- 4. Tuổi phải >= 0
ALTER TABLE Customers
ADD CONSTRAINT CHK_Customers_Age CHECK (Age >= 0);

-- 5. (Optional) Check format email
ALTER TABLE Customers
ADD CONSTRAINT CHK_Customers_Email_Format
CHECK (Email LIKE '%_@_%._%');
/*
Lỗi 1: Email cho phép NULL
	Khách không có email → hệ thống gửi mail → crash 
	Có thể trùng email → gửi spam 1 người nhiều lần
Lỗi 2: Age không có ràng buộc
	Có người tuổi -5 🤡
	Hoặc 999 tuổi cũng được luôn
Lỗi 3 (bonus): FullName cũng đang thả nổi
	Không NOT NULL → có thể tạo user không tên 😐
*/