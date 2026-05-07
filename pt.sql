-- vì trong SQL NOT IN là nó đảo ngược lại nếu như NOT IN 1 và 2 thì đồng nghĩa là nó phải là FALSE và giá trị NULL là nó không có cụ thể đúng hay sai nên là UNKNOWN 

-- Bạn phải thêm điều kiện lọc ngay trong Subquery để loại bỏ các dòng lỗi trước khi đưa vào danh sách so sánh.

SELECT Courses.id, Courses.name
FROM Courses 
WHERE NOT EXISTS (
    SELECT 1 
    FROM Enrollments 
    WHERE Enrollments.course_id = Courses.id
);