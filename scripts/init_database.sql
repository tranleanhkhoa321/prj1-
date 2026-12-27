/*(use master; go): Chuyển ngữ cảnh làm việc sang database hệ thống master để có thể thao tác xóa và tạo cơ sở dữ liệu.

 (Kiểm tra và xóa database cũ): Kiểm tra trong sys.databases xem database datawarehouse đã tồn tại chưa; nếu có thì ép về chế độ một người dùng (single_user) kèm rollback immediate để ngắt ngay các kết nối và giao dịch đang chạy, sau đó xóa toàn bộ database cũ.

(create database datawarehouse; go): Tạo mới cơ sở dữ liệu datawarehouse.

(use datawarehouse; go): Chuyển sang sử dụng database datawarehouse vừa tạo.

 (Tạo schema): Lần lượt khởi tạo 3 schema bronze, silver và gold để tách biệt dữ liệu theo các tầng xử lý (các từ khóa go dùng để phân tách batch lệnh nhằm đảm bảo thực thi theo đúng thứ tự). */

use master;
go
if exists (select 1 from sys.databases where name = 'datawarehouse')
begin
	alter database datawarehouse set single_user with rollback immediate;
	drop database datawarehouse;
end;
go
create database datawarehouse;
go
use datawarehouse;
go
create schema bronze;
go
create schema silver;
go
create schema gold;
