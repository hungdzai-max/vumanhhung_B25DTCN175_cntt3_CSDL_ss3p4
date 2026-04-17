-- 1. Cầu trúc băng Giỏ hàng (Tạm thời)
DROP TABLE IF EXISTS CART_ITEMS;

CREATE TABLE CART_ITEMS (
    CartID INT,
    ProductID INT,
    Quantity INT DEFAULT 1,
    AddedDate DATETIME,
    PRIMARY KEY (CartID, ProductID) 
);
/* 

Trường hợp nhập số lượng âm: Chúng ta sẽ không dùng lệnh UPDATE mù quáng. Có 2 cách xử lý:
Sử dụng ràng buộc CHECK (Quantity > 0) ngay khi tạo bảng để database tự từ chối lệnh lỗi.
Trong câu lệnh UPDATE, ta thêm điều kiện WHERE Quantity + [số_lượng_mới] > 0.
Trường hợp "Add to cart" mặt hàng đã có sẵn: 
Thay vì dùng INSERT (gây lỗi trùng khóa hoặc tạo dòng dư thừa), 
chúng ta sẽ dùng kỹ thuật Upsert (Update if exist, Insert if not). 
Trong MySQL, lệnh này là INSERT ... ON DUPLICATE KEY UPDATE.
*/
-- cho Carid là định danh giỏ hàng của từng khách hàng và products_id là mã sp
-- Add to cart
insert into CART_ITEMS (CartID, ProductID, Quantity,AddedDate)
value (101,5,1, now())
on DUPLICATE KEY UPDATE 
Quantity = Quantity + 1,
AddedDate = now();

-- View cart (Phải lọc chính xác CartID để khách hàng này không thấy đồ của khách hàng khác)
select ProductID, Quantity, AddedDate
from CART_ITEMS
where CartID = 101;

-- update (Cập nhật số lượng cụ thể và chặn trường hợp số lượng <= 0)
update CART_ITEMS
set Quantity = 5
where CartID = 101 
and ProductID = 5 
and 5 > 0; -- chặn số âm

-- remove (Xóa đúng món đồ của đúng người dùng)
delete from CART_ITEMS
where CartID = 101 
and ProductID = 5;
