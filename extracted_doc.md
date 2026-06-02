| Module/môn: Lập trình web cơ bản (Java) | Số hiệu assignment: | % điểm: 60% |
| --- | --- | --- |
| Người điều phối của FPT Polytechnic: | Ngày ban hành: |  |
| Bài assignment này đòi hỏi sinh viên phải dùng khoảng 35h làm để hoàn thành |  |  |
| Tương ứng với mục tiêu môn học:- Giải thích cơ chế hoạt động của Web (HTTP, Request/Response, Servlet Lifecycle).- Thiết kế và triển khai ứng dụng Web theo mô hình MVC.- Xây dựng hệ thống CRUD sử dụng JDBC - Phát triển giao diện JSP với EL, JSTL và Layout chuẩn MVC.- Triển khai xác thực, phân quyền bằng Session và Filter.- Tích hợp JPA, xây dựng API JSON và Ajax.- Phân tích lỗi, debug và tối ưu hệ thống cơ bản |  |  |

========================

Assignment: Lập trình web cơ bản

| Mục tiêu cụ thể | Sau bài assignment này , sinh viên cần đặt được:- Thiết kế và triển khai ứng dụng Web theo mô hình MVC.- Xây dựng hệ thống CRUD sử dụng JDBC - Phát triển giao diện JSP với EL, JSTL và Layout chuẩn MVC.- Triển khai xác thực, phân quyền bằng Session và Filter.- Tích hợp JPA, xây dựng API JSON và Ajax.- Phân tích lỗi, debug và tối ưu hệ thống cơ bản |
| --- | --- |
| Các công cụ cần có | IntelliJ IDEA hoặc Visual Studio codeSQL Server 2022 hoặc mysqlJDK 17+Tomcat 10+ |
| Tài nguyên | Thư mục tài nguyên đi kèm |

# ĐẶT VẤN ĐỀ

Công ty OE chuyên cung cấp dịch vụ giải trí cho các doanh nghiệp. Khi một doanh nghiệp có sự kiện họ tìm đến OE để đặt các tiểu phẩm hài phục vụ quan khách trong sự kiện. OE mong muốn có một website giới thiệu các trích đoạn tiểu phẩm (video) của mình nhằm phục vụ miễn phí cho cộng đồng, đồng thời qua đó tìm kiếm khách hàng.

YÊU CẦU CỦA KHÁCH HÀNG

Các chức năng thiết yếu mà OE mong muốn gồm 2 phần, 1 dành cho người sử dụng và phần còn lại là cho nhân viên quản trị của công ty:

Phần 1: Dành cho khách hàng

Trang chủ

Hiển thị 6 tiểu phẩm cùng với các nút điều hướng (đầu, cuối, trước, sau) để xem thêm. Các tiểu phẩm được sắp xếp giảm dần theo số lượt xem.

Thông tin hiển thị cho mỗi tiểu phẩm gồm: 

Poster (hình đại diện)

Title (tên chủ đề)

2 nút tương tác là Like và Share

Xử lý tương tác

[Poster.Click]: Chuyển sang trang chi tiết (mô tả bên dưới) đồng thời ghi nhận tiểu phẩm này trở thành tiểu phẩm đã xem của người sử dụng đó.

[Like.Click]: Ghi nhận tiểu phẩm trở thành yêu thích của người xem

[Share.Click]: Gửi liên kết của tiểu phẩm đến người thân, bạn bè thông qua email. Từ email bạn bè có thể click vào liên kết đó để xem trích đoạn tiểu phẩm.

Trang chi tiết

Hiển thị thông tin chi tiết của tiểu phẩm và các tiểu phẩm mà người dùng đã xem (để người dùng có thể xem lại). Thông tin chi tiết của mỗi tiểu phẩm gồm:

Video (được lấy từ youtube)

Title

Description (mô tả tiểu phẩm)

2 nút Like và Share

Trang yêu thích của khách hàng

Hiển thị tất cả các tiểu phẩm yêu thích của người sử dụng này. Mỗi tiểu phẩm trình bày tương tự trên trang chủ tuy nhiên thay nút Like bằng nút Unlike để khi người sử dụng nhấp vào nút này thì sẽ gỡ tiểu phẩm khỏi danh sách yêu thích của họ.

Yêu cầu bảo mật

Phải đăng nhập trước khi thực hiện các tương tác như Like, Share, Unlike và xem tiểu phẩm yêu thích của mình.

Để có tài khoản đăng nhập, người sử dụng phải đăng ký trước. Website cũng cung cấp các trang web để thực hiện các chức năng liên quan đến tài khoản như: đổi mật khẩu, lấy lại mật khẩu đã quên, cập nhật thông tin tài khoản và đăng xuất.

Sau khi đăng ký thành công cần gửi email chào mừng.

Sau khi tìm thấy mật khẩu cần gửi email qua email đã đăng ký để đảm bảo an toàn.

Phần 2: Dành cho nhân viên quản trị:

Nhân viên quản trị cũng hoạt động như khách hàng, ngoài ra có quyền thực hiện các chức năng sau:

Quản lý tiểu phẩm: Thực hiện các công việc xem, thêm, sửa và xóa các tiểu phẩm.

Quản lý khách hàng: Được phép xem cập nhật và xóa khách hàng.

Báo cáo – Thống kê

Thống kê số người yêu thích của từng tiểu phẩm

Lọc người yêu thích theo tiểu phẩm

Lọc người nhận theo tiểu phẩm đã gửi

# YÊU CẦU THỰC HIỆN

Bạn là nhà sản xuất phần mềm được mời xây dựng website đáp ứng các yêu cầu trên của công ty OE. Hãy thực hiện các bước phân tích, thiết kế và viết mã để xây dựng website đáp ứng yêu cầu của khách hàng đặt ra.

## Y1. Đọc các loại sơ đồ theo hướng dẫn để hiểu rõ hệ thống trước khi thực hiện

## Vẽ sơ đồ Use Case

Căn cứ vào yêu cầu, hãy phân tích về các tình huống sử dụng và phác thảo sơ đồ Use Case để có cái nhìn tổng quan về các tình huống sử dụng của hệ thống.

## Vẽ sơ đồ ERD

Căn cứ vào yêu cầu, hãy phân tích về thông tin và dữ liệu cần thiết và phác thảo sơ đồ ERD để có cái nhìn tổng quan về dữ liệu của hệ thống.

## Thiết kế giao diện

Căn cứ vào yêu cầu và các sơ đồ đã phân tích để phác thảo giao diện tổng thể và các chức năng sử dụng cần thiết cho website.

## Y2. Thực hiện dự án

Thực hiện dự án đúng như bản thiết kế trong phần hướng dẫn thức hiện. Cụ thể:

Y2.1 Thiết kế CSDL

Y2.2 Thiết kế giao diện

Y2.3 Viết Servlet và JSP thực hiện đúng yêu cầu đã mô tả trong phẫn hướng dẫn

## Y3. Vẽ sơ đồ Class Diagram

Hãy mô tả sự phụ thuộc lẫn nhau giữa các class và interface của dự án thông qua các mối quan hệ như: extends, implements và use (sử dụng).

Nên chia thành các nhóm để dễ vẽ:

DAO và Entity

Servlet, DAO, Entity, JSP

## Y4. Tích hợp sử dụng AI

Sử dụng các công cụ AI (như GitHub Copilot hoặc ChatGPT API) để:

Tự động phát sinh dữ liệu mẫu (Mock data) cho hệ thống

Đọc các sơ đồ UseCase, class diagram do bạn thiết kế, sau đó phân tích ưu nhược điểm và gợi ý các thiết kế tốt hơn

Cung cấp mã nguồn Yêu Cầu 2 cho AI, yêu cầu AI bổ sung các validation mà bạn còn thiếu

# HƯỚNG DẪN THỰC HIỆN

Sơ đồ Use Cases

Căn cứ vào yêu cầu của khách hàng, chúng ta phác thảo sơ đồ use case (mô tả các tình huống sử dụng) của hệ thống website như sau:



![áº¢nh](file:///h:/asm/unzipped_asm/word/media/image1.png)



Sơ đồ Entity Relationship Diagram

Phân tích ở góc độ dữ liệu phục vụ cho các hoạt động nghiệp vụ được mô tả từ yêu cầu khách hàng, chúng ta phác thảo sơ đồ ERD (mô tả mối liên hệ giữa các thực thể) như sau:



![áº¢nh](file:///h:/asm/unzipped_asm/word/media/image2.png)



Thiết kế giao diện cho người dùng

Căn cứ vào yêu cầu của khách hàng, các sơ đồ Use Case và ERD chúng ta phác thảo giao diện các chức năng phục vụ cho người sử dụng như sau:

Layout khách hàng

Tất cả các trang web phục vụ người dùng phải chứa thanh menu sau đây



![áº¢nh](file:///h:/asm/unzipped_asm/word/media/image3.png)



| Sự kiện | Hành động | Bảo mật |
| --- | --- | --- |
| [Online Entertainment].Click | Trang chủ |  |
| [My Favorites].Click | Trang chứa các video yêu thích | Login |
| [My Account/Login].Click | Trang đăng nhập |  |
| [My Account/Forgot Password].Click | Trang đổi mật khẩu | Login |
| [My Account/Registration].Click | Trang đăng ký |  |
| [My Account/Logoff].Click | Đăng xuất, về trang chủ | Login |
| [My Account/Change Password].Click | Trang đổi mật khẩu | Login |
| [My Account/Edit Profile].Click | Trang cập nhật tài khoản | Login |

Trang chủ



![áº¢nh](file:///h:/asm/unzipped_asm/word/media/image4.png)



| Sự kiện | Hành động | Bảo mật |
| --- | --- | --- |
| Khởi đầu | Hiển thị 6 tiểu phẩm, giảm dần theo số lượt xem |  |
| [Poster].Click | Trang chi tiếtGhi nhận tiểu phẩm đã xem bằng cookieTăng số lược xem của tiểu phẩm |  |
| [Like].Click | Ghi nhận tiểu phẩm yêu thích của người sử dụng | Login |
| [Share].Click | Trang chia sẻ tiểu phẩm | Login |
| [\<] | Trang đầu |  |
| [<<] | Trang trước |  |
| [>>] | Trang sau |  |
| [>\] | Trang cuối |  |

Trang chi tiết



![áº¢nh](file:///h:/asm/unzipped_asm/word/media/image5.png)



| Sự kiện | Hành động | Bảo mật |
| --- | --- | --- |
| Khởi đầu | Hiển thị thông tin chi tiết (video, title, description)Hiển thị các tiểu phẩm đã xem (lấy từ cookie) |  |
| [Poster].Click[Title].Click | Trang chi tiết |  |
| [Like].Click | Ghi nhận tiểu phẩm yêu thích của người sử dụng | Login |
| [Share].Click | Trang chia sẻ tiểu phẩm | Login |

Trang chia sẻ



![áº¢nh](file:///h:/asm/unzipped_asm/word/media/image6.png)



| Sự kiện | Hành động | Bảo mật |
| --- | --- | --- |
| [Send].Click | Gửi link của tiểu phẩm được chọn đến các email nhập vào (các email cách nhau dấu phẩy hoặc chấm phẩy) | Login |

Trang yêu thích



![áº¢nh](file:///h:/asm/unzipped_asm/word/media/image7.png)



| Sự kiện | Hành động | Bảo mật |
| --- | --- | --- |
| Khởi đầu | Hiển thị tất cả các tiểu phẩm yêu thích của người sử dụng | Login |
| [Poster].Click | Trang chi tiết |  |
| [Unlike].Click | Bỏ ghi nhận tiểu phẩm yêu thích của người sử dụng | Login |
| [Share].Click | Trang chia sẻ tiểu phẩm | Login |

Trang đăng nhập



![áº¢nh](file:///h:/asm/unzipped_asm/word/media/image8.png)



| Sự kiện | Hành động | Bảo mật |
| --- | --- | --- |
| Khởi đầu | Hiển thị username và password đã ghi nhớ lên form |  |
| [Send].Click | Kiểm tra dữ liệu formKiểm tra sự tồn tại của userDuy trì thông tin user vào sessionGhi nhớ tài khoản (bằng cookie) nếu có check Remember meXóa ghi nhớ tài khoản nếu không check Remember meTrở về trang được yêu cầu bảo mật trước đó (nếu có) |  |

Quản lý tài khoản

Đăng ký



![áº¢nh](file:///h:/asm/unzipped_asm/word/media/image9.png)



| Sự kiện | Hành động | Bảo mật |
| --- | --- | --- |
| [Sign Up].Click | Kiểm tra dữ liệu formThêm mới một người sử dụngGửi email chào |  |

Quên mật khẩu



![áº¢nh](file:///h:/asm/unzipped_asm/word/media/image10.png)



| Sự kiện | Hành động | Bảo mật |
| --- | --- | --- |
| [Retrieve].Click | Kiểm tra dữ liệu nhập vào formGửi mật khẩu qua email nếu thông tin chính xác |  |

Đổi mật khẩu



![áº¢nh](file:///h:/asm/unzipped_asm/word/media/image11.png)



| Sự kiện | Hành động | Bảo mật |
| --- | --- | --- |
| [Change].Click | Kiểm tra dữ liệu nhập vào formCập nhật mật khẩuCập nhật lại thông tin user trong session | Login |

Cập nhật tài khoản



![áº¢nh](file:///h:/asm/unzipped_asm/word/media/image12.png)



| Sự kiện | Hành động | Bảo mật |
| --- | --- | --- |
| Khởi đầu | Hiển thị thông tin user lấy từ session lên form | Login |
| [Update].Click | Kiểm tra dữ liệu nhập vào formCập nhật thông tin tài khoảnCập nhật lại thông tin user trong session | Login |

Thiết kế giao diện cho nhân viên

Căn cứ vào yêu cầu của khách hàng, các sơ đồ Use Case và ERD chúng ta phác thảo giao diện các chức năng phục vụ cho nhân viên quản trị như sau:

Layout quản trị

Tất cả các trang dành cho nhân viên đều phải được đăng nhập với vai trò là admin và phải bao gồm menu sau đây



![áº¢nh](file:///h:/asm/unzipped_asm/word/media/image13.png)



| Sự kiện | Hành động | Bảo mật |
| --- | --- | --- |
| [Home].Click | Trang chủ |  |
| [Videos].Click | Trang quản lý tiểu phẩm | Admin |
| [Users].Click | Trang quản lý người sử dụng | Admin |
| [Reports].Click | Trang báo cáo, thống kê | Admin |

Quản lý video



![áº¢nh](file:///h:/asm/unzipped_asm/word/media/image14.png)





![áº¢nh](file:///h:/asm/unzipped_asm/word/media/image15.png)



| Sự kiện | Hành động | Bảo mật |
| --- | --- | --- |
| Khởi đầu, [Reset].Click | Hiển thị form trốngHiển thị 10 tiểu phẩmVô hiệu hóa [Update] và [Delete] | Admin |
| [Edit].Click | Hiển thị tiểu phẩm được chọn lên formVô hiệu hóa [Create] | Admin |
| [Create].Click | Kiểm tra dữ liệu formThêm mới tiểu phẩmChuyển về trạng thái [khởi đầu] | Admin |
| [Update].Click | Kiểm tra dữ liệu formCập nhật thông tin tiểu phẩmChuyển về trạng thái [Edit] | Admin |
| [Delete].Click | Xóa tiểu phẩm đang xemChuyển về trạng thái [khởi đầu] | Admin |
| [\<,<<,>>,>\].Click | Chuyển đến trang phù hợpChuyển về trạng thái [khởi đầu] | Admin |

Quản lý người sử dụng



![áº¢nh](file:///h:/asm/unzipped_asm/word/media/image16.png)





![áº¢nh](file:///h:/asm/unzipped_asm/word/media/image17.png)



| Sự kiện | Hành động | Bảo mật |
| --- | --- | --- |
| Khởi đầu | Hiển thị form trốngHiển thị 10 người sử dụngVô hiệu hóa [Update] và [Delete] | Admin |
| [Edit].Click | Hiển thị người sử dụng được chọn lên form | Admin |
| [Update].Click | Kiểm tra dữ liệu formCập nhật thông tin người sử dụngChuyển về trạng thái [Edit] | Admin |
| [Delete].Click | Xóa người sử dụng đang xemChuyển về trạng thái [khởi đầu] | Admin |
| [\<,<<,>>,>\].Click | Chuyển đến trang phù hợpChuyển về trạng thái [khởi đầu] | Admin |

Báo cáo – Thống kê

Thống kê số người yêu thích từng tiểu phẩm



![áº¢nh](file:///h:/asm/unzipped_asm/word/media/image18.png)



| Sự kiện | Hành động | Bảo mật |
| --- | --- | --- |
| Khởi đầu | Tổng hợp dữ liệu từ FavoriteHiển thị thông tin tổng hợp lên lưới | Admin |

Lọc người yêu thích từng tiểu phẩm



![áº¢nh](file:///h:/asm/unzipped_asm/word/media/image19.png)



| Sự kiện | Hành động | Bảo mật |
| --- | --- | --- |
| Khởi đầu | Đỗ các video có yêu thích vào select box | Admin |
| [Video Title].Select | Lọc các Favorite theo video được chọnHiển thị các user của các Favorite đã lọc lên bảng | Admin |

Lọc người gửi & người nhận từng tiểu phẩm được chia sẻ



![áº¢nh](file:///h:/asm/unzipped_asm/word/media/image20.png)



| Sự kiện | Hành động | Bảo mật |
| --- | --- | --- |
| Khởi đầu | Đỗ các video có chia sẻ vào select box | Admin |
| [Video Title].Select | Lọc các Share theo video được chọnHiển thị các user và share đã lọc lên bảng | Admin |

# MÔ TẢ SẢN PHẨM PHẢI NỘP

Thư mục BaoCao chứa file BaoCao.doc

Thư mục Source chứa toàn bộ ứng dụng

Thư mục Database chứa file database.sql chứa mã script tạo CSDL

# THANG ĐÁNH GIÁ

| A(70%‐100%) | Y1. Hiểu rõ yêu cầu thông qua Y1Y2. Sản phẩm chạy đúng như bản thiết kếY3 & Y4. Vẽ đầy đủ các loại sơ đồ yêu cầuCó hàm lượng sáng tạo (cải tiến, bổ sung thêm) làm cho ứng dụng phù hợp hơn với thực tế |
| --- | --- |
| B60%‐69%(đáp ứng phong cách thiết kế) | Y1. Hiểu rõ yêu cầu thông qua Y1Y2. Sản phẩm thực hiện được 90% |
| C50%‐59% | Y1. Hiểu rõ yêu cầu thông qua Y1Y2. Sản phẩm thực hiện được 70% trong đó phải bao gồm các chức năng CRUD (Sản phẩm chạy được các chức năng xem, thêm, xóa sửa một cách hoàn chỉnh) |
| TRƯỢT(< 50%)(không đáp ứng yêu cầu nộp bài) | Không nộp đủ các sản phẩm được mô tả trong mục Sản phẩm phải nộpỨng dụng không chạy |

