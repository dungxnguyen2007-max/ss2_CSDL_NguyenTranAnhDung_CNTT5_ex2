-- ================================
-- FIX DATA + ADD CONSTRAINTS
-- ================================
-- 1. DỌN DỮ LIỆU BẨN
-- Xóa khách hàng không có email
DELETE FROM Customers
WHERE Email IS NULL OR Email = '';

-- Sửa tuổi âm về 0
UPDATE Customers
SET Age = 0
WHERE Age < 0;
-- ================================
-- 2. THÊM RÀNG BUỘC
-- ================================
-- Email không được NULL
ALTER TABLE Customers
MODIFY Email VARCHAR(255) NOT NULL;
-- Email phải là duy nhất
ALTER TABLE Customers
ADD CONSTRAINT unique_email UNIQUE (Email);
-- Age không được NULL
ALTER TABLE Customers
MODIFY Age INT NOT NULL;
-- Age phải >= 0
ALTER TABLE Customers
ADD CONSTRAINT chk_age CHECK (Age >= 0);
-- (BONUS) Kiểm tra format email cơ bản
ALTER TABLE Customers
ADD CONSTRAINT chk_email_format 
CHECK (Email LIKE '%@%.%');
-- DONE