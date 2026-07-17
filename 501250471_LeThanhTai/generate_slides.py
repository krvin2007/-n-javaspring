import os
import sys
import subprocess

# Tự động cài đặt thư viện python-pptx nếu chưa có
try:
    import pptx
except ImportError:
    print("Library 'python-pptx' not found. Installing automatically...")
    subprocess.check_call([sys.executable, "-m", "pip", "install", "python-pptx"])
    import pptx

from pptx import Presentation
from pptx.util import Inches, Pt
from pptx.dml.color import RGBColor
from pptx.enum.text import PP_ALIGN

def create_presentation():
    prs = Presentation()
    
    # Thiết lập kích thước slide 16:9 (Rộng: 13.33 inches, Cao: 7.5 inches)
    prs.slide_width = Inches(13.333)
    prs.slide_height = Inches(7.5)
    
    # ------------------ KHAI BÁO MÀU SẮC CHỦ ĐẠO ------------------
    NAVY = RGBColor(24, 43, 73)      # Xanh navy (Nền chính slide tiêu đề, Header)
    BLUE = RGBColor(41, 128, 185)    # Xanh dương slate (Accent, nút)
    LIGHT_BG = RGBColor(245, 247, 250) # Xám nhạt (Nền các slide nội dung)
    DARK_TEXT = RGBColor(33, 37, 41) # Chữ chính
    MUTED_TEXT = RGBColor(127, 140, 141) # Chữ mờ, footer
    WHITE = RGBColor(255, 255, 255)  # Trắng
    
    # ------------------ HÀM TIỆN ÍCH TẠO SLIDE ------------------
    
    # 1. Tạo Slide Tiêu Đề
    def add_title_slide(title, subtitle, details):
        blank_layout = prs.slide_layouts[6]
        slide = prs.slides.add_slide(blank_layout)
        
        # Background màu Navy tối
        background = slide.background
        fill = background.fill
        fill.solid()
        fill.fore_color.rgb = NAVY

        # Tên trường ở góc trái trên cùng
        school_box = slide.shapes.add_textbox(Inches(0.6), Inches(0.5), Inches(10.0), Inches(0.5))
        stf = school_box.text_frame
        sp = stf.paragraphs[0]
        sp.text = "TRƯỜNG CAO ĐẲNG CÔNG NGHỆ THÔNG TIN"
        sp.font.size = Pt(14)
        sp.font.bold = True
        sp.font.color.rgb = BLUE
        sp.font.name = "Arial"
        
        # Tiêu đề lớn
        title_box = slide.shapes.add_textbox(Inches(1.0), Inches(1.5), Inches(11.333), Inches(2.0))
        tf = title_box.text_frame
        tf.word_wrap = True
        p = tf.paragraphs[0]
        p.text = title
        p.font.size = Pt(40)
        p.font.bold = True
        p.font.color.rgb = WHITE
        p.font.name = "Arial"
        p.alignment = PP_ALIGN.CENTER
        
        # Tiêu đề phụ
        if subtitle:
            p2 = tf.add_paragraph()
            p2.text = subtitle
            p2.font.size = Pt(22)
            p2.font.bold = True
            p2.font.color.rgb = BLUE
            p2.font.name = "Arial"
            p2.alignment = PP_ALIGN.CENTER
            p2.space_before = Pt(15)
            
        # Chi tiết SV, GVHD
        details_box = slide.shapes.add_textbox(Inches(1.5), Inches(4.2), Inches(10.333), Inches(2.5))
        dtf = details_box.text_frame
        dtf.word_wrap = True
        for i, detail in enumerate(details):
            if i == 0:
                dp = dtf.paragraphs[0]
            else:
                dp = dtf.add_paragraph()
            dp.text = detail
            dp.font.size = Pt(18)
            dp.font.color.rgb = RGBColor(200, 214, 229)
            dp.font.name = "Arial"
            dp.alignment = PP_ALIGN.CENTER
            dp.space_before = Pt(8)
            
    # 2. Tạo Slide Nội dung dạng Bullet Points thông thường
    def add_bullet_slide(title, bullets, footer="Lê Thành Tài - 501250471"):
        blank_layout = prs.slide_layouts[6]
        slide = prs.slides.add_slide(blank_layout)
        
        # Background xám nhạt
        background = slide.background
        fill = background.fill
        fill.solid()
        fill.fore_color.rgb = LIGHT_BG
        
        # Header Navy
        header_shape = slide.shapes.add_shape(1, Inches(0), Inches(0), Inches(13.333), Inches(1.2))
        header_shape.fill.solid()
        header_shape.fill.fore_color.rgb = NAVY
        header_shape.line.fill.background()
        
        # Tiêu đề trong Header
        txBox = slide.shapes.add_textbox(Inches(0.5), Inches(0.15), Inches(12.333), Inches(0.9))
        tf = txBox.text_frame
        tf.word_wrap = True
        p = tf.paragraphs[0]
        p.text = title
        p.font.size = Pt(36)
        p.font.bold = True
        p.font.color.rgb = WHITE
        p.font.name = "Arial"
        p.alignment = PP_ALIGN.LEFT
        
        # Nội dung Bullet Points
        content_box = slide.shapes.add_textbox(Inches(1.0), Inches(1.8), Inches(11.333), Inches(4.7))
        ctf = content_box.text_frame
        ctf.word_wrap = True
        
        for i, bullet in enumerate(bullets):
            if i == 0:
                p = ctf.paragraphs[0]
            else:
                p = ctf.add_paragraph()
            
            if bullet.startswith("  - ") or bullet.startswith("    - "):
                p.text = bullet.strip().lstrip("- ")
                p.level = 1
                p.font.size = Pt(18)
                p.font.color.rgb = RGBColor(90, 100, 110)
            else:
                p.text = bullet.strip().lstrip("* ").lstrip("- ")
                p.level = 0
                p.font.size = Pt(22)
                p.font.bold = True
                p.font.color.rgb = DARK_TEXT
                if i > 0:
                    p.space_before = Pt(12)
            p.font.name = "Arial"
            
        # Footer
        add_footer(slide, footer)

    def add_footer(slide, text):
        footer_box = slide.shapes.add_textbox(Inches(1.0), Inches(6.8), Inches(11.333), Inches(0.4))
        ftf = footer_box.text_frame
        fp = ftf.paragraphs[0]
        fp.text = text
        fp.font.size = Pt(11)
        fp.font.color.rgb = MUTED_TEXT
        fp.font.name = "Arial"

    # 3. Tạo Slide Kiến Trúc MVC dưới dạng Các Khối Box
    def add_mvc_slide(title, footer="Lê Thành Tài - 501250471"):
        blank_layout = prs.slide_layouts[6]
        slide = prs.slides.add_slide(blank_layout)
        
        background = slide.background
        fill = background.fill
        fill.solid()
        fill.fore_color.rgb = LIGHT_BG
        
        header_shape = slide.shapes.add_shape(1, Inches(0), Inches(0), Inches(13.333), Inches(1.2))
        header_shape.fill.solid()
        header_shape.fill.fore_color.rgb = NAVY
        header_shape.line.fill.background()
        
        txBox = slide.shapes.add_textbox(Inches(0.5), Inches(0.15), Inches(12.333), Inches(0.9))
        tf = txBox.text_frame
        p = tf.paragraphs[0]
        p.text = title
        p.font.size = Pt(36)
        p.font.bold = True
        p.font.color.rgb = WHITE
        p.font.name = "Arial"
        
        col_width = Inches(2.6)
        col_height = Inches(4.2)
        y_pos = Inches(1.8)
        x_positions = [Inches(0.8), Inches(3.8), Inches(6.8), Inches(9.8)]
        
        components = [
            {"name": "VIEW\n(Thymeleaf Templates)", "color": RGBColor(46, 204, 113), 
             "desc": "• Render giao diện HTML\n• Nhận hành động của User\n• Gửi Request về Server\n• Sử dụng Thymeleaf Layout để chia sẻ cấu trúc"},
            {"name": "CONTROLLER\n(Spring Web MVC)", "color": RGBColor(52, 152, 219), 
             "desc": "• Tiếp nhận Request\n• Điều hướng & Gọi Service\n• Trả dữ liệu Model về View\n• Ví dụ: AuthController, ProductController..."},
            {"name": "SERVICE\n(Tầng nghiệp vụ)", "color": RGBColor(155, 89, 182), 
             "desc": "• Giải quyết logic nghiệp vụ\n• Xử lý, tính toán giỏ hàng\n• Trung gian giữa Controller và dữ liệu (Repository)"},
            {"name": "REPOSITORY / DB\n(JPA & MySQL)", "color": RGBColor(230, 126, 34), 
             "desc": "• Kết nối CSDL MySQL\n• Tự động sinh truy vấn thông qua Spring Data JPA\n• Quản lý các Entity (Customer, Cart, Product...)"}
        ]
        
        for i, comp in enumerate(components):
            shape = slide.shapes.add_shape(1, x_positions[i], y_pos, col_width, col_height)
            shape.fill.solid()
            shape.fill.fore_color.rgb = comp["color"]
            shape.line.fill.background()
            
            stf = shape.text_frame
            stf.word_wrap = True
            
            sp1 = stf.paragraphs[0]
            sp1.text = comp["name"]
            sp1.font.size = Pt(18)
            sp1.font.bold = True
            sp1.font.color.rgb = WHITE
            sp1.font.name = "Arial"
            sp1.alignment = PP_ALIGN.CENTER
            
            sp2 = stf.add_paragraph()
            sp2.text = comp["desc"]
            sp2.font.size = Pt(14)
            sp2.font.color.rgb = WHITE
            sp2.font.name = "Arial"
            sp2.alignment = PP_ALIGN.LEFT
            sp2.space_before = Pt(15)
            
            if i < 3:
                arrow = slide.shapes.add_shape(37, x_positions[i] + col_width + Inches(0.1), y_pos + Inches(1.8), Inches(0.2), Inches(0.4))
                arrow.fill.solid()
                arrow.fill.fore_color.rgb = MUTED_TEXT
                arrow.line.fill.background()
                
        add_footer(slide, footer)

    # 4. Slide Các Thực Thể Cơ Sở Dữ Liệu dạng Grid 4x2
    def add_db_slide(title, entities, footer="Lê Thành Tài - 501250471"):
        blank_layout = prs.slide_layouts[6]
        slide = prs.slides.add_slide(blank_layout)
        
        background = slide.background
        fill = background.fill
        fill.solid()
        fill.fore_color.rgb = LIGHT_BG
        
        header_shape = slide.shapes.add_shape(1, Inches(0), Inches(0), Inches(13.333), Inches(1.2))
        header_shape.fill.solid()
        header_shape.fill.fore_color.rgb = NAVY
        header_shape.line.fill.background()
        
        txBox = slide.shapes.add_textbox(Inches(0.5), Inches(0.15), Inches(12.333), Inches(0.9))
        tf = txBox.text_frame
        p = tf.paragraphs[0]
        p.text = title
        p.font.size = Pt(36)
        p.font.bold = True
        p.font.color.rgb = WHITE
        p.font.name = "Arial"
        
        # Thiết lập Grid 4 cột x 2 dòng
        col_w = Inches(2.7)
        col_h = Inches(2.0)
        xs = [Inches(0.8), Inches(3.8), Inches(6.8), Inches(9.8)]
        ys = [Inches(1.8), Inches(4.2)]
        
        for idx, ent in enumerate(entities):
            col_idx = idx % 4
            row_idx = idx // 4
            
            shape = slide.shapes.add_shape(1, xs[col_idx], ys[row_idx], col_w, col_h)
            shape.fill.solid()
            shape.fill.fore_color.rgb = WHITE
            shape.line.color.rgb = BLUE
            shape.line.width = Pt(2)
            
            etf = shape.text_frame
            etf.word_wrap = True
            
            ep1 = etf.paragraphs[0]
            ep1.text = ent["name"]
            ep1.font.size = Pt(18)
            ep1.font.bold = True
            ep1.font.color.rgb = NAVY
            ep1.font.name = "Arial"
            ep1.alignment = PP_ALIGN.CENTER
            
            ep2 = etf.add_paragraph()
            ep2.text = ent["desc"]
            ep2.font.size = Pt(13)
            ep2.font.color.rgb = DARK_TEXT
            ep2.font.name = "Arial"
            ep2.alignment = PP_ALIGN.CENTER
            ep2.space_before = Pt(8)
            
        add_footer(slide, footer)

    # ------------------ BẮT ĐẦU DỰNG SLIDE ------------------
    
    # Slide 1: Trang bìa
    add_title_slide(
        "Báo cáo đồ án môn học Javaspring",
        "WEB BÁN HÀNG ĐỒ CÔNG NGHỆ",
        [
            "Sinh viên thực hiện: Lê Thành Tài",
            "Mã số sinh viên (MSSV): 501250471",
            "Giảng viên hướng dẫn: Trương Như Nhật"
        ]
    )
    
    # Slide 2: Nội dung thuyết trình
    add_bullet_slide(
        "Nội Dung Thuyết Trình",
        [
            "1. Đặt vấn đề & Mục tiêu đề tài",
            "2. Tổng quan công nghệ & Kiến trúc MVC",
            "3. Thiết kế cơ sở dữ liệu (Database)",
            "4. Nghiệp vụ Giỏ hàng & Kiểm kho",
            "5. Quy trình Đặt hàng & Trừ kho tự động",
            "6. Kiểm thử tự động & Kết quả đề tài"
        ]
    )
    
    # Slide 3: Đặt vấn đề thực tế
    add_bullet_slide(
        "Đặt Vấn Đề Thực Tế",
        [
            "Sự phát triển E-commerce:",
            "  - Mua sắm trực tuyến trở thành thói quen thiết yếu của người tiêu dùng hiện đại.",
            "Thách thức đối với doanh nghiệp nhỏ:",
            "  - Chi phí duy trì gian hàng trên các sàn thương mại điện tử lớn (Shopee, Lazada) ngày càng cao.",
            "  - Bị hạn chế khả năng tự quản lý dữ liệu khách hàng và xây dựng bản sắc thương hiệu riêng.",
            "Yêu cầu thực tiễn:",
            "  - Cần một giải pháp website bán hàng độc lập, tối ưu hóa chi phí vận hành.",
            "  - Đảm bảo hệ thống hoạt động ổn định, bảo mật cao và dễ quản trị."
        ]
    )
    
    # Slide 3: Mục tiêu đề tài
    add_bullet_slide(
        "Mục Tiêu Đề Tài",
        [
            "Về mặt khoa học & kỹ thuật:",
            "  - Tiếp cận và làm chủ các công nghệ hiện đại: Java Spring Boot, Spring Security, JPA, Thymeleaf.",
            "  - Thiết kế và chuẩn hóa hệ thống cơ sở dữ liệu quan hệ tối ưu hóa bán hàng trực tuyến.",
            "Về mặt chức năng phần mềm:",
            "  - Xây dựng luồng mua sắm hoàn chỉnh: Tìm kiếm -> Xem chi tiết & chọn thuộc tính -> Giỏ hàng -> Đặt hàng.",
            "  - Phân quyền chặt chẽ các tài nguyên hệ thống (Khách hàng vs Nhân viên quản trị)."
        ]
    )
    
    # Slide 4: Tổng quan công nghệ
    add_bullet_slide(
        "Tổng Quan Công Nghệ (Tech Stack)",
        [
            "Tầng ứng dụng (Back-end):",
            "  - Java 17: Ngôn ngữ lập trình cốt lõi, an toàn, hướng đối tượng mạnh mẽ.",
            "  - Spring Boot: Rút ngắn thời gian phát triển ứng dụng nhờ cấu hình tự động.",
            "  - Spring Data JPA & Hibernate: Thao tác dữ liệu qua Class đối tượng thay vì viết SQL thô.",
            "Tầng dữ liệu (Database):",
            "  - MySQL Database: Quản lý và lưu trữ dữ liệu an toàn, tin cậy.",
            "Tầng giao diện (Front-end):",
            "  - Thymeleaf Template Engine: Biên dịch động mã HTML từ phía Server.",
            "  - Thymeleaf Layout Dialect: Tái sử dụng bố cục giao diện (Header, Footer).",
            "  - Bootstrap & CSS: Thiết kế giao diện responsive trên mọi thiết bị."
        ]
    )
    
    # Slide 5: Kiến trúc hệ thống
    add_mvc_slide("Kiến Trúc Hệ Thống (Mô Hình MVC)")
    
    # Slide 6: Thiết kế Database
    db_entities = [
        {"name": "Customer (Khách)", "desc": "Lưu tài khoản khách hàng, email đăng nhập, thông tin liên hệ..."},
        {"name": "Employee (Nhân viên)", "desc": "Tài khoản quản trị viên / nhân viên xử lý nghiệp vụ."},
        {"name": "Role (Vai trò)", "desc": "Phân quyền người dùng (ROLE_USER, ROLE_ADMIN)."},
        {"name": "Category (Danh mục)", "desc": "Phân loại sản phẩm (ví dụ: Áo, Quần, Phụ kiện...)."},
        {"name": "Product (Sản phẩm)", "desc": "Thông tin chung của sản phẩm (Tên, mô tả, danh mục)."},
        {"name": "ProductVariant (Biến thể)", "desc": "Chi tiết biến thể (Màu, Size, Giá bán riêng, Tồn kho)."},
        {"name": "Cart (Giỏ hàng)", "desc": "Liên kết giỏ hàng với từng tài khoản Customer đăng nhập."},
        {"name": "CartDetail (Chi tiết)", "desc": "Lưu các biến thể sản phẩm được chọn và số lượng tương ứng."}
    ]
    add_db_slide("Thiết Kế Cơ Sở Dữ Liệu (Database Entities)", db_entities)
    
    # Slide 7: Quản lý biến thể sản phẩm
    add_bullet_slide(
        "Quản Lý Biến Thể Sản Phẩm (Product & Variants)",
        [
            "Thực tế nghiệp vụ thương mại:",
            "  - Một sản phẩm (ví dụ: Áo phông) có thể có nhiều màu sắc và kích cỡ khác nhau với đơn giá khác nhau.",
            "Thiết kế giải pháp trong cơ sở dữ liệu:",
            "  - Bảng Product: Chỉ lưu trữ thông tin chung như tên, hình ảnh tổng quan, mô tả.",
            "  - Bảng ProductVariant: Liên kết khóa ngoại với Product (quan hệ 1-N). Mỗi bản ghi đại diện cho một sự kết hợp cụ thể (Ví dụ: Áo phông - Đỏ - Size L - Giá 150.000đ - Tồn kho 10).",
            "Lợi ích mang lại:",
            "  - Quản lý chính xác số lượng tồn kho theo từng thuộc tính sản phẩm.",
            "  - Thay đổi giá bán linh hoạt cho từng loại biến thể khác nhau."
        ]
    )
    
    # Slide 8: Cơ chế Giỏ hàng trực tuyến
    add_bullet_slide(
        "Cơ Chế Giỏ Hàng Trực Tuyến (Shopping Cart)",
        [
            "Quy trình xử lý nghiệp vụ:",
            "  - Giỏ hàng (Cart) được tự động khởi tạo khi Khách hàng đăng ký tài khoản và gắn liền với Customer.",
            "  - Khi khách hàng nhấn 'Thêm vào giỏ', hệ thống ghi nhận ProductVariant được chọn và số lượng tương ứng vào bảng CartDetail.",
            "  - Hệ thống tự động truy vấn dữ liệu từ DB để tính toán lại tổng tiền giỏ hàng mỗi khi có thay đổi.",
            "Ưu điểm giải pháp lưu trữ:",
            "  - Giỏ hàng được đồng bộ và lưu trữ vĩnh viễn trong CSDL MySQL.",
            "  - Khách hàng không bị mất giỏ hàng khi reload trang hoặc đăng nhập trên thiết bị khác."
        ]
    )
    
    # Slide 9: Demo - Trang chủ & Chi tiết sản phẩm
    add_bullet_slide(
        "Giao Diện Demo - Trang Chủ & Chi Tiết Sản Phẩm",
        [
            "Trang Chủ (Homepage):",
            "  - Giao diện thân thiện hiển thị danh sách sản phẩm nổi bật.",
            "  - Menu điều hướng rõ ràng, hỗ trợ responsive thích ứng màn hình.",
            "Trang Chi Tiết Sản Phẩm (Product Detail):",
            "  - Người dùng có thể nhấp chọn trực tiếp các thuộc tính biến thể (Màu sắc, Size).",
            "  - Giá tiền và số lượng tồn kho tự động thay đổi tương ứng với lựa chọn.",
            "  - Phản hồi trực quan khi nhấn nút 'Thêm vào giỏ hàng'."
        ]
    )
    
    # Slide 10: Demo - Đăng nhập & Giỏ hàng
    add_bullet_slide(
        "Giao Diện Demo - Đăng Nhập & Giỏ Hàng",
        [
            "Màn hình Đăng Ký / Đăng Nhập:",
            "  - Thiết kế tối giản, biểu mẫu nhập liệu trực quan.",
            "  - Tích hợp kiểm tra tính hợp lệ dữ liệu (Validate) hiển thị thông báo lỗi (ví dụ: email đã tồn tại).",
            "Màn hình Giỏ Hàng (Cart Detail):",
            "  - Liệt kê danh sách các biến thể sản phẩm đã chọn kèm theo ảnh minh họa và giá tương ứng.",
            "  - Cho phép tăng/giảm số lượng sản phẩm nhanh chóng bằng các nút nhấn tiện lợi.",
            "  - Hiển thị tổng tiền thanh toán trực quan cập nhật theo thời gian thực."
        ]
    )
    
    # Slide 11: Bảo mật - Phân quyền hệ thống
    add_bullet_slide(
        "Bảo Mật Với Spring Security - Phân Quyền",
        [
            "Xác thực người dùng (Authentication):",
            "  - Sử dụng bộ lọc Filter Chain của Spring Security để kiểm tra quyền truy cập.",
            "  - Tùy biến trang đăng nhập thông qua phương thức `.formLogin(form -> form.loginPage('/dang-nhap'))`.",
            "Phân quyền tài nguyên (Authorization):",
            "  - Cấu hình hạn chế truy cập: Chỉ những User đã đăng nhập mới có quyền xem và chỉnh sửa giỏ hàng thông qua cấu hình `.requestMatchers('/gio-hang/**').authenticated()`.",
            "  - Khách ghé thăm chưa đăng nhập sẽ tự động bị chuyển hướng về trang đăng nhập."
        ]
    )
    
    # Slide 12: Bảo mật - Mã hóa & Phòng thủ
    add_bullet_slide(
        "Bảo Mật Với Spring Security - Mã Hóa & Phòng Thủ",
        [
            "Mã hóa thông tin nhạy cảm:",
            "  - Sử dụng thuật toán băm một chiều BCrypt thông qua Bean BCryptPasswordEncoder.",
            "  - Mật khẩu người dùng được băm ngẫu nhiên và bảo mật tuyệt đối trước khi lưu vào CSDL MySQL.",
            "Phòng chống các cuộc tấn công phổ biến:",
            "  - Cấu hình chống tấn công giả mạo yêu cầu chéo CSRF (Cross-Site Request Forgery) bằng CsrfTokenRequestAttributeHandler.",
            "  - Trả về mã lỗi JSON 401 Unauthorized rõ ràng đối với các request gọi API không có quyền truy cập."
        ]
    )
    
    # Slide 13: Quy trình kiểm thử hệ thống
    add_bullet_slide(
        "Quy Trình Kiểm Thử Hệ Thống (System Testing)",
        [
            "Kiểm thử tự động hóa tích hợp:",
            "  - Sử dụng các thư viện kiểm thử Spring Boot Test: `spring-boot-starter-data-jpa-test` và `spring-boot-starter-webmvc-test`.",
            "Các kịch bản kiểm thử cốt lõi:",
            "  - Kiểm thử Đăng ký: Đảm bảo cơ chế validation hoạt động đúng, không cho phép trùng lặp Email.",
            "  - Kiểm thử Giỏ hàng: Đảm bảo số lượng sản phẩm thêm vào giỏ không vượt quá số lượng tồn kho của biến thể sản phẩm đó.",
            "  - Kiểm thử Phân quyền: Đảm bảo khách vãng lai chưa đăng nhập không thể gọi API xem giỏ hàng."
        ]
    )
    
    # Slide 14: Kết quả đạt được & Hạn chế
    add_bullet_slide(
        "Kết Quả Đạt Được & Hạn Chế",
        [
            "Kết quả nổi bật đạt được:",
            "  - Ứng dụng chạy mượt mà, cấu trúc chuẩn MVC phân tách rõ ràng dễ bảo trì.",
            "  - Hiện thực hóa đầy đủ chức năng quản lý giỏ hàng đồng bộ với database.",
            "  - Hệ thống bảo mật cao với Spring Security và cơ chế mã hóa mật khẩu một chiều BCrypt.",
            "Những hạn chế còn tồn tại:",
            "  - Giao diện người dùng ở một vài trang chức năng chưa thực sự sinh động.",
            "  - Chưa tích hợp hệ thống thanh toán trực tuyến tự động qua ngân hàng hoặc ví điện tử."
        ]
    )
    
    # Slide 15: Hướng phát triển tương lai
    add_bullet_slide(
        "Hướng Phát Triển Tương Lai",
        [
            "Tích hợp cổng thanh toán trực tuyến:",
            "  - Kết nối với các cổng VNPay, Momo, ZaloPay để tự động hóa giao dịch thanh toán.",
            "Xây dựng Dashboard quản trị:",
            "  - Hiển thị biểu đồ doanh thu trực quan, thống kê sản phẩm bán chạy, và quản lý tồn kho realtime.",
            "Hệ thống thông báo tự động:",
            "  - Gửi email xác nhận đặt hàng tự động và hỗ trợ xác thực mã OTP khi đăng ký tài khoản."
        ]
    )
    
    # Slide 16: Lời cảm ơn
    add_title_slide(
        "XIN CHÂN THÀNH CẢM ƠN",
        "Thầy đã lắng nghe phần trình bày của em",
        [
            "Em rất mong nhận được những ý kiến và đóng góp",
            "Sinh viên: Lê Thành Tài - MSSV: 501250471"
        ]
    )
    
    # ------------------ LƯU FILE ------------------
    output_filename = "Slide_Thuyet_Trinh_501250471.pptx"
    prs.save(output_filename)
    print(f"Success! PPTX file generated at: {os.path.abspath(output_filename)}")

if __name__ == "__main__":
    create_presentation()
