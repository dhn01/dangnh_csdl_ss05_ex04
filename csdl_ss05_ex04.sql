-- ALIAS:
-- Hiển thị danh sách tất cả các đơn hàng với các cột:
-- Tên khách (customer_name)
-- Ngày đặt hàng (order_date)
-- Tổng tiền (total_amount)
select c.customer_name "Tên khách", o.order_date "Ngày đặt hàng", o.total_amount "Tổng tiền"
from customers c
         join orders o on c.customer_id = o.customer_id;

-- Aggregate Functions:
-- Tính các thông tin tổng hợp:
-- Tổng doanh thu (SUM(total_amount))
select sum(total_amount) "Tổng doanh thu"
from orders;

-- Trung bình giá trị đơn hàng (AVG(total_amount))
select avg(total_amount) "Trung bình giá trị đơn hàng"
from orders;

-- Đơn hàng lớn nhất (MAX(total_amount))
select max(total_amount) "Đơn hàng lớn nhất"
from orders;

-- Đơn hàng nhỏ nhất (MIN(total_amount))
select min(total_amount) "Đơn hàng nhỏ nhất"
from orders;

-- Số lượng đơn hàng (COUNT(order_id))
select count(order_id) "Số lượng đơn hàng"
from orders;

-- GROUP BY / HAVING:
-- Tính tổng doanh thu theo từng thành phố
select c.city, sum(o.total_amount) "Tổng doanh thu"
from customers c
         join orders o on c.customer_id = o.customer_id
group by c.city;

-- chỉ hiển thị những thành phố có tổng doanh thu lớn hơn 10.000
select c.city, sum(o.total_amount) "Tổng doanh thu"
from customers c
         join orders o on c.customer_id = o.customer_id
group by c.city
having sum(o.total_amount) > 10000;

-- JOIN:
-- Liệt kê tất cả các sản phẩm đã bán, kèm:
-- Tên khách hàng
-- Ngày đặt hàng
-- Số lượng và giá
-- (JOIN 3 bảng customers, orders, order_items)
select oi.product_name "Tên sản phẩm",
       c.customer_name "Tên khách hàng",
       o.order_date    "Ngày đặt hàng",
       oi.quantity     "Số lượng",
       oi.price        "Giá"
from order_items oi
         join orders o on oi.order_id = o.order_id
         join customers c on c.customer_id = o.customer_id;

-- Subquery:
-- Tìm tên khách hàng có tổng doanh thu cao nhất.
-- Gợi ý: Dùng SUM(total_amount) trong subquery để tìm MAX
select c.customer_name "Tên khách hàng"
from customers c
         join orders o on c.customer_id = o.customer_id
group by c.customer_id, c.customer_name
having sum(o.total_amount) = (select max(tong)
                              from (select sum(o.total_amount) tong
                                    from customers c
                                             join orders o on c.customer_id = o.customer_id
                                    group by c.customer_id) t );