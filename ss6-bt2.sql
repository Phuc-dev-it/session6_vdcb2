create database session6_bt2;

use session6_bt2;

-- Phân tích kiến trúc: Giải thích lý do vì sao việc cố tình nhét cột room_name vào câu lệnh SELECT trên lại vi phạm quy tắc toán học của phép gom nhóm (GROUP BY).
-- khi nhét cột room_name vào câu lệnh select sẽ lỗi vì trong 1 hotel thì có rất nhiều room nên nó sẽ không biết lấy room nào để hiển thị từ đó dẫn đến lỗi 

SELECT hotel_id, MIN(price_per_night) min_price
FROM Rooms
GROUP BY hotel_id;