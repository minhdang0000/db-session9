create clustered index idx_category_id on products(category_id);

create nonclustered index idx_price on products(price);

select * from products where category_id = 'x' order by price;

-- Câu truy vấn trên thực hiện hai tác vụ chính: lọc dữ liệu theo category_id và sắp xếp dữ liệu theo price. Việc bạn tạo hai loại Index này sẽ tác động đến quá trình thực thi như sau:

-- Clustered Index trên category_id (Tối ưu việc lọc dữ liệu)

-- Cách hoạt động: Clustered Index quyết định thứ tự lưu trữ vật lý của các dòng dữ liệu trong bảng. Khi tạo Clustered Index trên category_id, toàn bộ dữ liệu của bảng Products sẽ được sắp xếp trên ổ cứng theo mã danh mục.

-- Hỗ trợ tối ưu: Khi gặp điều kiện WHERE category_id = 'x', cơ sở dữ liệu không cần phải quét từ đầu đến cuối bảng (Table Scan). Thay vào đó, nó sử dụng cây tìm kiếm để nhảy thẳng đến khối dữ liệu chứa category_id tương ứng (Index Seek). Do các sản phẩm cùng danh mục được lưu nằm cạnh nhau về mặt vật lý, việc đọc toàn bộ sản phẩm của danh mục 'x' diễn ra cực kỳ nhanh chóng và tiết kiệm chi phí I/O.

-- Non-clustered Index trên price (Tối ưu việc sắp xếp)

-- Cách hoạt động: Khác với Clustered Index, Non-clustered Index tạo ra một cấu trúc dữ liệu hoàn toàn riêng biệt. Nó lưu trữ các giá trị của cột price đã được sắp xếp sẵn từ thấp đến cao, kèm theo các "con trỏ" (row locator) trỏ ngược về dòng dữ liệu vật lý gốc trong bảng.

-- Hỗ trợ tối ưu: Trong lý thuyết, việc có sẵn một danh sách price đã được sắp xếp giúp cơ sở dữ liệu xử lý mệnh đề ORDER BY price nhanh hơn mà không cần phải thực hiện thuật toán sắp xếp (sorting) tốn kém tài nguyên CPU và bộ nhớ.