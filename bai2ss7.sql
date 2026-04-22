-- Giải thích: Derived Table = Kết quả của một SELECT được dùng như một bảng tạm trong FROM
-- DA trong bài viết FROM không có tên bảng và trogn SQL mọi bảng trong FROM đều phải có tên
-- Bất kỳ subquery nào trong FROM đều phải có alias

-- Câu lệnh đúng 
select student_id, sum(amount) as total_spent
from payments
group by student_id
having sum(amount) > 10000000;

select sum(total_spent)
from (
    select student_id, sum(amount) as total_spent
    from payments
    group by student_id
    having sum(amount) > 10000000
) as vip_students;