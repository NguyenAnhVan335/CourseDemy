<div align="center">

# 🎓 CourseDemy

**Nền tảng học tập và bán khóa học lập trình trực tuyến**

*Sản phẩm môn học: **Lập trình Web bằng Java***

![Java](https://img.shields.io/badge/Java-ED8B00?style=for-the-badge&logo=openjdk&logoColor=white)
![Web](https://img.shields.io/badge/Java_Web-007396?style=for-the-badge&logo=java&logoColor=white)
![Database](https://img.shields.io/badge/Database-SQL-4479A1?style=for-the-badge&logo=postgresql&logoColor=white)
![Status](https://img.shields.io/badge/Status-Completed-brightgreen?style=for-the-badge)

</div>

---

## 📖 Giới thiệu

**CourseDemy** là ứng dụng web thương mại điện tử chuyên cung cấp các khóa học lập trình trực tuyến. Hệ thống cho phép học viên dễ dàng tìm kiếm, xem chi tiết, mua khóa học và theo dõi quá trình học tập; đồng thời hỗ trợ quản trị viên quản lý khóa học, danh mục, người dùng và đơn hàng một cách trực quan.

Dự án được xây dựng nhằm áp dụng thực tế kiến thức của môn **Lập trình Web bằng Java** (mô hình MVC, xử lý request/response, kết nối cơ sở dữ liệu và phân quyền người dùng).

---

## ✨ Tính năng chính

### 👤 Dành cho Học viên (User)
- Đăng ký, đăng nhập và quản lý thông tin cá nhân.
- Tìm kiếm, lọc khóa học theo danh mục, mức giá hoặc trình độ.
- Xem chi tiết khóa học: mô tả, lộ trình bài học, thông tin giảng viên và đánh giá.
- Thêm khóa học vào giỏ hàng, thanh toán đơn hàng.
- Truy cập danh sách khóa học đã mua trong khu vực học tập cá nhân.

### 🛠️ Dành cho Quản trị viên (Admin)
- Quản lý khóa học (thêm, sửa, xóa, cập nhật nội dung/bài giảng).
- Quản lý danh mục khóa học.
- Quản lý tài khoản người dùng và phân quyền.
- Quản lý đơn hàng và theo dõi trạng thái thanh toán.
- Thống kê tổng quan (số lượng khóa học, học viên, doanh thu).

---

## 🏗️ Công nghệ sử dụng

| Thành phần | Công nghệ |
| :--- | :--- |
| **Backend** | Java (Spring Boot / Servlet - JSP) *(cập nhật theo thực tế dự án)* |
| **Frontend** | HTML5, CSS3, JavaScript, Bootstrap / JSP / Thymeleaf |
| **Cơ sở dữ liệu** | MySQL / PostgreSQL / SQL Server |
| **Kiến trúc** | MVC (Model - View - Controller) |
| **Quản lý mã nguồn** | Git & GitHub |

---

## 🚀 Hướng dẫn cài đặt và chạy dự án

### 1. Yêu cầu môi trường
- **JDK**: Phiên bản 17 trở lên *(hoặc phiên bản bạn đang dùng)*
- **IDE**: IntelliJ IDEA / Eclipse / Visual Studio Code
- **Database**: MySQL / PostgreSQL / SQL Server
- **Build tool**: Maven hoặc Gradle

### 2. Các bước chạy
```bash
# Bước 1: Clone repository
git clone [https://github.com/NguyenAnhVan335/CourseDemy.git](https://github.com/NguyenAnhVan335/CourseDemy.git)

# Bước 2: Di chuyển vào thư mục dự án
cd CourseDemy
```

1. Tạo cơ sở dữ liệu mới và import file SQL (nếu có trong thư mục `database/`).
2. Cập nhật thông tin kết nối database (URL, username, password) trong file cấu hình (`application.properties` hoặc file kết nối DB của bạn).
3. Build và chạy ứng dụng từ IDE hoặc bằng lệnh:
   ```bash
   # Ví dụ nếu dùng Maven
   mvn spring-boot:run
   ```
4. Mở trình duyệt và truy cập `http://localhost:8080`.

---



---

## 📄 Ghi chú

Dự án được thực hiện phục vụ mục đích học tập cho môn **Lập trình Web bằng Java**.
Mọi góp ý hoặc đóng góp đều được hoan nghênh!
