SELECT city, SUM(total_price) AS revenue
FROM Bookings
WHERE status = 'COMPLETED' AND SUM(total_price) > 0
GROUP BY city;
-- where chỉ để lọc dữ liệu nếu cho sum vào thì sẽ bọ lỗi bởi chưa gom nhóm thì sao có thể tính toán đc
 

-- sửa 
SELECT city, SUM(total_price) AS revenue
FROM Bookings
WHERE status = 'COMPLETED' 
GROUP BY city
having SUM(total_price) > 0;
-- để sum sau having là tốt nhất bởi vì đã chia mọi thứ và having là nơi để có thể tính tổng 