# LAB2 CONTEXT — JSP/Servlet
## TECH STACK (BẮT BUỘC)
- Java 17
- Jakarta EE 10 (KHÔNG dùng javax.*, CHỈ dùng jakarta.*)
- Apache Tomcat 10.1+
- Maven (WAR packaging)
- IDE target: Apache NetBeans IDE 25
- JSP/Servlet (KHÔNG dùng Spring, KHÔNG dùng Spring Boot)
- Namespace import: jakarta.servlet.*, jakarta.servlet.http.*
- Annotation: @WebServlet (KHÔNG dùng web.xml mapping)

## CẤU TRÚC PROJECT (Maven Standard)
ASM/
├── pom.xml
├── CLAUDE.md
└── src/
    └── main/
        ├── java/
        │   └── com/javaweb/
        │       ├── model/       ← JavaBean (POJO)
        │       └── servlet/     ← HttpServlet classes
        └── webapp/
            ├── WEB-INF/
            │   └── web.xml
            └── views/
                ├── user/        ← Các trang JSP cho khách hàng
                └── admin/       ← Các trang JSP cho quản trị viên

## pom.xml — DEPENDENCY BẮT BUỘC
```xml
<dependency>
  <groupId>jakarta.servlet</groupId>
  <artifactId>jakarta.servlet-api</artifactId>
  <version>6.0.0</version>
  <scope>provided</scope>
</dependency>
<dependency>
  <groupId>jakarta.servlet.jsp</groupId>
  <artifactId>jakarta.servlet.jsp-api</artifactId>
  <version>3.1.0</version>
  <scope>provided</scope>
</dependency>
<dependency>
  <groupId>jakarta.servlet.jsp.jstl</groupId>
  <artifactId>jakarta.servlet.jsp.jstl-api</artifactId>
  <version>3.0.0</version>
</dependency>
```

## BÀI TẬP
### Bài 1: Phân tích, Thiết kế hệ thống & CSDL (Yêu cầu 1 & Yêu cầu 3)
- Mô tả: Phân tích nghiệp vụ dựa trên yêu cầu của công ty giải trí OE. Xây dựng các sơ đồ thiết kế hệ thống và cơ sở dữ liệu.
- File cần tạo: Các sơ đồ (Use Case, ERD, Class Diagram) và file script `database.sql`.
- Yêu cầu kỹ thuật: Class Diagram cần thể hiện rõ sự phụ thuộc giữa Servlet, DAO, Entity và JSP thông qua extends, implements, use. ERD cần hỗ trợ cho các tính năng xem video, lịch sử xem, yêu thích và chia sẻ qua email.
- Hình minh họa: Sơ đồ Use Case (tham khảo image1.png), Sơ đồ ERD (tham khảo image2.png).

### Bài 2: Phát triển phân hệ Khách hàng / User (Yêu cầu 2 - Phần 1)
- Mô tả: Xây dựng các chức năng tương tác cho người dùng trên nền tảng Website xem tiểu phẩm hài.
- File cần tạo: Các Class thuộc model/servlet cho phần User, các trang giao diện JSP lưu ở thư mục `views/user/`.
- Yêu cầu kỹ thuật:
  - Trang chủ hiển thị top 6 tiểu phẩm nhiều lượt xem nhất, hỗ trợ phân trang.
  - Duy trì phiên đăng nhập bằng `Session` và sử dụng `Cookie` cho chức năng ghi nhớ tài khoản (Remember me) cũng như lưu lịch sử các video đã xem.
  - Các chức năng Like (Yêu thích), Share (Gửi email) và xem danh sách Yêu thích yêu cầu xác thực đăng nhập.
  - Tích hợp tính năng gửi Email (chào mừng khi đăng ký, gửi mật khẩu mới khi quên pass, gửi link video khi share).
- Hình minh họa: Layout khách hàng (image3.png), Trang chủ (image4.png), Chi tiết video (image5.png), Chia sẻ (image6.png), Yêu thích (image7.png), Các trang Auth/Profile (từ image8.png đến image12.png).

### Bài 3: Phát triển phân hệ Quản trị viên / Admin (Yêu cầu 2 - Phần 2)
- Mô tả: Xây dựng khu vực quản trị dữ liệu riêng biệt và an toàn dành cho ban quản trị.
- File cần tạo: Filter phân quyền Admin, các Class thuộc model/servlet cho Admin, các trang JSP lưu ở `views/admin/`.
- Yêu cầu kỹ thuật:
  - Xây dựng chức năng CRUD (Xem, thêm, sửa, xóa) quản lý danh sách Video và danh sách Người sử dụng. Có phân trang (10 mục/trang).
  - Xây dựng 3 dạng báo cáo thống kê: Lượt Like của từng video, Lọc danh sách người dùng Like theo video, Lọc thông tin người gửi/nhận khi Share theo video.
- Hình minh họa: Layout Admin (image13.png), Quản lý Video (image14.png, image15.png), Quản lý User (image16.png, image17.png), Báo cáo thống kê (image18.png, image19.png, image20.png).

### Bài 4: Tích hợp AI vào phát triển phần mềm (Yêu cầu 4)
- Mô tả: Ứng dụng trí tuệ nhân tạo nhằm tối ưu hóa quy trình làm Assignment.
- File cần tạo: Tài liệu báo cáo hoặc file chứa Mock Data sinh tự động. Cập nhật mã nguồn có thêm Validation.
- Yêu cầu kỹ thuật: Sử dụng AI để sinh dữ liệu mẫu (Mock data) cho CSDL, phân tích ưu nhược điểm của các sơ đồ thiết kế vừa vẽ, đồng thời tự động bổ sung validation vào hệ thống.
- Hình minh họa: Không có trong docx (sử dụng ảnh chụp thực tế màn hình chat với AI).

LƯU Ý CHUNG
• TUYỆT ĐỐI không import javax.servlet — NetBeans 25 + Tomcat 10.1 chỉ nhận jakarta.*
• Mọi JSP phải có: <%@ page contentType="text/html;charset=UTF-8" %>
• EL expression dùng trực tiếp: ${user.username}, không cần scriptlet
• JSTL: <%@ taglib prefix="c" uri="jakarta.tags.core" %>
