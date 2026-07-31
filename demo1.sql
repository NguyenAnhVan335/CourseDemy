th13_11CREATE DATABASE IF NOT EXISTS Web;
USE Web;

SET FOREIGN_KEY_CHECKS = 0;
DROP TABLE IF EXISTS reviews;
DROP TABLE IF EXISTS orders_detail;
DROP TABLE IF EXISTS orders;
DROP TABLE IF EXISTS cart_item;
DROP TABLE IF EXISTS cart;
DROP TABLE IF EXISTS users_courses;
DROP TABLE IF EXISTS materials;
DROP TABLE IF EXISTS lessons_detail;
DROP TABLE IF EXISTS lessons;
DROP TABLE IF EXISTS course_image;
DROP TABLE IF EXISTS courses_detail;
DROP TABLE IF EXISTS courses;
DROP TABLE IF EXISTS categories;
DROP TABLE IF EXISTS users;
DROP TABLE IF EXISTS roles;
SET FOREIGN_KEY_CHECKS = 1;

CREATE TABLE roles(
id int AUTO_INCREMENT primary key,
role_name varchar(50),
description text
);

CREATE TABLE users(
id bigint AUTO_INCREMENT primary key,
username varchar(255),
email varchar(255),
password varchar(255),
phone_number varchar(255),
avatar_url varchar(255),
description text(65535),
facebook_link varchar(255),
youtube_link varchar(255),
is_active int,
role_id int,
constraint FK_users_roles Foreign key(role_id) References roles(id)
);


CREATE TABLE categories(
id int AUTO_INCREMENT primary key,
name varchar(255),
code varchar(255)
);

CREATE TABLE courses(
id bigint AUTO_INCREMENT primary key,
title text,
description text,
price bigint,
level int,
quantity bigint,
created_at datetime,
update_at datetime,
category_id int,
teacher_id bigint,
constraint FK_courses_categories Foreign key(category_id) References categories(id),
constraint FK_courses_users Foreign key(teacher_id) References users(id)
);

CREATE TABLE courses_detail(
id bigint AUTO_INCREMENT primary key,
content text,
course_include text,
request text,
description text,
course_id bigint unique,
constraint FK_courses_detail_courses Foreign key(course_id) References courses(id)
);

CREATE TABLE lessons(
id bigint AUTO_INCREMENT primary key,
title varchar(255),
description text,
order_index int,   
created_at datetime,
course_id bigint,
constraint FK_lessons_courses Foreign key(course_id) References courses(id)
);

CREATE TABLE lessons_detail(
id bigint AUTO_INCREMENT primary key,
title varchar(255),
content text,
order_index int,
video_url text,
duration bigint,
lesson_id bigint,
constraint FK_lessons_detail_lessons Foreign key(lesson_id) References lessons(id)
);

CREATE TABLE materials(
id bigint AUTO_INCREMENT primary key, 
title varchar(255),
file_link text,
lesson_detail_id bigint,
constraint FK_course_lessons_detail Foreign key(lesson_detail_id) References lessons_detail(id)
);

CREATE TABLE course_image(
id integer AUTO_INCREMENT primary key,
image_url varchar(255),
course_id bigint,
constraint FK_course_image_courses Foreign key(course_id) References courses(id)
);

CREATE TABLE users_courses(
id bigint AUTO_INCREMENT primary key,
progress decimal(5,2),
completed integer,
user_id bigint,
course_id bigint,
constraint FK_users_courses_users Foreign key(user_id) References users(id),
constraint FK_users_courses_courses Foreign key(course_id) References courses(id)
);

CREATE TABLE cart(
id integer AUTO_INCREMENT primary key,
added_at datetime,
user_id bigint unique,
constraint FK_cart_users Foreign key(user_id) References users(id)
);

CREATE TABLE cart_item(
id integer AUTO_INCREMENT primary key,
price bigint,
added_at datetime,
course_id bigint,
cart_id int,
constraint FK_cart_item_courses Foreign key(course_id) References courses(id),
constraint FK_cart_item_cart Foreign key(cart_id) References cart(id)
);

CREATE TABLE orders(
id bigint AUTO_INCREMENT primary key,
total_price bigint,
payment_method varchar(255),
payment_time time,
status varchar(255),
created_at datetime,
user_id bigint,
constraint FK_orders_users Foreign key(user_id) References users(id)
);

CREATE TABLE orders_detail(
id bigint AUTO_INCREMENT primary key,
price bigint,
order_id bigint,
course_id bigint,
constraint FK_orders_detail_orders Foreign key(order_id) References orders(id),
constraint FK_orders_detail_courses Foreign key(course_id) References courses(id)
);

CREATE TABLE reviews(
id bigint AUTO_INCREMENT primary key,
rating integer,
comment text,
created_at datetime,
user_id bigint,
course_id bigint,
constraint FK_reviews_users Foreign key(user_id) References users(id),
constraint FK_reviews_courses Foreign key(course_id) References courses(id)
);

INSERT INTO roles (role_name, description) VALUES
('ADMIN', 'Quản trị viên hệ thống, có toàn quyền quản lý người dùng và khóa học.'),
('TEACHER', 'Giảng viên có quyền tạo, chỉnh sửa, và quản lý các khóa học của mình.'),
('STUDENT', 'Học viên có thể đăng ký, học và đánh giá các khóa học.');


INSERT INTO users 
(username, email, password, phone_number, avatar_url, description, facebook_link, youtube_link,is_active, role_id) 
VALUES
-- 1️⃣ Admin
('admin01', 
 'admin@example.com', 
 '$2a$10$ayR8HuGtCkLagpEphYwnpecS1t52FQN6PPcI/PjYCNs4AFu4lfuSq', 
 '0901234567', 
 'https://example.com/avatars/admin01.png', 
 'Quản trị viên hệ thống chịu trách nhiệm quản lý người dùng và khóa học.', 
 'https://facebook.com/admin01', 
 'https://youtube.com/@admin01', 
 1,
 1),

-- 2️⃣ Giảng viên (teacher)
('teacher01', 
 'teacher@example.com', 
 '$2a$10$UQDn5/abUr4wZEO1cn58h.88rTwg4mz/d4MtdptDzTIrQWADB9Rgm', 
 '0907654321', 
 'https://example.com/avatars/teacher01.png', 
 'Giảng viên chuyên dạy lập trình web và Python.', 
 'https://facebook.com/teacher01', 
 'https://youtube.com/@teacher01', 
 1,
 2),
 
 ('teacher02', 
 'teacher02@example.com', 
 '$2a$10$UQDn5/abUr4wZEO1cn58h.88rTwg4mz/d4MtdptDzTIrQWADB9Rgm', 
 '0905556789', 
 'https://example.com/avatars/teacher02.png', 
 'Giảng viên chuyên dạy về phân tích dữ liệu và trực quan hóa dữ liệu.', 
 'https://facebook.com/teacher02', 
 'https://youtube.com/@teacher02', 
 1,
 2),
 
 ('teacher03', 
 'teacher03@example.com', 
 '$2a$10$UQDn5/abUr4wZEO1cn58h.88rTwg4mz/d4MtdptDzTIrQWADB9Rgm', 
 '0903334455', 
 'https://example.com/avatars/teacher03.png', 
 'Giảng viên chuyên về trí tuệ nhân tạo và machine learning.', 
 'https://facebook.com/teacher03', 
 'https://youtube.com/@teacher03', 
 1,
 2),

-- 3️⃣ Học viên (Student)
('student01', 
 'student@example.com', 
 '$2a$10$VoMfifdfIFtEMGomtkASouOa4MAm/Gm5VQbKpVZQOLy43eaoxeWg2', 
 '0909988776', 
 'https://example.com/avatars/student01.png', 
 'Học viên yêu thích lập trình và muốn trở thành lập trình viên web.', 
 'https://facebook.com/student01', 
 'https://youtube.com/@student01', 
 1,
 3),
 
 ('student02', 
 'student02@example.com', 
 '$2a$10$VoMfifdfIFtEMGomtkASouOa4MAm/Gm5VQbKpVZQOLy43eaoxeWg2', 
 '0911222333', 
 'https://example.com/avatars/student02.png', 
 'Học viên yêu thích lập trình web và mong muốn trở thành frontend developer.', 
 'https://facebook.com/student02', 
 'https://youtube.com/@student02', 
 1,
 3),

('student03', 
 'student03@example.com', 
 '$2a$10$VoMfifdfIFtEMGomtkASouOa4MAm/Gm5VQbKpVZQOLy43eaoxeWg2', 
 '0911444555', 
 'https://example.com/avatars/student03.png', 
 'Sinh viên công nghệ thông tin, yêu thích học Python và Machine Learning.', 
 'https://facebook.com/student03', 
 'https://youtube.com/@student03', 
 1,
 3);
 
 
 INSERT INTO categories (name, code) VALUES
('Lập trình Web','Lap-trinh-web'),
('Lập trình Python','Lap-trinh-python'),
('Phân tích dữ liệu','Phan-tich-du-lieu'),
('Trí tuệ nhân tạo','Tri-tue-nhan-tao'),
('Khoa học máy tính cơ bản','Khoa-hoc-may-tinh-co-ban');

INSERT INTO courses 
(title, description, price, level, quantity, created_at, update_at, category_id, teacher_id)
VALUES
-- Danh mục 1: Lập trình Web
('HTML & CSS Cơ bản', 'Khóa học giúp bạn làm quen với HTML, CSS và xây dựng trang web đầu tiên.', 500000, 1, 200, NOW(), NOW(), 1, 4),
('JavaScript Nâng Cao', 'Hiểu sâu về ES6, DOM, và bất đồng bộ trong JavaScript.', 800000, 2, 150, NOW(), NOW(), 1, 4),

-- Danh mục 2: Lập trình Python
('Python cho người mới bắt đầu', 'Làm chủ Python qua các ví dụ và bài tập thực hành.', 700000, 1, 250, NOW(), NOW(), 2, 2),
('Python OOP và Project Thực tế', 'Học hướng đối tượng trong Python và xây dựng mini project.', 900000, 2, 180, NOW(), NOW(), 2, 3),

-- Danh mục 3: Phân tích dữ liệu
('Phân tích dữ liệu với Pandas', 'Làm việc với dữ liệu bằng Pandas và Numpy.', 1000000, 2, 120, NOW(), NOW(), 3, 2),
('Trực quan hóa dữ liệu với Matplotlib', 'Tạo biểu đồ và báo cáo dữ liệu chuyên nghiệp.', 850000, 2, 100, NOW(), NOW(), 3, 3),

-- Danh mục 4: Trí tuệ nhân tạo
('Nhập môn Machine Learning', 'Tìm hiểu thuật toán học máy cơ bản và ứng dụng thực tế.', 1200000, 3, 90, NOW(), NOW(), 4, 2),
('Deep Learning Cơ bản với TensorFlow', 'Hiểu và xây dựng mô hình mạng nơ-ron cơ bản.', 1500000, 3, 70, NOW(), NOW(), 4, 3),

-- Danh mục 5: Khoa học máy tính cơ bản
('Cấu trúc dữ liệu & Giải thuật', 'Nắm vững kiến thức về mảng, danh sách, ngăn xếp, hàng đợi và thuật toán cơ bản.', 950000, 2, 200, NOW(), NOW(), 5, 4),
('Lập trình C++ cơ bản', 'Bắt đầu với cú pháp C++, con trỏ và struct.', 600000, 1, 220, NOW(), NOW(), 5, 3);


INSERT INTO orders (total_price, payment_method, payment_time, status, created_at, user_id)
VALUES
-- student01
(500000 + 800000 + 700000 + 900000, 'Credit Card', '10:30:00', 'Completed', NOW(), 5),

-- student02
(1000000 + 850000 + 1200000, 'Momo', '11:00:00', 'Completed', NOW(), 6),

-- student03
(1500000 + 950000 + 600000, 'Bank Transfer', '11:30:00', 'Completed', NOW(), 7);

-- =========================
-- INSERT ORDER DETAILS
-- =========================
-- Giả sử order_id = 1 cho student01, 2 cho student02, 3 cho student03
INSERT INTO orders_detail (price, order_id, course_id)
VALUES
-- student01 mua 4 khóa
(500000, 1, 1),
(800000, 1, 2),
(700000, 1, 3),
(900000, 1, 4),

-- student02 mua 3 khóa
(1000000, 2, 5),
(850000, 2, 6),
(1200000, 2, 7),

-- student03 mua 3 khóa
(1500000, 3, 8),
(950000, 3, 9),
(600000, 3, 10);

INSERT INTO lessons (title,description, order_index, created_at, course_id) VALUES
('Giới thiệu về HTML', 'Tổng quan và cấu trúc trang HTML', 1, NOW(), 1),
('CSS Box Model', 'Hiểu cách hoạt động của margin, padding, border', 2, NOW(), 1),
('Giới thiệu về JavaScript ES6', 'Hiểu let, const, arrow function', 1, NOW(), 2),
('Cấu trúc chương trình Python', 'Chạy chương trình đầu tiên', 1, NOW(), 3);

INSERT INTO lessons_detail (title, content, order_index, video_url, lesson_id) VALUES
-- 🔹 Bài 1: Giới thiệu về HTML
('HTML là gì?', 'Giới thiệu ngôn ngữ HTML và vai trò trong website.', 1,'https://www.youtube.com/watch?v=rLNvDu59ffI&list=RDrLNvDu59ffI&start_radio=1', 1),
('Cấu trúc thẻ cơ bản', 'Thực hành tạo trang HTML đầu tiên.', 2, 'https://www.youtube.com/watch?v=T7ksmtaVeOk&list=RDrLNvDu59ffI&index=2', 1),

-- Bài 2
('Box model trong CSS', 'Tìm hiểu margin, padding, border.', 1,'https://www.youtube.com/watch?v=Ls4v83iHaEg&list=RDLs4v83iHaEg&start_radio=1',2),

-- 🔹 Bài 3: JavaScript 
('Cú pháp ES6', 'Sử dụng let, const, arrow function.', 1, 'https://www.youtube.com/watch?v=jpcw9gIG3Qc&list=RDrLNvDu59ffI&index=6', 3),
('Promise và Async/Await', 'Xử lý bất đồng bộ.', 2, 'https://www.youtube.com/watch?v=_XX248bq6Pw&list=RDrLNvDu59ffI&index=14', 3),

-- 🔹 Bài 3: Cấu trúc chương trình Python
('Cấu trúc chương trình', 'Giới thiệu và chạy file Python.', 1, 'https://www.youtube.com/watch?v=OuNo8Tkb3lI&list=RDrLNvDu59ffI&index=38', 4),
( 'Biến và toán tử', 'Cách khai báo biến và sử dụng.', 2,'https://www.youtube.com/watch?v=35iQw6K_ty8&list=RDrLNvDu59ffI&index=37', 4);


INSERT INTO users_courses (progress, completed, user_id, course_id) VALUES
(75.50, 0, 5, 1),  -- HTML & CSS Cơ bản
(40.00, 0, 5, 2),  -- JavaScript Nâng Cao
(100.00, 1, 5, 3), -- Python cho người mới bắt đầu
(20.00, 0, 5, 4);  -- Python OOP và Project Thực tế

INSERT INTO cart (added_at, user_id) VALUES
(NOW(), 5), -- Giỏ hàng của student01
(NOW(), 6), -- Giỏ hàng của student02
(NOW(), 7); -- Giỏ hàng của student03

INSERT INTO cart_item ( price, added_at, course_id, cart_id) VALUES
-- 🧍 student01 (cart_id = 1)
( 500000, NOW(), 1, 1),   
( 800000, NOW(), 2, 1),  
( 700000, NOW(), 3, 1),
( 900000, NOW(), 4, 1);








