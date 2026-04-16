-- 1. Tạo bảng khách hàng với hàng chục cột (mô phỏng bảng lớn)
CREATE TABLE CUSTOMERS (
    CustomerID INT PRIMARY KEY AUTO_INCREMENT,
    FullName VARCHAR(100),
    Email VARCHAR(100),
    City VARCHAR(50),
    LastPurchaseDate DATE, -- Ngày mua hàng cuối cùng
    Status VARCHAR(20),    -- Trạng thái tài khoản (Active, Locked...)
    Gender VARCHAR(10),
    DateOfBirth DATE,
    Points INT,
    Address VARCHAR(255)
);

-- 2. Dữ liệu mẫu với các "Bẫy dữ liệu"
INSERT INTO CUSTOMERS (FullName, Email, City, LastPurchaseDate, Status)
VALUES
('Nguyễn Văn A', 'anv@gmail.com', 'Hà Nội', '2025-05-20', 'Active'), -- Khách tiềm năng (hơn 6 tháng)
('Trần Thị B', 'btt@gmail.com', 'Hà Nội', '2026-02-10', 'Active'), -- Mới mua (loại)
('Lê Văn C', NULL, 'Hà Nội', '2025-01-15', 'Active'),            -- Lỗi: Không có Email
('Phạm Minh D', 'dpm@gmail.com', 'Hà Nội', '2024-12-01', 'Locked'), -- Lỗi: Tài khoản bị khóa
('Hoàng An E', 'eha@gmail.com', 'TP HCM', '2025-03-01', 'Active');  -- Lỗi: Sai thành phố

-- Dữ liệu input ở bảng CUSTOMERS ouput cần trả ra ở cột email và status 
-- nếu dùng select * bị nghẽn cổ trai bởi vì trong bài này chỉ yêu cầu xử lý lấy ra các tài khoản chưa bị khóa
-- việc gọi tất cả các trường khác nó sẽ bị dư thừa và việc khong sử dụng đến nó khiến băng thông bị đầy do các truy vấn phải chờ xếp hàng để thực hiện 
-- nên việc này sẽ dẫn đến nghẽn cổ trai 
-- xử lý:

select Email, Status from CUSTOMERS
where Email is not null and Status = 'Active';
