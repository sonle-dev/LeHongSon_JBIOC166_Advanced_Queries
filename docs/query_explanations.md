# Query Explanations

## 01_alias_aggregate.sql

### Câu 1
Hiển thị tên sản phẩm, đơn giá và giá sau thuế VAT 10%.

### Câu 2
Thống kê số lượng khách hàng theo từng thành phố.

### Câu 3
Tính giá cao nhất, thấp nhất và trung bình của sản phẩm còn trong kho.

### Câu 4
Thống kê số lượng đơn hàng theo trạng thái.

---

## 02_group_by_having.sql

### Câu 1
Tìm khách hàng có từ 3 đơn hàng trở lên và tổng chi tiêu lớn hơn 5.000.000 VNĐ.

Sử dụng:

- GROUP BY
- HAVING
- COUNT()
- SUM()

---

## 03_subqueries.sql

### Câu 1
Tìm sản phẩm có giá cao hơn mức giá trung bình toàn hệ thống.

### Câu 2
Tìm khách hàng chưa từng phát sinh đơn hàng bằng NOT EXISTS.

### Câu 3
Correlated Subquery:
So sánh giá sản phẩm với giá trung bình của chính danh mục đó.

### Câu 4
Tìm khách hàng có đơn hàng giá trị lớn nhất.

---

## 04_joins.sql

### Câu 1
INNER JOIN giữa Orders và Customers.

### Câu 2
LEFT JOIN giữa Categories và Products.

### Câu 3
JOIN nhiều bảng để tính doanh thu theo danh mục.

---

## 05_union_intersect.sql

### UNION

Gộp email khách hàng và nhà cung cấp.

### INTERSECT

Tìm khách hàng vừa mua Electronics vừa mua Books.

### EXCEPT

Tìm khách hàng chưa từng mua hàng.

---

## 06_clean_code_view.sql

### UPDATE

Cập nhật total_amount từ order_items.

### VIEW

Tạo view vw_customer_summary.

### Revenue by City

Tìm thành phố có doanh thu cao nhất năm 2026.