SELECT hotel_id, MIN(price_per_night) AS min_price
FROM Rooms
GROUP BY hotel_id;

/*
Nguyên nhân: Vi phạm quy tắc gom nhóm. Cột room_name không nằm trong GROUP BY và cũng
 không nằm trong hàm tính toán, dẫn đến kết quả không xác định.
Giải pháp: Loại bỏ room_name để câu lệnh hợp lệ và đảm bảo tính toàn vẹn dữ liệu.
*/