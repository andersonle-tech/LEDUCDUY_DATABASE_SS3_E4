/*Giải pháp 1: Hard Delete (Xóa vật lý)
Sử dụng lệnh DELETE để xóa hoàn toàn các dòng dữ liệu có trạng thái 'Canceled' khỏi bảng ORDERS.

Giải pháp 2: Soft Delete (Xóa mềm/Xóa logic)
Không xóa dữ liệu thật, mà sử dụng lệnh UPDATE để đánh dấu các đơn hàng này đã bị xóa bằng cách chuyển giá trị cột cờ hiệu IsDeleted thành 1 (True).*/
#---> SU DUNG GIAI PHAP 2 
#SOURCE:
UPDATE ORDERS
SET IsDeleted = 1
WHERE Status = 'Canceled';
SELECT * FROM ORDERS 
WHERE IsDeleted = 0;
SELECT * FROM ORDERS 
WHERE Status = 'Canceled';