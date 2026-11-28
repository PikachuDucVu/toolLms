-- Homework assignment bank: practice exercises per course and session (buổi), used as grading reference.
CREATE TABLE IF NOT EXISTS homework_assignments (
  id TEXT PRIMARY KEY,
  course_code TEXT NOT NULL,
  course_name TEXT NOT NULL DEFAULT '',
  session_number INTEGER NOT NULL,
  title TEXT NOT NULL DEFAULT '',
  source_file TEXT NOT NULL DEFAULT '',
  problem_text TEXT NOT NULL,
  updated_at TEXT NOT NULL DEFAULT (strftime('%Y-%m-%dT%H:%M:%fZ','now')),
  UNIQUE(course_code, session_number)
);

INSERT INTO homework_assignments (id, course_code, course_name, session_number, title, source_file, problem_text) VALUES ('SB-01', 'SB', 'Coding - Scratch Creator', 1, 'Tư duy thuật toán', '[SB - Homework] Buổi 1_ Tư duy thuật toán.docx', 'BÀI TẬP VỀ NHÀ
BUỔI 1: TƯ DUY MÁY TÍNH
Bộ môn: Coding
Năm môn: Scratch Creator - Basic
Độ tuổi học viên: … - … Tuổi
Thời lượng: … phút
TRẮC NGHIỆM
CÂU HỎI 1:
Có bao nhiêu khu vực làm việc chính trên giao diện làm việc Code?
A.
3
B.
4
C.
5
D.
6
Đáp án đúng là:
CÂU HỎI 2:
Có bao nhiêu giao diện làm việc trên Raise?
A.
1
B.
2
C.
3
D.
4
Đáp án đúng là:
CÂU HỎI 3:
Giao diện Costumes dùng để làm gì?
A.
Dùng để lập trình, điều khiển nhân vật.
B.
Dùng để điều chỉnh hình dạng và trang trí nhân vật.
C.
DÙng để thiết lập và điều chỉnh âm thanh.
D.
Dùng để chứa các thẻ lệnh để ra lệnh cho nhân vật
Đáp án đúng là:
CÂU HỎI 4:
Có bao nhiêu cách để khởi tạo nhân vật?
A.
3
B.
4
C.
5
D.
6
Đáp án đúng là:
CÂU HỎI 5:
Với phương thức khởi tạo nhân vật “Surprise”, các nhân vật sẽ được lấy từ nguồn nào?
A.
Thư viện nhân vật
B.
Thư viện phông nền
C.
Từ máy tính
D.
Từ Internet
Đáp án đúng là:
CÂU HỎI 6:
Giá trị y có ý nghĩa là gì?
A.
Vị trí của nhân vật theo chiều ngang
B.
Vị trí của nhân vật theo chiều dọc
C.
Độ rộng của sân khấu
D.
Hướng của nhân vật
Đáp án đúng là:
CÂU HỎI 7:
Với giá trị x bằng 0 và y bằng 0, vị trí của nhân vật sẽ như thế nào trên sân khấu?
A.
Ở góc phải - trên của sân khấu
B.
Ở góc trái - trên của sân khấu
C.
Ở vị trí của con trỏ chuột
D.
Ở giữa sân khấu
Đáp án đúng là:
CÂU HỎI 8:
Trong các thông số điều chỉnh nhân vật, direction dùng để làm gì?
A.
Điều chỉnh trạng thái ẩn hoặc hiện của nhân vật
B.
Điều chỉnh kích thước của nhân vật
C.
Điều chỉnh tên của nhân vật
D.
Điều chỉnh hướng của nhân vật
Đáp án đúng là:
CÂU HỎI 9:
Điền vào dấu …
Các bước lưu dự án về máy tính:
Bước 1: Nhấn vào “File”.
Bước 2: Chọn “...”
Bước 3: Kiểm tra vị trí của file khi lưu về máy tính
A.
Load project from link
B.
Save to your computer
C.
Load from your computer
D.
Save project to Google Drive
Đáp án đúng là:
CÂU HỎI 10:
Khi lưu file về máy tính, file sẽ có định dạng đuôi là gì?
A.
.sb3
B.
.scratch
C.
.raise
D.
.basic
Đáp án đúng là:
THỰC HÀNH
ĐỀ BÀI 1:
Chong chóng
HƯỚNG DẪN:
Các bước vẽ chong chóng:
Bước 1: Nhấn vào ký hiệu “Rectangle” và vẽ một hình chữ nhật trên khu vực vẽ.
Bước 2: Sử dụng công cụ “Reshape” và điều chỉnh ảnh thành hình như ví dụ.
Lưu ý: Có thể giữ phím Shift trong lúc điều chỉnh để hình thang vẫn giữ được góc vuông.
Bước 3: Chọn công cụ Select và thực hiện nhấn chuột vào nút Copy và nhấn tiếp vào nút Paste để tạo thêm một bản sao của hình được chọn.
Bước 4: Thực hiện sao chép tạo thành 4 hình thang vuông, thiết kế thành chiếc chong chóng và thay đổi màu sắc theo ý thích.
Tổng kết các bước thực hiện
ĐỀ BÀI 2:
Mũ sinh nhật
HƯỚNG DẪN:
Mẫu:');
INSERT INTO homework_assignments (id, course_code, course_name, session_number, title, source_file, problem_text) VALUES ('SB-03', 'SB', 'Coding - Scratch Creator', 3, 'Gà mẹ tìm con', '[SB - Homework] Buổi 3_ Gà mẹ tìm con.docx', 'BÀI TẬP VỀ NHÀ
BUỔI 3: GÀ MẸ TÌM CON
Bộ môn: Coding
Năm môn: Scratch Creator - Basic
Độ tuổi học viên: … - … Tuổi
Thời lượng: … phút
TRẮC NGHIỆM
CÂU HỎI 1:
Khi nhân vật hướng lên trên, hướng của nhân vật là bao nhiêu độ?
A.
0 độ
B.
-90 độ
C.
90 độ
D.
180 độ
Đáp án đúng là:
CÂU HỎI 2:
Xác định hướng của nhân vật bên dưới
A.
90 độ
B.
-45 độ
C.
180 độ
D.
135 độ
Đáp án đúng là:
CÂU HỎI 3:
Thẻ lệnh bên dưới dùng để làm gì?
A.
Xoay nhân vật sang phải một góc nhất định
B.
Đặt hướng của nhân vật theo một góc nhất định..
C.
Đặt hướng của nhân vật hướng về con trỏ chuột hoặc hướng về nhân vật khác.
D.
Trả về giá trị là hướng của nhân vật đang có.
Đáp án đúng là:
CÂU HỎI 4:
Thẻ lệnh <if <...> then> thuộc nhóm lệnh nào?
A.
Look
B.
Event
C.
Variable
D.
Control
Đáp án đúng là:
CÂU HỎI 5:
Đâu không phải là một dạng cấu trúc lập trình đã học?
A.
Cấu trúc tuần tự
B.
Cấu trúc lặp
C.
Cấu trúc rẽ nhánh
D.
Cấu trúc điều kiện
Đáp án đúng là:
CÂU HỎI 6:
Thẻ lệnh <if <...> then> đại diện cho cấu trúc nào trong lập trình?
A.
Cấu trúc tuần tự
B.
Cấu trúc lặp
C.
Cấu trúc rẽ nhánh
D.
Cấu trúc điều kiện
Đáp án đúng là:
CÂU HỎI 7:
<Điều kiện> trong thẻ lệnh <if <...> then … else …> trả về kết quả dạng gì?
A.
Đúng hoặc sai
B.
Số
C.
Chữ cái
D.
Thẻ lệnh
Đáp án đúng là:
CÂU HỎI 8:
Thẻ lệnh <say (T touched)> được thực thi khi nào?
A.
Khi có va chạm với nhân vật Dog1
B.
Khi không va chạm với nhân vật Dog1
C.
Khi thẻ lệnh <move (10) steps> được thực thi
D.
Khi nhấn vào ⚑
Đáp án đúng là:
CÂU HỎI 9:
Trong đoạn thẻ lệnh bên dưới, nếu không chạm vào nhân vật Dog1  thì điều gì sẽ xảy ra?
A.
Các thẻ lệnh bên trong thẻ lệnh <if <...> then> sẽ không được thực thi
B.
Chỉ thẻ lệnh <say (I touched)> không được thực thi, thẻ lệnh <move (10) steps> sẽ được thực thi bình thường
C.
Thẻ lệnh <say (I touched)> và <move (10) steps> sẽ được thực thi
D.
Chỉ thẻ lệnh <move (10) steps>không được thực thi, thẻ lệnh <say (I touched)> sẽ được thực thi bình thường
Đáp án đúng là:
CÂU HỎI 10:
Chọn phương án đúng nhất: Khi đặt một thẻ lệnh <if <...> then> bên trong thẻ lệnh <if <...> then> thì điều gì sẽ xảy ra?
A.
Điều kiện của thẻ lệnh if bên trong sẽ được kiểm tra khi điều kiện của thẻ lệnh if bên ngoài là đúng
B.
Hai thẻ lệnh <if <...> then> chỉ thực thi bình thường khi và chỉ khi điều kiện của hai thẻ lệnh if giống nhau.
C.
Chỉ có thẻ lệnh <if <...> then> bên trong được kiểm tra điều kiện thực thi điều kiện trả về kết quả đúng
D.
Chương trình sẽ bị lỗi.
Đáp án đúng là:
THỰC HÀNH
ĐỀ BÀI 1:
ÂM THANH
Thực hiện thêm âm thanh vào dự án vào phần xử lý va chạm phù hợp và âm thanh nền (có lặp lại):
Khi Hen va chạm với Chick
Khi Hen va chạm với Dog
HƯỚNG DẪN:
Các âm thanh đề xuất:
Khi Hen va chạm với Chick: Âm thanh “Coin”
Khi Hen va chạm với Dog: Âm thanh “Dog1”.
Âm thanh nền: Danh sách (Loop).
ĐỀ BÀI 2:
NGUY HIỂM TIỀM ẨN
Lập trình cho nhân vật Dog1 có thể cướp mất gà con khỏi nhân vật Hen.
HƯỚNG DẪN:
Mô tả: Lập trình xử lý va chạm giữa nhân vật Dog1 và Chick, Chick sẽ biến mất sau va chạm.');
INSERT INTO homework_assignments (id, course_code, course_name, session_number, title, source_file, problem_text) VALUES ('SB-04', 'SB', 'Coding - Scratch Creator', 4, 'Giao thông an toàn', '[SB - Homework] Buổi 4_ Giao thông an toàn.docx', 'BÀI TẬP VỀ NHÀ
BUỔI 4: GIAO THÔNG AN TOÀN
Bộ môn: Coding
Năm môn: Scratch Creator - Basic
Độ tuổi học viên: … - … Tuổi
Thời lượng: … phút
TRẮC NGHIỆM
CÂU HỎI 1:
Thẻ lệnh này có chức năng là gì?
A.
Khi phím điều hướng lên được nhấn, nhân vật di chuyển lên trên,
B.
Khi phím điều hướng phải được nhấn, nhân vật di chuyển sang phải,
C.
Khi phím điều hướng xuống được nhấn, nhân vật di chuyển xuống dưới,
D.
Khi phím điều hướng trái được nhấn, nhân vật di chuyển sang trái,
Đáp án đúng là:
CÂU HỎI 2:
Chọn phương án đúng nhất: Biến được dùng trong trường hợp nào?
A.
Dùng để lưu và hiển thị dữ liệu trong trò chơi, ví dụ như điểm số, năng lượng, máu, …
B.
Dùng để hiển thị màu sắc cho nhân vật
C.
Dùng để tạo nhân vật
D.
Dùng để thêm âm thanh cho dự án
Đáp án đúng là:
CÂU HỎI 3:
Đâu là bước còn thiếu trong các bước tạo biến?
Bước 1: Nhấn vào nhóm lệnh Variables.
Bước 2: ???
Bước 3: Đặt tên cho biến và nhấn “OK”.
A.
Nhấn ⚑
B.
Nhấn vào nút Enter
C.
Nhấn vào nút “Make a Variable”.
D.
Không có đáp án chính xác
Đáp án đúng là:
CÂU HỎI 4:
Thẻ lệnh bên dưới dùng để làm gì?
A.
Thiết lập giá trị của biến
B.
Thay đổi giá trị của biến
C.
Thay đổi tên của biến
D.
Thay đổi phạm vi hiệu lực của biến
Đáp án đúng là:
CÂU HỎI 5:
Tùy chọn “For all sprites” có ý nghĩa là gì?
A.
Tạo biến với tên của tất cả các nhân vật đang có
B.
Tạo ra số lượng biến bằng số lượng các nhân vật đang có
C.
Chỉ có nhân vật này mới có thể tương tác với biến vừa được tạo
D.
Tất cả nhân vật khác đều có thể tương tác với biến này
Đáp án đúng là:
CÂU HỎI 6:
Một biến có bao nhiêu dạng hiển thị?
A.
1
B.
2
C.
3
D.
4
Đáp án đúng là:
CÂU HỎI 7:
Trong các dạng hiển thị của biến, dạng hiển thị bên dưới có tên là gì?
A.
Name readout
B.
Normal readout
C.
Large readout
D.
Slider
Đáp án đúng là:
CÂU HỎI 8:
Trong các dạng hiển thị của biến, dạng hiển thị bên dưới có tên là gì?
A.
Name readout
B.
Normal readout
C.
Large readout
D.
Slider
Đáp án đúng là:
CÂU HỎI 9:
Dạng hiển thị bên dưới thường KHÔNG được dùng cho trường hợp nào?
A.
Tùy chỉnh độ khó
B.
Tăng giảm âm lượng
C.
Tùy chỉnh tốc độ di chuyển nhân vật
D.
Hiển thị điểm số
Đáp án đúng là:
CÂU HỎI 10:
Sau khi nhấn vào ⚑, giá trị của biến A sẽ là bao nhiêu?
A.
7
B.
-2
C.
-3
D.
0
Đáp án đúng là:
THỰC HÀNH
ĐỀ BÀI 1:
ÂM THANH
Thực hiện tạo tăng giảm âm lượng bằng dạng hiển thị phù hợp
HƯỚNG DẪN:
Bước 1: Khởi tạo âm thanh trong danh sách “Loop” từ thư viện có sẵn.
Bước 2: Lập trình cho âm thanh lặp đi lặp lại.
Bước 3: Tạo biến với dạng hiển thị phù hợp.
Bước 4: Sử dụng thẻ lệnh bên dưới để liên tục cập nhật âm lượng theo giá trị của biến được tạo ở bước 3.
ĐỀ BÀI 2:
TỐC ĐỘ DI CHUYỂN
HƯỚNG DẪN:
Bước 1:        Tạo thêm biến "speed" dùng để xác định tốc độ của nhân vật Bot1 và Bot2 và ẩn biến vừa tạo.
Bước 2: Tại nhân vật Player, dựa trên thời gian đếm ngược mà thiết lập biến speed phù hợp.
Bước 3: Thay thế giá trị của biến speed vào thẻ lệnh cho nhân vật Bot1, Bot2 di chuyển.');
INSERT INTO homework_assignments (id, course_code, course_name, session_number, title, source_file, problem_text) VALUES ('SB-08', 'SB', 'Coding - Scratch Creator', 8, 'Đại chiến không trung (Phần 2)', '[SB - Homework] Buổi 8_ Đại chiến không trung (Phần 2).docx', 'BÀI TẬP VỀ NHÀ
BUỔI 8: ĐẠI CHIẾN KHÔNG TRUNG (Phần 2)
Bộ môn: Coding
Năm môn: Scratch Creator - Basic
Độ tuổi học viên: … - … Tuổi
Thời lượng: … phút
TRẮC NGHIỆM
CÂU HỎI 1:
Đâu là ứng dụng của cơ chế phát tin - nhận tin?
A.
Dùng để điều khiển nhiều bản sao khác nhau của nhân vật được nhận tin nhắn nào đó.
B.
Dùng để nhiều khác nhau có thể cùng thực hiện một đoạn thẻ lệnh giống nhau mà không cần phải kéo thả các thẻ lệnh cho nhân vật đó.
C.
Dùng để nhiều nhân vật khác nhau có thể cùng thực thi các thẻ lệnh khi nhận một tin nhắn nào đó
D.
Dùng để tạo hiệu ứng xuất hiện cho các nhân vật.
Đáp án đúng là:
CÂU HỎI 2:
Thẻ lệnh nào dùng để phát tin nhắn?
A.
B.
C.
D.
Đáp án đúng là:
CÂU HỎI 3:
Thẻ lệnh nào dùng để chờ đến khi nhận được một tin nhắn cụ thể?
A.
B.
C.
D.
Đáp án đúng là:
CÂU HỎI 4:
Một nhân vật có thể gửi được bao nhiêu tin nhắn trong cùng một lúc?
A.
Một tin nhắn
B.
Hai tin nhắn
C.
Ba tin nhắn
D.
Nhiều tin nhắn
Đáp án đúng là:
CÂU HỎI 5:
Một nhân vật có thể nhận được bao nhiêu tin nhắn trong cùng một lúc?
A.
Một tin nhắn
B.
Hai tin nhắn
C.
Ba tin nhắn
D.
Nhiều tin nhắn
Đáp án đúng là:
CÂU HỎI 6:
Thẻ lệnh này dùng để làm gì?
A.
Phát tin nhắn và chờ đến khi tất cả nhân vật nhận tin xử lý hết các thẻ lệnh trong đoạn lệnh nhận tin nhắn.
B.
Phát tin nhắn và chờ một thời gian cố định
C.
Phát tin nhắn và chờ đến khi nhận được một tin nhắn khác
D.
Phát tin nhắn và chờ đến khi kết thúc chương trình
Đáp án đúng là:
CÂU HỎI 7:
Có thể sử dụng biến để lưu trữ tin nhắn không?
A.
Có
B.
Không
C.
Chỉ với các tin nhắn đặc biệt
D.
Chỉ với các tin nhắn đã phát
Đáp án đúng là:
CÂU HỎI 8:
Có thể phát tin nhắn bên trong vòng lặp không?
A.
Có
B.
Không
C.
Chỉ với các tin nhắn đặc biệt
D.
Chỉ với các tin nhắn đã phát
Đáp án đúng là:
CÂU HỎI 9:
Có thể nhận tin nhắn bên trong vòng lặp không?
A.
Có
B.
Không
C.
Chỉ với các tin nhắn đặc biệt
D.
Chỉ với các tin nhắn đã phát
Đáp án đúng là:
CÂU HỎI 10:
Chọn phương án trả lời đúng nhất: Thẻ lệnh <go to (mouse-pointer)> sẽ  được thực thi khi nào?
A.
Sau khi thực hiện xong thẻ lệnh <say () for () seconds>
B.
Sau khi  thực hiện phát tin “mouse-pointer”
C.
Sau khi nhận tin nhắn “mouse-pointer”
D.
Sau khi nhấn vào ⚑
Đáp án đúng là:
THỰC HÀNH
ĐỀ BÀI 1:
GIAO DIỆN HƯỚNG DẪN
Tạo giao diện hướng dẫn cách điều khiển nhân vật chính, gameplay trò chơi và các điều cần lưu ý trong trò chơi.
HƯỚNG DẪN:
Bước 1: Tạo một phông nền và thêm vào các nội dung cho giao diện hướng dẫn.
Bước 2: Tạo nút Guide và nút Undo.
Bước 3: Lập trình cho nút Guide khi nhấn vào sẽ chuyển đến phông nền đã được chuẩn bị ở bước 1 và hiển thị nút Undo.
Bước 4: Lập trình cho nút Undo khi ấn vào sẽ quay về giao diện Menu (Gồm nút Play và nút Guide) và ẩn nút Guide đi.
ĐỀ BÀI 2:
DỰ ÁN HOÀN HẢO
Lập trình hoàn thiện dự án “Đại chiến không trung” với các tính năng được đề xuất (Thực hiện tối thiểu 02 tính năng được đề xuất bên dưới).
HƯỚNG DẪN:
Các tính năng được đề xuất
Tính năng tùy chỉnh âm lượng: Tạo giao diện Setting (tương tự giao diện Guide), khởi tạo biến “Volume” với dạng hiển thị Slider. Lập trình thay đổi âm lượng theo biến Volume.
Tính năng tùy chỉnh độ khó: Tạo giao diện Setting (tương tự giao diện Guide), khởi tạo biến level với mỗi mức level thì sẽ được thay đổi biến tốc độ của Enemy và thời gian xuất hiện giữa 2 Enemy.
Tính năng điểm thưởng: Khởi tạo thêm nhân vật Star từ thư viện nhân vật, lập trình nhân vật Star xuất hiện và di chuyển xuống cạnh dưới của màn hình sau một khoảng thời gian ngẫu nhiên. Khi Plane va chạm với Star thì sẽ được tăng thêm điểm.
Tính năng Enemy tấn công: Lập trình cho nhân vật Enemy sau khoảng thời gian ngẫu nhiên sẽ bắn một viên đạn về phía cạnh dưới của màn hình. Tốc độ di chuyển của đạn sẽ nhanh hơn tốc độ của Enemy.
Tính năng Plane xuất hiện sau hồi sinh: Lập trình cho nhân vật Plane sau khi hồi sinh sẽ được xuất hiện từ cạnh dưới của màn hình và di chuyển chậm lên phía trên kèm theo hiệu ứng hồi sinh tùy chọn (ẩn - hiện liên tục, thay đổi màu sắc, …)');
INSERT INTO homework_assignments (id, course_code, course_name, session_number, title, source_file, problem_text) VALUES ('SB-06', 'SB', 'Coding - Scratch Creator', 6, 'Bảo vệ khủng long', '[SB - Homework] Buổi 6_ Bảo vệ khủng long.docx', 'BÀI TẬP VỀ NHÀ
BUỔI 6: BẢO VỆ KHỦNG LONG
Bộ môn: Coding
Năm môn: Scratch Creator - Basic
Độ tuổi học viên: … - … Tuổi
Thời lượng: … phút
TRẮC NGHIỆM
CÂU HỎI 1:
Để sử dụng chức năng nhân bản nhân vật, em vào nhóm lệnh nào?
A.
Motion
B.
Looks
C.
Events
D.
Control
Đáp án đúng là:
CÂU HỎI 2:
Khi nào em cần sử dụng tính năng nhân bản?
A.
Khi muốn tạo ra nhiều nhân vật với cách hành động tương tự nhau
B.
Khi muốn tạo ra nhiều nhân vật mới với hành động được lập trình riêng biệt khác nhau
C.
Khi muốn thay đổi màu sắc của nhân vật
D.
Khi muốn xóa một nhân vật
Đáp án đúng là:
CÂU HỎI 3:
Những tình huống nào KHÔNG cần phải sử dụng cơ chế nhân bản?
A.
Tạo nhiều bong bóng bay lên từ cạnh dưới màn hình
B.
Tạo các chướng ngại vật di chuyển
C.
Tạo các biến để quản lý điểm số, thời gian, …
D.
Tạo nhiều hiệu ứng di chuyển cho nhân vật
Đáp án đúng là:
CÂU HỎI 4:
Cơ chế nhân bản có thể áp dụng cho nhân vật nào?
A.
Chỉ nhân vật chính
B.
Chỉ dành cho các nhân vật phụ
C.
Chỉ áp dụng cho các nhân vật được tạo biến “For this sprite only”
D.
Tất cả các nhân vật
Đáp án đúng là:
CÂU HỎI 5:
Những bản sao có thể thực hiện những thẻ lệnh nào?
A.
Chỉ thực hiện được các thẻ lệnh tại nhóm lệnh Motion
B.
Chỉ thực hiện được các thẻ lệnh đã có trên nhân vật chính
C.
Bản sao không thực hiện được bất kỳ thẻ lệnh nào
D.
Bản sao có thể thực hiện được tất  cả các thẻ lệnh
Đáp án đúng là:
CÂU HỎI 6:
Một bản sao có thể được tồn tại trong bao lâu?
A.
1 phút
B.
Đến khi bản sao tiếp theo được tạo
C.
Đến khi chương trình kết thúc hoặc nhận thẻ lệnh xóa bản sao
D.
Đến khi kết thúc vòng lặp hoặc đến khi đạt đến số bản sao tối đa
Đáp án đúng là:
CÂU HỎI 7:
Chọn phương án đúng nhất: Trên phần lập trình của bản sao có thể tạo ra một bản sao khác không?
Minh họa:
A.
Được, bản sao sẽ tiếp tục tạo ra các bản sao khác
B.
Được, nhưng chỉ được áp dụng cho nhân vật chính
C.
Được, nhưng chỉ được áp dụng cho nhân vật có kích thước nhỏ
D.
Không được, 02 thẻ lệnh này không được phép đặt trong cùng một đoạn thẻ lệnh
Đáp án đúng là:
CÂU HỎI 8:
Nhận định nào sau đây là đúng?
A.
Bản sao sẽ không thể nhận kết quả từ thẻ lệnh kiểm tra va chạm
B.
Bản sao sẽ không xử lý được các thao tác liên quan đến biến
C.
Bản sao có thể nhận các thẻ lệnh ẩn và hiện như nhân vật gốc
D.
Bản sao có thể tách riêng ra thành một nhân vật và được hiển thị riêng tại khu vực nhân vật & phông nền
Đáp án đúng là:
CÂU HỎI 9:
Giả sử em đang tạo một trò chơi đơn giản trong Scratch nơi một nhân vật chính cần phải tránh các chướng ngại vật đang rơi xuống. Em sẽ sử dụng tính năng tạo bản sao như thế nào?
A.
Tạo một bản sao của nhân vật chính mỗi khi có chướng ngại vật mới
B.
Tạo một sao của chướng ngại vật sau mỗi 01 giây
C.
Tạo một bản sao của nhân vật chính và chướng ngại vật sau mỗi 01 giây
D.
Không sử dụng tính năng clone
Đáp án đúng là:
CÂU HỎI 10:
Trong một dự án Scratch, em muốn tạo một hiệu ứng tuyết rơi với hàng trăm hạt tuyết rơi xuống màn hình. Làm thế nào để thực hiện điều này một cách hiệu quả?
A.
Tạo 100 nhân vật và lập trình cho mỗi hạt tuyết rơi xuống một cách độc lập
B.
Tạo một nhân vật hạt tuyết và sử dụng tính năng tạo bản sao để tạo ra hàng trăm hạt tuyết sau mỗi 01 giây với vị trí xuất hiện ngẫu nhiên trên sân khấu
C.
Tạo một nhân vật cho hạt tuyết và sử dụng vòng lặp để di chuyển nó lên và xuống
D.
Tạo một nhân vật hạt tuyết và sử dụng tính năng tạo bản sao để tạo ra một hạt tuyết sau mỗi 01 giây và di chuyển xuống cạnh dưới của sân khấu
Đáp án đúng là:
THỰC HÀNH
ĐỀ BÀI 1:
HIỆU ỨNG MIỄN NHIỄM
Sau khi bị thiên thạch (Meteorite) rơi trúng, nhân vật khủng long (Dinosaur) cần có thêm một khoảng thời gian “bất tử” để tránh tiếp tục va chạm với các nhân vật khác. Hãy lập trình tạo chức năng này cho dự án.
HƯỚNG DẪN:
Lập trình cho nhân vật Dinosaur
1. Tạo tính năng miễn nhiễm sau khi va chạm với Meteorite.
Bước 1: Tạo biến cục bộ “immortal” và quy ước nếu biến có giá trị là 0 thì nhân vật không bất tử, nếu biến có giá trị là 1 thì nhân vật sẽ bất tử.
Bước 2: Thiết lập ban đầu biến “immortal” là 0, sau khi va chạm với Meteorite thì thay đổi biến “immortal” thành 1 trong 3 (hoặc 5) giây thì thay đổi về 0.
Bước 3: Thay đổi phần lập trình xử lý va chạm với Meteorite trước đó. Thêm điều kiện nếu biến “immortal” là 0 thì mới xử lý va chạm, ngược lại thì bỏ qua va chạm.
2. Tạo hiệu ứng nhấp nháy sau khi va chạm với Meteorite.
Bước 1: Xác định điều kiện va chạm giữa Dinosaur và Meteorite
Bước 2: Lập trình tạo hiệu ứng nhấp nháy bằng cách ẩn, đợi 0.2 giây, hiện, đợi 0.2 giây. Tính toán khớp với thời gian biến “immortal” đang ở giá trị 1.
Bước 3:  Lặp lại các thẻ lệnh ở bước 2 với số lần nhất định.
ĐỀ BÀI 2:
TĂNG ĐỘ KHÓ THEO THỜI GIAN
Lập trình tăng độ khó theo thời gian tồn tại của nhân vật Dinosaur bằng cách tạo nhiều bản sao hơn và tăng tốc độ rơi của của Meteorite.
HƯỚNG DẪN:
1. Giảm thời gian tạo bản sao:
Ví dụ: Quy định thêm về khoảng thời gian tạo bản sao
Dưới 30 giây: Mỗi 1 giây tạo sẽ 1 bản sao.
Dưới 60 giây: Mỗi 0.75 giây sẽ tạo 1 bản sao.
Dưới 90 giây: Mỗi 0.50 giây sẽ tạo 1 bản sao.
Dưới 120 giây: Mỗi 0.25 giây sẽ tạo 1 bản sao
2. Tăng tốc độ rơi của Meteorite: Tạo một biến cục bộ “speed”, biến “speed” sẽ được gắn vào thẻ lệnh <change y by ()> quyết định tốc độ rơi.
Dưới 30 giây: Giá trị của biến “speed” là 5
Dưới 60 giây: Giá trị của biến “speed” là 10
Dưới 90 giây: Giá trị của biến “speed” là 15
Dưới 120 giây: Giá trị của biến “speed” là 20');
INSERT INTO homework_assignments (id, course_code, course_name, session_number, title, source_file, problem_text) VALUES ('SB-07', 'SB', 'Coding - Scratch Creator', 7, 'Đại chiến không trung (Phần 1)', '[SB - Homework] Buổi 7_ Đại chiến không trung (Phần 1).docx', 'BÀI TẬP VỀ NHÀ
BUỔI 7: ĐẠI CHIẾN KHÔNG TRUNG (Phần 1)
Bộ môn: Coding
Năm môn: Scratch Creator - Basic
Độ tuổi học viên: … - … Tuổi
Thời lượng: … phút
TRẮC NGHIỆM
CÂU HỎI 1:
Hiệu ứng nào không phải là một hiệu ứng có sẵn?
A.
Ghost
B.
Brightness
C.
Color
D.
Volume
Đáp án đúng là:
CÂU HỎI 2:
Hiệu ứng Ghost có ý nghĩa là gì?
A.
Làm thay đổi màu sắc cho nhân vật
B.
Làm thay đổi độ trong suốt  nhân vật
C.
Làm thay đổi độ sáng của nhân vật
D.
Làm thay đổi kích thước của nhân vật
Đáp án đúng là:
CÂU HỎI 3:
Hiệu ứng Brightness có ý nghĩa là gì?
A.
Làm thay đổi màu sắc cho nhân vật
B.
Làm thay đổi độ trong suốt  nhân vật
C.
Làm thay đổi độ sáng của nhân vật
D.
Làm thay đổi kích thước của nhân vật
Đáp án đúng là:
CÂU HỎI 4:
Hiệu ứng Color có ý nghĩa là gì?
A.
Làm thay đổi màu sắc cho nhân vật
B.
Làm thay đổi độ trong suốt  nhân vật
C.
Làm thay đổi độ sáng của nhân vật
D.
Làm thay đổi kích thước của nhân vật
Đáp án đúng là:
CÂU HỎI 5:
Hiệu ứng nào tạo được nhân vật như hình bên dưới:
A.
Fisheye
B.
Pixelate
C.
Mosaic
D.
Whirl
Đáp án đúng là:
CÂU HỎI 6:
Hiệu ứng nào tạo được nhân vật như hình bên dưới:
A.
Fisheye
B.
Pixelate
C.
Mosaic
D.
Whirl
Đáp án đúng là:
CÂU HỎI 7:
Hiệu ứng nào tạo được nhân vật như hình bên dưới:
A.
Fisheye
B.
Pixelate
C.
Mosaic
D.
Whirl
Đáp án đúng là:
CÂU HỎI 8:
Hiệu ứng Ghost có thể thay đổi giá trị từ bao nhiêu đến bao nhiêu?
A.
Từ 0 đến 200
B.
Từ 0 đến 255
C.
Từ 0 đến 100
D.
Từ 0 đến 10
Đáp án đúng là:
CÂU HỎI 9:
Một nhân vật có thể áp dụng 02 hiệu ứng khác nhau cùng một lúc không?
A.
Được
B.
Không
Đáp án đúng là:
CÂU HỎI 10:
Thẻ lệnh <clear graphic effects> dùng để làm gì?
A.
Dùng để xóa tất cả các hiệu ứng được áp dụng cho tất cả các nhân vật có trong khu vực nhân vật
B.
Dùng để lần lượt xóa hiệu ứng đầu tiên đến các hiệu ứng tiếp theo được áp dụng cho nhân vật
C.
Dùng để xóa hiệu ứng cuối cùng được áp dụng cho nhân vật
D.
Dùng để xóa tất cả các hiệu ứng được áp dụng cho nhân vật
Đáp án đúng là:
THỰC HÀNH
ĐỀ BÀI 1:
HIỆU ỨNG CHO NHÂN VẬT ROCKET
Khi va chạm với nhân vật Enemy, nhân vật Rocket cần có hiệu ứng biến mất  cùng với nhân vật Enemy, em hãy lập trình thêm hiệu ứng cho nhân vật Rocket
HƯỚNG DẪN:
Bước 1: Xác định vị trí xử lý va chạm giữa Rocket và Enemy.
Bước 2: Xác định các hiệu ứng sẽ sử dụng để tạo hiệu ứng biến mất.
Bước 3: Lập trình sử dụng vòng lặp để tăng/giảm hiệu ứng.
Bước 4: Xóa bản sao.
ĐỀ BÀI 2:
PHÔNG NỀN DI CHUYỂN
Lập trình phông nền di chuyển tạo hiệu ứng Plane đang di chuyển về phía trước.
HƯỚNG DẪN:
Xem lại bài Đề bài 2 - buổi 4');
INSERT INTO homework_assignments (id, course_code, course_name, session_number, title, source_file, problem_text) VALUES ('SB-02', 'SB', 'Coding - Scratch Creator', 2, 'Thiệp mừng sinh nhật', '[SB - Homework] Buổi 2_ Thiệp mừng sinh nhật.docx', 'BÀI TẬP VỀ NHÀ
BUỔI 2: THIỆP MỪNG SINH NHẬT
Bộ môn: Coding
Năm môn: Scratch Creator - Basic
Độ tuổi học viên: … - … Tuổi
Thời lượng: … phút
TRẮC NGHIỆM
CÂU HỎI 1:
Trang phục là gì?
A.
Là hình dạng được hiển thị của nhân vật.
B.
Là quần áo của nhân vật
C.
Là tên của nhân vật
D.
Là các thẻ lệnh của nhân vật
Đáp án đúng là:
CÂU HỎI 2:
Trang phục có chức năng là gì?
A.
Tạo hiệu ứng chuyển động cho nhân vật
B.
Làm cho nhân vật di chuyển
C.
Làm thay đổi hướng của nhân vật
D.
Tạo thêm nhiều nhân vật khác
Đáp án đúng là:
CÂU HỎI 3:
Để thêm âm thanh vào dự án, em vào giao diện nào?
A.
Code
B.
Costumes
C.
Musics
D.
Sounds
Đáp án đúng là:
CÂU HỎI 4:
Công cụ “Louder” trong giao diện thao tác với âm thanh được dùng để làm gì?
A.
Tăng tốc độ phát
B.
Giảm tốc độ phát
C.
Tăng âm lượng
D.
Giảm âm lượng
Đáp án đúng là:
CÂU HỎI 5:
Nhận định nào sau đây là đúng?
A.
Khi khởi tạo âm thanh cho một nhân vật, tất cả các nhân vật khác đều có thẻ tương tác với âm thanh đó.
B.
Khi khởi tạo âm thanh cho một nhân vật, nếu nhân vật khác muốn tương tác với âm thanh đó thì cần phải khởi tạo riêng cho nhân vật khác.
C.
Khi khởi tạo âm thanh cho một nhân vật, tất cả các nhân vật còn lại không thể khởi tạo thêm âm thanh khác.
D.
Không thể khởi tạo âm thanh cho phông nền
Đáp án đúng là:
CÂU HỎI 6:
Nhóm âm thanh nào là các âm thanh của giọng nói và âm thanh phát ra từ của con người
A.
Animals
B.
Effects
C.
Voice
D.
Wacky
Đáp án đúng là:
CÂU HỎI 7:
Đâu là một vòng lặp với số lần xác định?
A.
B.
C.
D.
Tất cả đều đúng
Đáp án đúng là:
CÂU HỎI 8:
Với vòng lặp liên tục (forever), thẻ lệnh nào sẽ được lặp lại khi nhấn chuột vào ⚑?
A.
Chỉ thẻ lệnh <move (10) steps>
B.
Chỉ thẻ lệnh <turn right (15) degrees>
C.
Cả 2 thẻ lệnh.
D.
Không thẻ lệnh nào được lặp lại
Đáp án đúng là:
CÂU HỎI 9:
Với đoạn thẻ lệnh này, thẻ lệnh <move (10) steps> sẽ được lặp lại bao nhiêu lần khi nhấn vào ⚑?
A.
2
B.
3
C.
5
D.
6
Đáp án đúng là:
CÂU HỎI 10:
Câu lệnh <forever> trong Scratch sẽ dừng lại khi nào?
A.
Khi đạt đến số lần lặp định trước
B.
Khi nhấn vào nút dừng dự án
C.
Khi hết thời gian định trước
D.
Khi không còn câu lệnh nào để lặp lại
Đáp án đúng là:
THỰC HÀNH
ĐỀ BÀI 1:
ÂM NHẠC CHO DỰ ÁN
Lập trình thêm âm thanh cho dự án “Thiệp mừng sinh nhật” với âm thanh được lặp lại liên tục đến khi nút “Stop” được nhấn
HƯỚNG DẪN:
Âm thanh được chọn từ danh sách “Loops”.
ĐỀ BÀI 2:
VỊ TRÍ LỜI CHÚC
Thiết lập vị trí ban đầu cho các nhân vật ký tự ở giữa sân khấu. Sau khi nhấn vào ⚑ thì các nhân vật ký tự sẽ lướt về vị trí được thiết lập từ trước.
HƯỚNG DẪN:
Bước 1: Thiết lập cho nhân vật xuất hiện ở vị trí giữa sân khấu bằng thẻ lệnh  (x: 0 và y: 0)
Bước 2: Xác định vị trí của nhân vật đang đứng đúng vị trí.
Ví dụ: Nhân vật H đang có vị trí đứng đúng là x: -211, y: -138
Bước 3: Sử dụng thẻ lệnh bên dưới để nhân vật lướt về đúng vị trí.');
INSERT INTO homework_assignments (id, course_code, course_name, session_number, title, source_file, problem_text) VALUES ('SA-07', 'SA', 'Coding - Scratch Creator', 7, 'Chinh phục Vũ Môn (Phần 2)', '[SA - Homework] Buổi 7_ Chinh phục Vũ Môn (Phần 2).docx', 'BÀI TẬP VỀ NHÀ
BUỔI 7: CHINH PHỤC VŨ MÔN (Phần 2)
Bộ môn: Coding
Năm môn: Scratch Creator - Basic
Độ tuổi học viên:
Thời lượng:
TRẮC NGHIỆM
CÂU HỎI 1:
Chọn phương án SAI: My Blocks dùng để làm gì?
A.
Dùng để đơn giản hoá chương trình, giúp người lập trình dễ hiểu được các đoạn thẻ lệnh
B.
Dùng để tối ưu chương trình, rút gọn các đoạn thẻ lệnh trùng lặp.
C.
Dùng để tạo ra các thẻ lệnh mới được kết hợp bởi các thẻ lệnh đã có
D.
Dùng để tạo nhiều trang phục cho nhân vật với các hoạt ảnh sinh động.
Đáp án đúng là: D
CÂU HỎI 2:
Đâu là bước còn thiếu trong các bước khởi tạo một thẻ lệnh mới bằng My Blocks?
Bước 1: Nhấn chuột vào nhóm lệnh “My Blocks” màu hồng.
Bước 2: ???
Bước 3: Đặt tên cho thẻ lệnh, thực hiện các tùy chỉnh và nhấn “OK”.
A.
Nhấn chuột vào nhân vật cần nhận thẻ lệnh mới
B.
Nhấn chuột vào ⚑
C.
Nhấn chuột vào nút “Make a Block”.
D.
Nhấn vào nút Enter
Đáp án đúng là: C
CÂU HỎI 3:
Tuỳ chọn “Add an input” có chức năng là gì?
A.
Dùng để thêm một ô dữ liệu cho phép người dùng nhập vào.
B.
Dùng để thêm dữ liệu từ nhân vật chính
C.
Dùng để tạo thêm một số lượng thẻ lệnh mới từ My Blocks
D.
Dùng để cho thẻ lệnh trở nên đẹp hơn
Đáp án đúng là: A
CÂU HỎI 4:
Chọn phương án đúng nhất: Với tuỳ chọn “Add an input” đầu tiên, em có thể nhập vào những dạng dữ liệu nào?
A.
Số
B.
Chữ cái
C.
Số và chữ cái
D.
Số, chữ cái và hình ảnh
Đáp án đúng là: C
CÂU HỎI 5:
Em có thể thay đổi cấu trúc của một thẻ lệnh được tạo ra từ My Blocks không?
A
Có, em có thể thay đổi tất cả như lúc thiết lập
B.
Có, nhưng em chỉ thay đổi được tên của thẻ lệnh
C.
Có, nhưng em chỉ có thẻ thay đổi thứ tự của các thành phần đã có
D.
Không, em chỉ có thể xoá thẻ lệnh vừa tạo và thực hiện tạo lại thẻ lệnh khác.
Đáp án đúng là: A
CÂU HỎI 6:
Để chỉnh sửa một thẻ lệnh được tạo ra từ My Blocks, em cần thực hiện hành động nào?
A
Kéo thẻ lệnh cần chỉnh sửa vào khu vực các thẻ lệnh.
B.
Nhấn chuột phải vào thẻ lệnh và chọn “Edit”
C.
Nhấn chuột vào nhóm lệnh “My Blocks” và chọn “Edit”
D.
Xoá thẻ lệnh và tạo lại một thẻ lệnh khác từ My Blocks.
Đáp án đúng là: B
CÂU HỎI 7:
Chọn phương án đúng nhất: Thẻ lệnh được tạo ra từ My Blocks được sử dụng như thế nào?
A.
Chỉ sử dụng theo cấu trúc tuần tự
B.
Sử dụng được trong cấu trúc lặp và cấu trúc rẽ nhánh
C.
Chỉ sử dụng được trong cấu trúc rẽ nhánh
D.
Được sử dụng như một thẻ lệnh thông thường.
Đáp án đúng là: D
CÂU HỎI 8:
Làm cách nào để xoá hoàn toàn một thẻ lệnh được tạo ra từ My Blocks
A.
Xoá thẻ <define> của thẻ lệnh cần xoá.
B.
Nhấn chuột phải vào thẻ lệnh cần xoá và chọn “delete”
C.
Vào My Blocks và chọn “delete”
D.
Xoá toàn bộ dự án
Đáp án đúng là: A
CÂU HỎI 9
Trường hợp nào cần sử dụng một thẻ lệnh từ My Blocks?
A.
Khi em cần lặp lại một đoạn thẻ lệnh nhiều lần
B.
Khi muốn khởi tạo thêm các trang phục cho nhân vật
C.
Khi cần thêm âm thanh vào dự án
D.
Tất cả đều đúng
Đáp án đúng là: A
CÂU HỎI 10:
Một thẻ lệnh được tạo ra từ My Blocks có thể áp dụng …
A.
Chỉ tại nhân vật tạo thẻ lệnh đó
B.
Chỉ tại nhân vật tạo thẻ lệnh đó và phông nền
C.
Chỉ tại các nhân vật chính của dự án
D.
Tại tất cả các nhân vật trong dự án
Đáp án đúng là: A
THỰC HÀNH
ĐỀ BÀI 1:
Đếm số lần nhấn phím
Sử dụng My Blocks để lập trình một thẻ lệnh với tham số đầu vào là tên của một phím trên bàn phím. Thẻ lệnh sẽ đếm và hiển thị ra số lần mà phím đó được nhấn.
HƯỚNG DẪN:
Bước 1: Khởi tạo biến “count” để đếm số lần nhấn phím
Bước 2: Khởi tạo thẻ lệnh mới với tên là “Detect key” và tham số đầu vào là chữ hoặc số được đặt tên là “char”
Bước 3: Lập trình kiểm tra phím được chọn có nhấn hay không, nếu có thì sẽ tăng biến “count” thêm một đơn vị
ĐỀ BÀI 2:
Tinh giản số lượng biến
Trong đoạn thẻ lệnh bên dưới, việc tạo một biến “random pos” chỉ dùng cho mục đích xác định vị trí ngẫu nhiên của nhân vật là khá thừa thãi. Vậy nên, em hãy tìm cách xoá đi biến “random pos” nhưng không làm ảnh hưởng đến ý nghĩa của đoạn thẻ lệnh này.
HƯỚNG DẪN:
Bước 1: Khởi tạo một thẻ lệnh mới có tên là “Respawn random” với tham số đầu vào được đặt tên là “position”.
Bước 2: Em hãy định nghĩa cho thẻ lênh <Respawn random ()> với dữ liệu đầu vào position là vị trí ngẫu nhiên 1, 2 hoặc 3.
Bước 3: Thay thế đoạn thẻ lệnh cũ bằng thẻ lệnh <Respawn random ()> vừa được tạo với dữ liệu đầu vào cho thẻ lệnh này là một thẻ lệnh chọn ngẫu nhiên từ 1 đến 3.');
INSERT INTO homework_assignments (id, course_code, course_name, session_number, title, source_file, problem_text) VALUES ('SA-03', 'SA', 'Coding - Scratch Creator', 3, 'Hành trình bí ngô (Phần 2)', '[SA - Homework] Buổi 3_ Hành trình bí ngô (Phần 2).docx', 'BÀI TẬP VỀ NHÀ
BUỔI 3: HÀNH TRÌNH BÍ NGÔ (Phần 2)
Bộ môn: Coding
Năm môn: Scratch Creator - Basic
Độ tuổi học viên:
Thời lượng:
TRẮC NGHIỆM
CÂU HỎI 1:
Đoạn thẻ lệnh này có ý nghĩa gì?
A.
Tạo hiệu ứng hover cho nhân vật
B.
Tạo hiệu ứng ẩn nhân vật
C.
Tạo hiệu ứng va chạm với nhân vật khác
D.
Tạo hiệu ứng kết thúc trò chơi
Đáp án đúng là: A
CÂU HỎI 2:
Điền vào chỗ trống: Hiệu ứng hover là hiệu ứng mà khi nhân vật va chạm với … thì nhân vật đó sẽ thay đổi về hình dạng bên ngoài đến khi kết thúc va chạm
A.
Nhân vật chính
B.
Cạnh của sân khấu
C.
Con trỏ chuột
D.
⚑
Đáp án đúng là: C
CÂU HỎI 3:
Chọn phương án đúng nhất: Hiệu ứng hover nên được ứng dụng cho nhân vật nào?
A.
Nhân vật chính của trò chơi
B.
Các bản sao của nhân vật chính
C.
Các nút ở giao diện bắt đầu (Play, Setting, Guide, …)
D.
Phông nền của trò chơi
Đáp án đúng là: C
CÂU HỎI 4:
Đâu KHÔNG PHẢI là một ứng dụng của hiệu ứng hover trong dự án?
A.
Giúp cho người dùng biết được con trỏ chuột đang được đặt ở nút nào
B.
Giúp cho giao diện chính có hiệu ứng sinh động hơn
C.
Giúp cho nhân vật di chuyển mượt mà hơn
D.
Giúp cho người dùng biết đó là một phần tử có thể thao tác được
Đáp án đúng là: C
CÂU HỎI 5:
Để tạo hiệu ứng hover khi di chuột vào thì nhân vật sẽ sáng lên, em dùng hiệu ứng nào?
A
brightness
B.
color
C.
pixelate
D.
ghost
Đáp án đúng là: A
CÂU HỎI 6:
Đoạn thẻ lệnh này có chức năng là gì?
A
Nhân vật sẽ to lên dần
B.
Nhân vật sẽ di chuyển về phía cạnh trên của màn hình
C.
Nhân vật sẽ thay đổi màu liên tục
D.
Nhân vật sẽ mờ dần
Đáp án đúng là: D
CÂU HỎI 7:
Thẻ lệnh bên dưới có chức năng là gì?
A.
Di chuyển đến vị trí của nhân vật MindX
B.
Hướng về vị trí của nhân vật MindX
C.
Thay đổi điểm số của nhân vật
D.
Lướt đến vị trí của nhân vật MindX
Đáp án đúng là: B
CÂU HỎI 8:
Ta có biến HP đại diện cho lượng máu của nhân vật, khi máu của nhân vật có giá trị là 0 thì trò chơi kết thúc. Điều kiện nào phù hợp với yêu cầu trên trong một trò chơi bất kỳ?
A.
HP < 1
B.
HP < 0
C.
HP < -1
D.
Tất cả các phương án trên
Đáp án đúng là: A
CÂU HỎI 9
Chọn phương án đúng nhất: Trong một trò chơi bất kỳ, để kết thúc một trò chơi, em sẽ dựa vào yếu tố nào của dự án?
A.
Tốc độ di chuyển của nhân vật chính
B.
Số lượng nhân vật phụ xuất hiện ở trên màn hình
C.
Máu của nhân vật chính
D.
Số bản sao của nhân vật chính
Đáp án đúng là: C
CÂU HỎI 10:
Trong một trò chơi bất kỳ, điều kiện nào KHÔNG CẦN cân nhắc để tăng điểm số cho người chơi.
A.
Khi người chơi tiêu diệt được một đối thủ
B.
Khi người chơi nhặt được phần thưởng
C.
Khi người chơi tồn tại đến một mốc thời gian nhất định
D.
Khi người chơi bắn ra đạn
Đáp án đúng là: D
THỰC HÀNH
ĐỀ BÀI 1:
Giao diện sinh động
Bên cạnh việc tạo hiệu ứng hover bằng việc thay đổi kích thước và thay đổi thông số của các hiệu ứng, chúng ta còn có thể tạo hiệu ứng hover bằng hướng của nhân vật.
HƯỚNG DẪN:
Bước 1: Lập trình kiểm tra va chạm giữa nhân vật và con trỏ chuột
Bước 2: Khi va chạm, nhân vật sẽ liên tục xoay sang trái và xoay sang phải bằng thẻ lệnh xoay kết hợp với vòng lặp <repeat()>.
Bước 3: Khi không va chạm với con trỏ chuột, nhân vật sẽ đặt lại hướng ban đầu.
ĐỀ BÀI 2:
Chức năng bất tử
Khi Farmer va chạm với Enemy, nhân vật chính cần phải có một thời gian bất tử để người chơi có thể trở lại với nhịp độ của trò chơi. Em hãy lập trình tính năng bất tử cho nhân vật Farmer nhé.
HƯỚNG DẪN:
Bước 1: Khởi tạo biến “immortal” cho riêng nhân vật Farmer (Chọn “For this sprite only” khi tạo biến).
Quy định khi biến “immortal” có giá trị là 1 thì nhân vật sẽ bất tử. Ngược lại khi biến “immortal” có giá trị là 0 thì nhân vật sẽ không bất tử.
Bước 2: Điều chỉnh biến “immortal” tại nhân vật Farmer. Khi Farmer va chạm với Enemy sẽ giảm đi 01 máu, sau đó biến “immortal” sẽ được đặt thành 1. Sau khoảng 3 giây, biến “immortal” sẽ được đặt về 0.
Bước 3: Điều chỉnh xử lý va chạm tại nhân vật Farmer. Khi va chạm với nhân vật Enemy sẽ phát tin “Farmer touch Enemy”. Tại vị trí nhận tin, em hãy thêm điều kiện nếu biến “immortal” là 0 (tức không có bất tử) thì mới thực hiện các thẻ lệnh như bình thường. Ngược lại, nếu “immortal” không là 0 thì sẽ không xử lý va chạm.');
INSERT INTO homework_assignments (id, course_code, course_name, session_number, title, source_file, problem_text) VALUES ('SA-01', 'SA', 'Coding - Scratch Creator', 1, 'AI trong cuộc sống', '[SA - Homework] Buổi 1_ AI trong cuộc sống.docx', 'BÀI TẬP VỀ NHÀ
BUỔI 1: AI TRONG CUỘC SỐNG
Bộ môn: Coding
Năm môn: Scratch Creator - Basic
Độ tuổi học viên: … - … Tuổi
Thời lượng: … phút
TRẮC NGHIỆM
CÂU HỎI 1:
Đâu KHÔNG PHẢI là một vật dụng có thể được tích hợp Trí tuệ nhân tạo?
A.
Quạt điện
B.
TV
C.
Đèn điện
D.
Giường ngủ
Đáp án đúng là: D
CÂU HỎI 2:
Đâu là một tính năng tiêu biểu của nhà thông minh được tích hợp Trí tuệ nhân tạo?
A.
Ổ điện có nắp đậy an toàn
B.
Camera theo dõi và thông báo khi phát hiện điều bất thường
C.
Quạt trần có nút điều chỉnh tốc độ
D.
Đèn có tính năng tích trữ điện dùng cho trường hợp mất điện.
Đáp án đúng là: B
CÂU HỎI 3:
Chọn phương án đúng nhất: Thẻ lệnh <ask () and wait> dùng để làm gì?
A.
Hiển thị một hộp thoại và yêu cầu người dùng nhập dữ liệu vào
B.
Chương trình hiển thị một câu hỏi và máy tính sẽ thực hiện tự trả lời
C.
Đặt một phép toán và đợi máy tính xử lý, hiển thị kết quả lên màn hình
D.
Người dùng đặt câu hỏi và máy tính sẽ sử dụng AI để trả lời
Đáp án đúng là: A
CÂU HỎI 4:
Khi nhân vật bị ẩn đi, hộp thoại nhập câu trả lời sẽ được hiển thị như thế nào?
A.
Nhân vật phải tự động hiện lên và câu hộp thoại hiển thị như bình thường
B.
Hộp thoại hiện lên và câu hỏi sẽ được hiển thị trên một nhân vật bất kì
C.
Hiển thị hộp thoại kèm theo câu hỏi ở trên hộp thoại
D.
Không hiển thị
Đáp án đúng là: C
CÂU HỎI 5:
Chọn phương án đúng nhất: Thẻ lệnh <ask () and wait> có thể được đặt trong phông nền không?
A
Được phép đặt ở phông nền và hiển thị giống trường hợp nhân vật bị ẩn
B.
Được phép đăt ở phông nền nhưng câu hỏi không được hiển thị
C.
Được phép đặt ở phông nền khi có ít nhất một nhân vật để thay phông nền hiển thị câu hỏi
D.
Không được phép đặt thẻ lệnh này ở phông nền
Đáp án đúng là: A
CÂU HỎI 6:
Có thể đặt thẻ lệnh <ask () and wait> nhưng không có nội dung bên trong được không?
A
Thẻ lệnh không được thực thi và được lướt qua.
B.
Nhân vật sẽ không hiển thị câu hỏi nhưng hộp thoại nhập câu trả lời vẫn hiện lên
C.
Nhân vật sẽ thực thi như bình thường và phần đặt câu hỏi của nhân vật sẽ không có nội dung, chỉ có màu trắng
D.
Nhân vật sẽ hiển thị câu hỏi mặc định “What’s your name”.
Đáp án đúng là: B
CÂU HỎI 7:
Khi người dùng nhập vào câu trả lời, dữ liệu mà người dùng vừa nhập mặc định được lưu vào đâu?
A.
Tên của nhân vật
B.
Biến do người dùng tạo
C.
Thẻ lệnh <answer>
D.
Không được lưu lại
Đáp án đúng là: C
CÂU HỎI 8:
Nhận định nào sau đây là đúng nhất cho đoạn thẻ lệnh bên dưới?
A.
Chỉ có biến B được thay đổi giá trị, thẻ lệnh đặt giá trị cho biến A sẽ không thực hiện
B.
Biến A sẽ lưu giá trị của lần nhập thứ nhất và biến B sẽ lưu giá trị của lần nhập thứ hai
C.
Biến A và B cùng có giá trị của lần nhập thứ nhất
D.
Biến A và B cùng có giá trị của lần nhập thứ hai
Đáp án đúng là: B
CÂU HỎI 9
Thẻ lệnh <stop [other scripts in sprite]> dùng để làm gì?
A.
Dùng để dừng các đoạn thẻ lệnh khác của nhân vật và đoạn thẻ lệnh chứa thẻ lệnh này vẫn thực thi bình thường
B.
Dùng để tạm dừng toàn bộ trò chơi.
C.
Dùng để dừng đoạn thẻ lệnh đang thực thi và các đoạn thẻ lệnh khác vẫn thực hiện bình thường
D.
Dùng để dừng vòng lặp <forever> và thực thi các thẻ lệnh được nối phía sau
Đáp án đúng là: A
CÂU HỎI 10:
Khi nhấn chuột vào ⚑ nhân vật sẽ thực hiện điều gì?
A.
Di chuyển thẳng về phía trước rồi xoay tại chỗ.
B.
Di chuyển thẳng về phía trước đến khi chạm tường thì bật lại
C.
Di chuyển cong về bên phải và bật lại nếu chạm cạnh
D.
Đứng yên
Đáp án đúng là: B
THỰC HÀNH
ĐỀ BÀI 1:
Bài kiểm tra
Lập trình tạo 03 câu hỏi đơn giản, cho người chơi đọc câu hỏi và trả lời vào hộp thoại. Nếu nội dung mà người chơi đọc vào khớp với đáp án thì sẽ có thông báo chúc mừng. Ngược lại, nếu người chơi trả lời sai thì sẽ có thông báo chia buồn.
HƯỚNG DẪN:
Bước 1: Dùng thẻ lệnh <ask () and wait> dùng để đặt câu hỏi.
Bước 2: Kiểm tra thẻ lệnh <answer> có khớp với đáp án hay không (Thay thế “???” thành đáp án tương tứng).
Bước 3: Dùng cấu trúc rẽ nhánh, nếu đúng thì sẽ thông báo “Chúc mừng! Câu trả lời chính xác”. Ngược lại, nếu sai thì sẽ thông báo “Câu trả lời chưa chính xác, cố lên nhé!”.
ĐỀ BÀI 2:
Ra lệnh nhân vật
Lập trình cho phép người dùng ra lệnh cho nhân vật xoay trái hoặc xoay phải.
Khi người dùng nhập vào “right” thì nhân vật sẽ xoay tại chỗ về hướng bên phải.
Khi người dùng nhập vào “left” thì nhân vật sẽ xoay tại chỗ về hướng bên trái.
HƯỚNG DẪN:
Bước 1: Lập trình cho thẻ lệnh <ask () and wait> hiển thị hộp thoại nhập dữ liệu, kết hợp với thẻ lệnh <forever> để cho hộp thoại luôn được xuất hiện sau khi đã nhập dữ liệu.
Bước 2: Kiểm tra dữ liệu nhập vào. Nếu nhập vào “right” thì sẽ phát tin nhắn right, nếu nhập vào “left” thì sẽ phát tin left.
Bước 3: Khi nhận tin nhắn, lập trình cho nhân vật quay theo hướng tương ứng.
Bước 4: Đặt thẻ lệnh <stop [other scripts in sprite]> ở vị trí phù hợp để nhân vật thay đổi hướng xoay khi nhận tin nhắn.');
INSERT INTO homework_assignments (id, course_code, course_name, session_number, title, source_file, problem_text) VALUES ('SA-06', 'SA', 'Coding - Scratch Creator', 6, 'Chinh phục Vũ Môn (Phần 1)', '[SA - Homework] Buổi 6_ Chinh phục Vũ Môn (Phần 1).docx', 'BÀI TẬP VỀ NHÀ
BUỔI 6: CHINH PHỤC VŨ MÔN (Phần 1)
Bộ môn: Coding
Năm môn: Scratch Creator - Basic
Độ tuổi học viên:
Thời lượng:
TRẮC NGHIỆM
CÂU HỎI 1:
Nhấn và đâu để chụp các hình ảnh từ webcam, làm dataset cho model AI?
A.
Class 1
B.
Hold to Record
C.
Webcam
D.
Add Image Sample
Đáp án đúng là: B
CÂU HỎI 2:
Đâu KHÔNG PHẢI là một tiêu chí để đánh giá dataset?
A.
Hình ảnh cần rõ nét, rõ ràng
B.
Trong một class cần có đầy đủ các hình ảnh của các class còn lại
C.
Hình ảnh cần đầy đủ trường hợp, tránh việc có nhiều hình ảnh giống nhau
D.
Các hình ảnh cần đặc trưng cho class nhằm phân biệt rõ các class với nhau
Đáp án đúng là: B
CÂU HỎI 3:
Chọn phương án đúng nhất: Đâu được xem là hành động nhằm tối ưu dataset?
A.
Trong class nhận diện nghiêng đầu sang trái, cần thêm các hình ảnh từ giữ thẳng đầu đến lúc đầu đường nghiêng hoàn toàn về bên trái.
B.
Trong class nhận diện nghiêng đầu sang trái cần có thêm các hình ảnh của class nghiêng đầu sang phải để đa dạng hình ảnh.
C.
Trong class nhận diện không có người, cần giữ nguyên camera và thêm thật nhiều hình ảnh giống nhau.
D.
Trong class nhận diện có người, cần thêm các trường hợp thấy nửa mặt, nghiêng đầu, xoay mặt sang trái – phải, …
Đáp án đúng là: D
CÂU HỎI 4:
Chọn phương án đúng nhất: Để các thông số trả về từ model AI chính xác hơn, em cần tập trung vào việc …
A.
Xây dựng dataset chi tiết và cụ thể cho từng class
B.
Đảm bảo mạng ổn định
C.
Máy tính cần được cắm sạc liên tục
D.
Chuẩn bị hình ảnh có độ phân giải cao cho các class
Đáp án đúng là: A
CÂU HỎI 5:
Chọn phương án đúng nhất: Dataset tốt quyết định điều gì trong một model AI?
A
Thông số mà model AI trả về sẽ chính xác hơn
B.
Thời gian training model AI sẽ nhanh chóng hơn
C.
Webcam sẽ trong hơn và chụp được nhiều hình ảnh rõ nét hơn
D.
Máy tính sẽ xử lý các tác vụ nhanh hơn
Đáp án đúng là: A
CÂU HỎI 6:
Để thêm nhóm lệnh Teachable Machine vào Raise, em sẽ …
A
Nhấn chuột vào nút “Add Extension” ở góc trái – dưới của giao diện và tìm kiếm “Teachable Machine”
B.
Copy đường link của model AI và dán vào biến có tên “Teachable Machine”.
C.
Khởi tạo nhân vật Teachable Machine từ thư viện nhân vật
D.
Truy cập vào trang web Teachable Machine, tải nhóm lệnh cần thiết ve về máy.
Đáp án đúng là: A
CÂU HỎI 7:
Trong thẻ lệnh <set video transparency ()>, em cần nhập vào giá trị bao nhiêu để phông nền hoàn toàn che được hình ảnh từ webcam mà webcam vẫn nhận dạng được các class?
A.
0
B.
50
C.
99
D.
100
Đáp án đúng là: D
CÂU HỎI 8:
Thẻ lệnh tuỳ chỉnh độ mờ của webcam có chức năng là gì?
A.
Giúp cho người dùng có thể canh chỉnh bản thân ngồi trước camera
B.
Giúp cho webcam có thể nhận diện tốt hơn
C.
Giúp cho model AI trở nên thông minh hơn
D.
Giúp cho nhân vật chính di chuyển mượt hơn và nhanh hơn
Đáp án đúng là: A
CÂU HỎI 9
Thẻ lệnh bên dưới đang có chức năng gì?
A.
Dùng để mở camera
B.
Dùng để tắt camera
C.
Dùng lể lật ngược camera
D.
Tất cả đều đúng
Đáp án đúng là: A
CÂU HỎI 10:
Thẻ lệnh bên dưới dùng để làm gì?
A.
Dùng để thêm một model AI vào dự án
B.
Dùng để kiểm tra model AI có nhận diện được một class cụ thể hay không
C.
Dùng để thêm dataset cho một class để model AI có thể nhận diện tốt hơn.
D.
Dùng để chỉnh sửa các thông số trả về từ model AI cho một class nhất định
Đáp án đúng là: B
THỰC HÀNH
ĐỀ BÀI 1:
KIểm tra model
Sử dụng model AI đã được training tại lớp, em hãy lập trình cho nhân vật mô tả cử động của đầu.
HƯỚNG DẪN:
Bước 1: Khởi tạo một nhân vật bất kỳ từ thư viện nhân vật
Bước 2: Lập trình cho nhân vật mô tả các class được nhận diện
Bước 3: Kiểm tra model AI có nhận diện được các class khi em chuyển động cổ hay không
ĐỀ BÀI 2:
Hiệu ứng mờ dần
Khi bắt đầu trò chơi, em cần cho phép người chơi có một quãng thời gian ngắn thấy được bản thân bên trong khung hình như thế nào nhằm giúp người chơi ngồi ở vị trí trọng tâm của webcam. Em hãy lập trình tính năng này nhé.
HƯỚNG DẪN:
Bước 1: Tạo biến “transparency”
Bước 2: Sau khi nhấn chuột vào , thiết lập biến “transparency” về 0.
Bước 3: Gắn biến “transparency” vào trng thẻ lệnh <set video transparency to ()> nhằm thay đổi độ mờ của video dựa trên biến “transparency”.
Bước 4: Thiết lập vòng lặp để cho biến “transparency” tăng dần đến khi đạt giá trị 100 và không còn thấy hình ảnh từ webcam.');
INSERT INTO homework_assignments (id, course_code, course_name, session_number, title, source_file, problem_text) VALUES ('SA-08', 'SA', 'Coding - Scratch Creator', 8, 'Chinh phục Vũ Môn (Phần 3)', '[SA - Homework] Buổi 8_ Chinh phục Vũ Môn (Phần 3).docx', 'BÀI TẬP VỀ NHÀ
BUỔI 8: CHINH PHỤC VŨ MÔN (Phần 3)
Bộ môn: Coding
Năm môn: Scratch Creator – Advanced
Độ tuổi học viên:
Thời lượng:
TRẮC NGHIỆM
CÂU HỎI 1:
Biến có bao nhiêu dạng hiển thị có sẵn?
A.
1
B.
2
C.
3
D.
4
Đáp án đúng là: C
CÂU HỎI 2:
Dạng hiển thị “Slider” phù hợp trường hợp sử dụng nào?
A.
Dùng để hiển thị máu còn lại của nhân vật
B.
Dùng để hiển thị cho âm lượng
C.
Dùng để hiển thị thời gian đếm ngược
D.
Dùng để hiển thị số điểm của người chơi.
Đáp án đúng là: B
CÂU HỎI 3:
Khi lập trình cho để nhân vật hiển thị giá trị cho một số, mỗi nhân vật cần có bao nhiêu trang phục?
A.
9
B.
10
C.
1
D.
7
Đáp án đúng là: B
CÂU HỎI 4:
Cho biến A có giá trị là 2547, khi áp dụng thẻ lệnh bên dưới thì thẻ lệnh sẽ cho về kết quả là bao nhiêu?
A.
7
B.
25
C.
4
D.
254
Đáp án đúng là: C
CÂU HỎI 5:
Chọn phương án đúng nhất: Việc dùng nhân vật để hiển thị giá trị của biến nhằm mục đích gì?
A
Giúp người chơi quan sát sự thay đổi giá trị của biến tốt hơn
B.
Giúp cho nhân vật di chuyển nhanh hơn
C.
Giúp cho phông nền được thay đổi màu sắc sinh động hơn
D.
Giúp cho độ khó của trò chơi được tăng lên và thay đổi linh hoạt
Đáp án đúng là: A
CÂU HỎI 6:
Chọn phương án đúng và tối ưu nhất: Làm sao để biết được các lần chơi trước của mình có điểm số là bao nhiêu?
A
Trong mỗi lần chơi cần phải quay video và chụp lại màn hình số điểm cuối cùng
B.
Lập trình tạo bảng điểm cho dự án
C.
Dùng giấy, bút để ghi chú lại điểm số cho các lần chơi
D.
Ghi nhớ lại điểm số của các lần chơi
Đáp án đúng là: B
CÂU HỎI 7:
Chức năng chính của bảng điểm trong dự án là gì?
A.
Dùng để lưu lại thời gian các lần chơi
B.
Dùng để lưu lại điểm số và tên người chơi của các lần chơi
C.
Dùng để lưu lại các hành động mà người chơi đã thực hiện trong trò chơi
D.
Dùng để lưu lại tất cả các thông số của nhân vật trong xuyên suố trò chơi.
Đáp án đúng là: B
CÂU HỎI 8:
Đâu là một giao diện cần thiết, bắt buộc phải có trong một dự án?
A.
Giao diện hướng dẫn người chơi
B.
Giao diện kết thúc trò chơi
C.
Giao diện chơi của trò chơi
D.
Giao diện cài đặt
Đáp án đúng là: C
CÂU HỎI 9
Một dự án hoàn thiện, đầy đủ thì cần phải có tối thiểu những giao diện nào?
A.
Giao diện chơi của trò chơi
B.
Giao diện cài đặt, hướng dẫn
C.
Giao diện kết thúc trò chơi
D.
Tất cả đều đúng
Đáp án đúng là: D
CÂU HỎI 10:
Đâu là KHÔNG PHẢI là tiêu chí để đánh giá mức độ hoàn thiện của một trò chơi?
A.
Có đầy đủ các giao diện như giao diện hướng dẫn, giao diện cài đặt, giao diện kết thúc, …
B.
Hình ảnh của các nhân vật bắt mắt, sinh động
C.
Cốt truyện của trò chơi có ý nghĩa, mang thông điệp có ích cho xã hội
D.
Trò chơi phải đơn giản, tạo nhiều điều kiện cho người chơi chiến thắng một cách dễ dàng.
Đáp án đúng là: D
THỰC HÀNH
ĐỀ BÀI 1:
HIỂN THỊ ĐIỂM SỐ
Trong dự án “Chinh phục Vũ Môn”, điểm số của người chơi là không có điểm dừng. Thế nhưng việc hiển thị điểm số hiện tại chỉ dừng lại ở 2 chữ số, tức điểm số tối đa của người chơi được hiển thị là 99. Vậy nên, em hãy lập trình thêm một chữ số hàng trăm cho dự án để điểm số tối đa mà người chơi có thể đạt được là 999 nhé!
HƯỚNG DẪN:
Bước 1: Nhân bản thêm một nhân vật và đặt ở vị trí bên trái các nhân vật đã có.
Bước 2: Lập trình cho chữ cái hàng chục bắt đầu xuất hiện khi biến đạt giá trị lớn hơn 9.
Bước 3: Lập trình hiển thị hàng chục cho biến.
Khi biến có giá trị từ 10 đến 99 (số có 2 chữ số) thì số hàng chục sẽ là chữ cái đầu tiên của số đó.
Khi biến có giá trị từ 100 đến 999 (số có 3 chữ số) thì số hàng chục sẽ là chữ số thứ 2 của số đó.
Bước 4: Lập trình cho chữ số hàng trăm của biến hiển thị khi giá trị của biến lớn hơn 99 và nhân vật sẽ hiển thị ký tự thứ 1 của biến.
ĐỀ BÀI 2:
ÂM THANH CHO DỰ ÁN
Trong dự án “Chinh phục Vũ Môn”, các chức năng chính của dự án đã được hoàn thiện. Để trò chơi trở nên sinh động và hấp dẫn hơn, em hãy thiết kế và thiết lập âm thanh cho trò chơi nhé.
HƯỚNG DẪN:
Bước 1: Xác định các vị trí cần thêm âm thanh
Bước 2: Chọn âm thanh phù hợp
Các vị trí đề xuất:
Va chạm giữa nhân vật chính và chướng ngại vật
Va chạm giữa nhân vật chính và ngôi sao
Âm thanh nền
Âm thanh bắt đầu trò chơi
Âm thanh kết thúc trò chơi
Âm thanh khi thao tác với các nút ở giao diện Menu
…
Bước 3: Thực hiện khởi tạo và thiết lập âm thanh.');
INSERT INTO homework_assignments (id, course_code, course_name, session_number, title, source_file, problem_text) VALUES ('SA-02', 'SA', 'Coding - Scratch Creator', 2, 'Hành trình bí ngô (Phần 1)', '[SA - Homework] Buổi 2_ Hành trình bí ngô (Phần 1).docx', 'BÀI TẬP VỀ NHÀ
BUỔI 2: HÀNH TRÌNH BÍ NGÔ (Phần 1)
Bộ môn: Coding
Năm môn: Scratch Creator - Basic
Độ tuổi học viên:
Thời lượng:
TRẮC NGHIỆM
CÂU HỎI 1:
Thẻ lệnh <broadcast ()> dùng để làm gì?
A.
Dùng để phát ra một tin nhắn
B.
Dùng để nhận một tin nhắn
C.
Dùng để tạo một biến
D.
Dùng để tạo bản sao
Đáp án đúng là: A
CÂU HỎI 2:
Để nhân vật di chuyển xuống cạnh dưới của màn hình, giá trị x và giá trị  y của nhân vật sẽ thay đổi như thế nào?
A.
Giá trị x giảm, giá trị y tăng
B.
Giá trị x giữ nguyên, giá trị y giảm
C.
Giá trị x giảm, giá trị y giữ nguyên
D.
Giá trị x tăng, giá trị y giảm
Đáp án đúng là: B
CÂU HỎI 3:
Khi một bản sao được tạo ra, bản sao đó sẽ mặc định xuất hiện ở đâu?
A.
Tại cạnh dưới của sân khấu
B.
Tại vị trí ngẫu nhiên
C.
Tại vị trí của nhân vật gốc
D.
Tại vị trí trung tâm sân khấu
Đáp án đúng là: C
CÂU HỎI 4:
Chọn phương án đúng nhất: Thẻ lệnh xoá bản sao có thể được đặt trong vòng lặp <forever> không?
A.
Được, thực hiện bình thường
B.
Được, chỉ khi trong vòng lặp có thêm thẻ lệnh rẽ nhánh
C.
Được, chỉ khi trong vòng lặp có thêm thẻ lệnh <wait () seconds>
D.
Không được, bản sao sẽ luôn bị xoá đi
Đáp án đúng là: A
CÂU HỎI 5:
Để bản sao xuất hiện nhiều hơn, em cần làm gì?
A
Giảm thời gian ở thẻ lệnh <wait () seconds>
B.
Giảm số lượng vòng lặp mà thẻ lệnh tạo bản sao đang ở
C.
Giảm số lượng các thẻ lệnh được nối phía sau thẻ lệnh <when I start as a clone>
D.
Không thể lập trình cho bản sao xuất hiện nhiều hơn
Đáp án đúng là: A
CÂU HỎI 6:
Đâu KHÔNG PHẢI là một chức năng của biến?
A
Dùng để quản lý tốc độ di chuyển của nhân vật
B.
Dùng để hiển thị lượng máu còn lại của nhân vật
C.
Dùng để hỗ trợ thẻ lệnh tăng/giảm âm lượng
D.
Dùng để nhận tin nhắn kết thúc trò chơi
Đáp án đúng là: D
CÂU HỎI 7:
Tạo biến “speed” để điều chỉnh tốc độ của một nhân vật, nhằm tránh thao tác nhầm và dễ quản lý biến, em sẽ làm gì để tối ưu nhất?
A.
Tạo biến “speed” như bình thường
B.
Không sử dụng biến, điền giá trị vào thẻ lệnh di chuyển
C.
Đặt tên biến kèm theo tên nhân vật để tránh nhầm lẫn
D.
Tạo biến kèm theo tuỳ chọn “For this sprite only”
Đáp án đúng là: D
CÂU HỎI 8:
Chọn phương án đúng nhất: Biến có thể lưu được những dạng giá trị nào?
A.
Lưu được số
B.
Lưu được chữ cái và số
C.
Ký tự đặc biệt như !@#$
D.
Tất cả các phương án trên
Đáp án đúng là: D
CÂU HỎI 9
Khi thẻ lệnh này được thực thi, nhân vật sẽ ở vị trí nào?
A.
Ở góc trái – trên của sân khấu
B.
Ở góc phải – dưới của sân khấu
C.
Ở góc trái – dưới của sân khấu
D.
Ở chính giữa sân khấu
Đáp án đúng là: B
CÂU HỎI 10:
Để thẻ lệnh <move (10) steps> được thực thi thì những điều kiện nào cần được thoả mãn (Trả về kết quả true)?
A.
Điều kiện 1 và Điều kiện 2
B.
Điều kiện 3 và Điều kiện 4
C.
Thoả 2 điều kiện bất kì trong 4 điều kiện
D.
Tất cả 4 điều kiện
Đáp án đúng là: A
THỰC HÀNH
ĐỀ BÀI 1:
Tốc độ di chuyển
Lập trình tăng đổi tốc độ di chuyển của nhân vật Farmer khi nhấn vào nút “space”.
HƯỚNG DẪN:
Bước 1: Khởi tạo biến “speed” dành riêng cho nhân vật Farmer và gắn biến “speed” vào vị trí tốc độ di chuyển của nhân vật
Bước 2: Lập trình tạo điều kiện nhấn phím, kiểm tra phím “space” có được nhấn hay không. Nếu có thì giá trị của biến “speed” sẽ có giá trị cao hơn, nếu không thì giá trị của biến “speed” sẽ trở về bình thường.
Bước 3: Khi di chuyển với tốc độ nhanh, nhân vật sẽ có hiệu ứng di chuyển như ảnh minh hoạ.
Gợi ý: Sử dụng cơ chế tạo bản sao liên tục. Khi một bản sao được tạo ra thì thêm hiệu ứng “ghost” tăng dần đến 100 thì sẽ xoá bản sao đó.
ĐỀ BÀI 2:
Loài gây hại
Em hãy tìm kiếm thêm 3 – 5 loài gây hại cho cây trồng của người nông dân (ví dụ như sâu, châu chấu, ốc sên, …) và cho các nhân vật gây hại xuất hiện với trang phục ngẫu nhiên
HƯỚNG DẪN:
Bước 1: Sử dụng các công cụ AI để tìm kiếm, xây dựng hình ảnh trang phục cho nhân vật Enemy.
Bước 2: Thực hiện thêm các trang phục cho nhân vật Enemy.
Bước 3: Thay đổi trang phục của nhân vật với yếu tố ngẫu nhiên (Ảnh ví dụ là với 5 trang phục cho nhân vật Enemy).');
INSERT INTO homework_assignments (id, course_code, course_name, session_number, title, source_file, problem_text) VALUES ('SA-04', 'SA', 'Coding - Scratch Creator', 4, 'Hành trình bí ngô (Phần 3)', '[SA - Homework] Buổi 4_ Hành trình bí ngô (Phần 3).docx', 'BÀI TẬP VỀ NHÀ
BUỔI 4: HÀNH TRÌNH BÍ NGÔ (Phần 3)
Bộ môn: Coding
Năm môn: Scratch Creator - Basic
Độ tuổi học viên:
Thời lượng:
TRẮC NGHIỆM
CÂU HỎI 1:
Để tạo một danh sách (List), em cần vào nhóm lệnh nào?
A.
Control
B.
Operators
C.
Variables
D.
My Blocks
Đáp án đúng là: C
CÂU HỎI 2:
Đâu là bước còn thiếu trong các bước tạo danh sách (List)
Bước 1: Nhấn chuột chọn vào nhóm lệnh "Variables".
Bước 2: ???
Bước 3: Nhập tên cho danh sách và nhấn "OK".
A.
Nhấn chuột vào nút "Make a Variable"
B.
Nhấn chuột vào nút "Make a List"
C.
Nhấn chuột vào nút "Make a My Blocks"
D.
Nhấn chuột vào ⚑
Đáp án đúng là: B
CÂU HỎI 3:
Thẻ lệnh này có chức năng là gì?
A.
Thêm phần tử “pencil” vào danh sách Bag
B.
Danh sách Bag được đổi tên thành “pencil”
C.
Thêm phần tử “pencil” vào danh sách Bag nếu trong danh sách Bag chưa có phần tử “pencil”. Ngược lại, nếu Bag đã có phần tử “pencil” thì sẽ không thêm vào.
D.
Thay đổi phần từ “pencil” thành “Bag” trong danh sách.
Đáp án đúng là: A
CÂU HỎI 4:
Đâu là một nhận định CHƯA ĐÚNG về danh sách (List)
A.
Danh sách có thể được ẩn và hiện tương tự như biến
B.
Một phần tử trong danh sách gồm số thứ tự và nội dung của phần tử đó
C.
Danh sách A có thể được gán cho danh sách B thông qua 01 thẻ lệnh có sẵn
D.
Danh sách như là một biến chứa nhiều các biến khác
Đáp án đúng là: C
CÂU HỎI 5:
Chọn phương án đúng nhất: Giá trị giới hạn của dạng hiển thị “Slider” là bao nhiêu?
A
Từ 1 đến 100
B.
Từ 1 đến 3
C.
Từ 1 đến 10
D.
Có thể thay đổi tuỳ theo nhu cầu
Đáp án đúng là: D
CÂU HỎI 6:
Đâu là một ứng dụng của danh sách trong trò chơi?
A
Lưu lại máu của người chơi
B.
Lưu lại điểm số của các lần chơi
C.
Lưu lại tên của nhân vật chính
D.
Lưu lại dự án Scratch
Đáp án đúng là: B
CÂU HỎI 7:
Khi người dùng nhập vào “MindX” và điểm số mà người chơi đạt được là 9. Sau khi thẻ lệnh bên dưới được thực thi, kết quả thu được là gì?
A.
MindX: 9
B.
9: MindX
C.
MindX9
D.
MindX: score
Đáp án đúng là: A
CÂU HỎI 8:
Đoạn thẻ lệnh này có chức năng là gì?
A.
Thay đổi đoạn âm thanh dựa trên giá trị của biến “Volume”
B.
Thay đổi hiệu ứng âm thanh dựa trên biến “Volume”
C.
Thay đổi giá trị của biến “Volume”
D.
Cập nhật âm lượng dựa trên biến “Volume”
Đáp án đúng là: D
CÂU HỎI 9
Để chọn âm thanh nền cho dự án, em chọn các âm thanh thuộc thẻ danh sách nào?
A.
Animals
B.
Effects
C.
Loops
D.
Notes
Đáp án đúng là: C
CÂU HỎI 10:
Chọn phương án đúng nhất: Đâu KHÔNG PHẢI là một chức năng của âm thanh trong trò chơi
A.
Âm thanh giúp cho nhân vật chính di chuyển nhanh hơn
B.
Âm thanh giúp cho người chơi nhận biết được điểm số mà mình đạt được.
C.
Âm thanh nền giúp cho dự án trở nên sinh động hơn
D.
Âm thanh giúp cho người chơi ý thức được nhân vật chính vừa mất máu
Đáp án đúng là: A
THỰC HÀNH
ĐỀ BÀI 1:
Tăng mức độ khó
Dự án đang có 03 mức độ khó và chỉ được thay đổi ở giao diện Setting, em hãy lập trình tự động nâng độ khó của dự án
HƯỚNG DẪN:
Bước 1: Thiết kế, lập trình độ khó từ 03 mức lên 05 độ khó khác nhau.
Bước 2: Thiết kế mức độ tăng độ khó cho trò chơi. Ví dụ như người chơi đạt mức 20 điểm thì sẽ tăng mức độ khó lên 01 bậc, khi đạt được 50 điểm thì tiếp tục tăng thêm 01 bậc.
Bước 3: Lập trình xác định giá trị của biến “Score”, khi đạt được mức độ đề ra thì sẽ tăng giá trị của biến level.
ĐỀ BÀI 2:
Tắt/mở âm thanh
Lập trình tạo chức năng tắt/mở âm thanh tại giao diện Setting của dự án.
HƯỚNG DẪN:
Bước 1: Khởi tạo nhân vật Button3 từ thư viện nhân vật và thiết kế lại nhân vật như ví dụ
Trang phục mở âm thanh
Trang phục tắt âm thanh
Bước 2: Lập trình khi nhấn chuột vào nhân vật thì sẽ được đổi trang phục còn lại
Bước 3: Khi trang phục được chuyển sang “mở âm thanh” được hiện tức biến Volume được đặt giá trị là 10. Khi trang phục “tắt âm thanh” được hiện lên tức biến Volume được đặt giá trị là 0.');
INSERT INTO homework_assignments (id, course_code, course_name, session_number, title, source_file, problem_text) VALUES ('SI-04', 'SI', 'Coding - Scratch Creator', 4, 'Giao diện cho dự án', '[SI - Homework] Buổi 4_ Giao diện cho dự án.docx', 'BÀI TẬP VỀ NHÀ
BUỔI 4: GIAO DIỆN CHO DỰ ÁN
Bộ môn: Coding
Năm môn: Scratch Creator - Intensive
Độ tuổi học viên: … - … Tuổi
Thời lượng: … phút
TRẮC NGHIỆM
CÂU HỎI 1:
Vai trò chính của giao diện bắt đầu là gì?
A.
Giúp người chơi thoát trò chơi
B.
Chào đón và tạo ấn tượng đầu tiên cho người chơi
C.
Hiển thị kết quả trò chơi
D.
Hiển thị điểm số cao nhất
Đáp án đúng là: B
CÂU HỎI 2:
Một trò chơi có giao diện mở đầu sẽ mang lại cảm giác gì?
A.
Chuyên nghiệp, hấp dẫn
B.
Khó sử dụng
C.
Làm cho phần chơi chính trở nên cuốn hút hơn
D.
Dễ chiến thắng trò chơi hơn
Đáp án đúng là: A
CÂU HỎI 3:
Sơ đồ giao diện giúp ích như thế nào trong lúc lập trình giao diện trò chơi?
A.
Tạo hiệu ứng âm thanh cho trò chơi
B.
Hỗ trợ người chơi điều hướng giao diện hợp lý
C.
Giúp các nhân vật khác di chuyển mượt mà hơn
D.
Giúp âm thanh của trò chơi trở nên dịu và êm hơn
Đáp án đúng là: A
CÂU HỎI 4:
Một sơ đồ giao diện khép kín có nghĩa là gì?
A.
Tạo một vòng tuần hoàn mà người chơi không cần nhấn ⚑ nhiều lần
B.
Chỉ có thể thực hiện một thao tác duy nhất với giao diện
C.
Giao diện cần ít hoạ tiết
D.
Giao diện cần có các hình tròn
Đáp án đúng là: A
CÂU HỎI 5:
Một giao diện khép kín giúp đảm bảo rằng người chơi luôn quay về đâu?
A.
Màn chơi chính
B.
Bảng điểm
C.
Menu chính
D.
Giao diện Setting
Đáp án đúng là: C
CÂU HỎI 6:
Đâu KHONG PHẢI là một hiệu ứng mà em đã được học?
A
Hiệu ứng ghost
B.
Hiệu ứng pixelate
C.
Hiệu ứng big bang
D.
Hiệu ứng hover
Đáp án đúng là: C
CÂU HỎI 7:
Hiệu ứng hover giúp gì cho trò chơi?
A.
Làm âm thanh nền trở nên sinh động hơn
B.
Giúp trò chơi dễ điều khiển hơn
C.
Làm cho giao diện bắt đầu hấp dẫn hơn
D.
Tăng độ khó cho trò chơi
Đáp án đúng là: C
CÂU HỎI 8:
Hiệu ứng clicked để làm gì?
A.
Làm di chuyển các nhân vật trong trò chơi
B.
Hiển thị các thông báo
C.
Có hoạt ảnh khi nhấn chuột vào
D.
Thay đổi âm thanh của dự án
Đáp án đúng là: C
CÂU HỎI 9
Hiệu ứng clicked sẽ được kích hoạt khi nào?
A.
Khi người chơi nhấn chuột vào ⚑
B.
Khi người chơi nhấn Enter
C
Khi người chơi di chuột vào nhân vật
D.
Khi người chơi nhấn chuột vào nhân vật đó
Đáp án đúng là: D
CÂU HỎI 10:
Điểm chung của hiệu ứng hover và hiệu ứng clicked là gì?
A.
Đều là hiệu ứng thay đổi hình nền
B.
Đều được ứng dụng chính cho các nút của trò chơi
C.
Đều được dùng để nâng cao độ khó cho trò chơi
D.
Đều được dùng để âm thanh của trò chơi trở nên sinh động hơn
Đáp án đúng là: B
THỰC HÀNH
ĐỀ BÀI:
Thực hiện hoàn thiện lập trình hoàn thiện giao diện cho dự án');
INSERT INTO homework_assignments (id, course_code, course_name, session_number, title, source_file, problem_text) VALUES ('SI-02', 'SI', 'Coding - Scratch Creator', 2, 'Công xưởng phát minh', '[SI - Homework] Buổi 2_ Công xưởng phát minh.docx', 'BÀI TẬP VỀ NHÀ
BUỔI 2: CÔNG XƯỞNG PHÁT MINH
Bộ môn: Coding
Năm môn: Scratch Creator - Intensive
Độ tuổi học viên: … - … Tuổi
Thời lượng: … phút
TRẮC NGHIỆM
CÂU HỎI 1:
Đâu KHÔNG PHẢI là điểm phát triển của sản phẩm ở level Advanced so với sản phẩm ở level Basic là gì?
A.
Danh sách
B.
Biến
C.
My Blocks
D.
Hiệu ứng hover
Đáp án đúng là: B
CÂU HỎI 2:
Sản phẩm cuối khoá ở level nào sẽ được đánh giá là hoàn thiện nhất?
A.
Basic
B.
Advanced
C.
Intensive
D.
Trial
Đáp án đúng là: C
CÂU HỎI 3:
Level Intensive có điểm gì đặc biệt so với các level đã học trước đó?
A.
Có nhiều công cụ lập trình hơn
B.
Có nhiều tài nguyên, hình ảnh cho dự án hơn
C.
Học được nhiều kiến thức mới hơn
D.
Thời gian lập trình kéo dài hơn
Đáp án đúng là: D
CÂU HỎI 4:
Chọn phương án đúng nhất: Dự án ở level Intensive bắt buộc phải đảm bảo tiêu chí nào?
A.
Tính năng hiện đại nhất
B.
Hình ảnh phải chuyên nghiệp
C.
Các tính năng được hoàn thiện
D.
Có thông điệp ý nghĩa trong cuộc sống
Đáp án đúng là: D
CÂU HỎI 5:
Một ý tưởng khả thi là ý tưởng như thế nào?
A.
Có thông điệp ý nghĩa trong cuộc sống
B.
Quy mô có thể thực hiện được trong thời gian cho phép
C.
Dự án có thể xây dựng được trên nền tảng Scratch
D.
Tất cả các phương án trên
Đáp án đúng là: D
CÂU HỎI 6:
Timeline có vai trò như thế nào?
A
Giúp quản lý tốt tiến độ của dự án
B.
Tạo các hình ảnh trong dự án trở nên sinh động hơn
C.
Lập trình tạo đồng hồ đếm ngược trong dự án
D.
Hỗ trợ làm bài tập về nhà
Đáp án đúng là: A
CÂU HỎI 7:
Timeline giúp em xác định được gì trong quá trình thực hiện dự án
A.
Số lượng thành viên trong nhóm
B.
Tiêu chí đánh giá sản phẩm
C.
Mục tiêu của từng buổi học
D.
Các dự án khác của các bạn trong lớp
Đáp án đúng là: C
CÂU HỎI 8:
Trong timeline cố định, em sẽ làm gì vào buổi học thứ 5 và 9?
A.
Làm bài trình chiếu
B.
Báo cáo tiến độ
C.
Thuyết trình thử
D.
Tìm kiếm tài nguyên
Đáp án đúng là: B
CÂU HỎI 9
Trong timeline cố định, em sẽ làm gì vào buổi học thứ 13?
A.
Làm bài trình chiếu
B.
Báo cáo tiến độ
C.
Thuyết trình thử
D.
Tìm kiếm tài nguyên
Đáp án đúng là: A
CÂU HỎI 10:
Sản phảm cuối khoá ở level Intensive có vai trò như thế nào?
A.
Là sản phẩm hoàn thiện nhất, thể hiện kiến thức và kỹ năng đã học qua một năm học tập ở mindX
B.
Là sản phẩm nhỏ gọn, chỉ cần thể hiện những kiến thứ cơ bản kết hợp với các kiến thức đã học ở level Intensive
C.
Là một dự án cuối khoá như các level trước
D.
Tất cả các đáp án trên
Đáp án đúng là: A
THỰC HÀNH
ĐỀ BÀI:
Thực hiện thiết kế chi tiết timeline cho dự án của em');
INSERT INTO homework_assignments (id, course_code, course_name, session_number, title, source_file, problem_text) VALUES ('SI-07', 'SI', 'Coding - Scratch Creator', 7, 'Hiệu ứng phá huỷ', '[SI - Homework] Buổi 7_ Hiệu ứng phá huỷ.docx', 'BÀI TẬP VỀ NHÀ
BUỔI 7: HIỆU ỨNG PHÁ HUỶ
Bộ môn: Coding
Năm môn: Scratch Creator - Intensive
Độ tuổi học viên: … - … Tuổi
Thời lượng: … phút
TRẮC NGHIỆM
CÂU HỎI 1:
Đâu là một trường hợp mà nhân vật cần có hiệu ứng phá huỷ?
A.
Khi nhân vật đó bị tiêu diệt
B.
Khi nhân vật chạm có hiệu ứng di chuyển
C.
Khi nhân vật được điều khiển sang trái
D.
Khi nhân vật chạm vào cạnh của màn hình
Đáp án đúng là: A
CÂU HỎI 2:
Để có hiệu ứng phá huỷ, nhân vật hỗ trợ cần phải có những gì?
A.
Nhân vật vụ nổ, đám khói, … để chèn vào vị trí xảy ra va chạm
B.
Trang phục cho nhân vật để tạo hiệu ứng di chuyển
C.
Hiệu ứng hover cho nhân vật hỗ trợ hiệu ứng phá huỷ
D.
Biến thể hiện tốc độ di chuyển
Đáp án đúng là: A
CÂU HỎI 3:
Hiệu ứng phá huỷ có chức năng gì?
A.
Dùng để tăng độ khó của trò chơi
B.
Dùng để xoá nhân vật trong phần lập trình
C.
Dùng để cho nhân vật ẩn mượt hơn
D.
Dùng để tạo hiệu ứng hover hoặc clicked
Đáp án đúng là: C
CÂU HỎI 4:
Chọn phương án đúng nhất: Nhân vật hỗ trợ hiệu ứng phá huỷ sẽ xuất hiện tại vị trí nào?
A.
Tại vị trí của các nút Play, Guide, Setting
B.
Tại nơi hiển thị điểm số
C.
Vị trí x, y mà nhân vật va chạm
D.
Tại chính giữa màn hình
Đáp án đúng là: C
CÂU HỎI 5:
Hiệu ứng phá huỷ sẽ xảy ra khi nào?
A.
Khi biến Score tăng thêm một đơn vị
B.
Khi nhấn chuột và ⚑
C.
Khi nhận tin “Play”
D.
Khi xảy ra va chạm giữa 2 nhân vật
Đáp án đúng là: B
CÂU HỎI 6:
Biến xtouch và biến ytouch có ý nghĩa là gì?
A
Lưu vị trí xảy ra va chạm
B.
Lưu tốc độ di chuyển
C.
Lưu điểm số của người chơi
D.
Lưu thời gian mà người chơi đã chơi
Đáp án đúng là: A
CÂU HỎI 7:
Trong đoạn thẻ lệnh bên dưới, tin nhắn “touch” sẽ thông báo để tạo ra hiệu ứng phá huỷ khi …
A.
Nhân vật va chạm với nhân vật chính
B.
Nhân vật có giá trị y bé hơn -150
C.
Nhân vật chạm phải cạnh của sân khấu
D.
Nhân vật chạm phải con trỏ chuột
Đáp án đúng là: B
CÂU HỎI 8:
Khi nhân vật hỗ trợ hiệu ứng phá huỷ được hiển thị, nhân vật này sẽ xuất hiện tại vị trí xảy ra va chạm và …
A.
Mờ dần và biến mất
B.
Đột nhiên biến mất sau 50 giây
C.
Đổi màu liên tục và biến mất
D.
Ẩn đi ngay lập tức
Đáp án đúng là: D
CÂU HỎI 9
Để tạo được hiệu ứng phá huỷ, em KHÔNG CẦN vận dụng các kiến thức nào?
A.
Tạo bản sao và nhân bản
B.
Cấu trúc lặp
C
Biến và hiệu ứng
D.
Danh sách
Đáp án đúng là: D
CÂU HỎI 10:
Thẻ lệnh <go to x: () y: ()> dùng để làm gì?
b
A.
Để nhân vật kiểm tra có va chạm với nhân vật khác hay chưa
B.
Để nhân vật vụ nổ di chuyển đến vị trí xảy ra va chạm
C.
Để nhân vật mờ dần và biến mất
D.
Để nhân vật hiện lên
Đáp án đúng là: B
THỰC HÀNH
ĐỀ BÀI:
Tìm kiếm một nhân vật hỗ trợ làm hiệu ứng phá huỷ, lập trình cho nhân vật hỗ trở hiển thị khi nhấn chuột vào nhân vật Mèo Scratch.');
INSERT INTO homework_assignments (id, course_code, course_name, session_number, title, source_file, problem_text) VALUES ('SI-06', 'SI', 'Coding - Scratch Creator', 6, 'Phần mở rộng Text to Speech', '[SI - Homework] Buổi 6_ Phần mở rộng Text to Speech.docx', 'BÀI TẬP VỀ NHÀ
BUỔI 6: PHẦN MỞ RỘNG TEXT TO SPEECH
Bộ môn: Coding
Năm môn: Scratch Creator - Intensive
Độ tuổi học viên: … - … Tuổi
Thời lượng: … phút
TRẮC NGHIỆM
CÂU HỎI 1:
Text to Speech là gì?
A.
Công nghệ chuyển đổi giọng nói thành văn bản
B.
Công nghệ chuyển đổi văn bản thành giọng nói
C.
Công nghệ chuyển đổi hình ảnh thành giọng nói
D.
Công nghệ chuyển đổi âm thanh thành hình ảnh
Đáp án đúng là: B
CÂU HỎI 2:
Trường hợp nào cần sử dụng đến công cụ Text to Speech
A.
Phát nhạc trên máy nghe nhạc
B.
Hiển thị nội dung bài báo trên máy tính
C.
Tủ lạnh thông báo “Nước đá đã đông”
D.
Ghi âm bài giảng của giáo viên
Đáp án đúng là: C
CÂU HỎI 3:
Công cụ Text to Speech có thể thay thế việc nào sau đây?
A.
Đọc văn bản
B.
Viết văn bản
C.
Chỉnh sửa văn bản
D.
Thay đổi màu văn bản
Đáp án đúng là: A
CÂU HỎI 4:
Tính năng nào KHÔNG liên quan đến Text to Speech?
A.
Đọc văn bản thành tiếng
B.
Hiên thị văn bản lên màn hình
C.
Phát âm nội dung của thông báo
D.
Hỗ trợ người dùng nghe nội dung
Đáp án đúng là: C
CÂU HỎI 5:
Text to Speech hỗ trợ như thế nào trong dự án?
A.
Tạo ra hình ảnh sống động cho nhân vật chính
B.
Chuyển đổi văn bản ở giao diện Guide thành giọng đọc
C.
Giúp người dùng tương tác với menu chính tốt hơn
D.
Tự động dịch ngôn ngữ thành tiếng Việt
Đáp án đúng là: B
CÂU HỎI 6:
Thẻ lệnh <speak (hello)> có ý nghĩa là gì?
A
Nhân vật sẽ hiện bong bóng hội thoại với nội dung “hello”
B.
Dự án sẽ phát âm thanh “hello”
C.
Nhân vật sẽ đổi sang trang phục có tên là “hello”
D.
Dự án sẽ hiện nội dung “hello” lên giữa màn hình
Đáp án đúng là: B
CÂU HỎI 7:
Thẻ lệnh <set voice to ()> dùng để làm gì?
A.
Thay đổi hình ảnh của phông nền
B.
Thay đổi âm lượng của giọng đọc
C.
Thay đổi giọng đọc của dự án
D.
Thay đổi nội dung của văn bản
Đáp án đúng là: C
CÂU HỎI 8:
Nút “Add Extension” (thêm phần mở rộng) nằm ở vị trí nào trên giao diện làm việc của Scratch?
A.
Góc trái trên
B.
Góc phải trên
C.
Góc phải dưới
D.
Góc trái dưới
Đáp án đúng là: D
CÂU HỎI 9
Giọng đọc nào sẽ phát âm như tiếng mèo kêu?
A.
kitten
B.
alto
C
tensor
D.
squeak
Đáp án đúng là: A
CÂU HỎI 10:
Sau khi thêm phần mở rộng Text to Speech, em sẽ nhận được bao nhiêu thẻ lệnh mới
A.
2
B.
3
C.
4
D.
5
Đáp án đúng là: B
THỰC HÀNH
ĐỀ BÀI:
Em hãy lập trình mô tả về dự án của em thông qua giọng đọc bằng tiếng Anh (Có thể sử dụng các công cụ dịch để hỗ trợ).');
INSERT INTO homework_assignments (id, course_code, course_name, session_number, title, source_file, problem_text) VALUES ('SI-03', 'SI', 'Coding - Scratch Creator', 3, 'Tài nguyên cho dự án', '[SI - Homework] Buổi 3_ Tài nguyên cho dự án.docx', 'BÀI TẬP VỀ NHÀ
BUỔI 3: TÀI NGUYÊN CHO DỰ ÁN
Bộ môn: Coding
Năm môn: Scratch Creator - Intensive
Độ tuổi học viên: … - … Tuổi
Thời lượng: … phút
TRẮC NGHIỆM
CÂU HỎI 1:
Vì sao hình ảnh lại quan trọng trong trò chơi?
A.
Giúp nhân vật chính di chuyển nhanh hơn
B.
Tạo sự hấp dẫn và ấn tượng cho người chơi
C.
Giảm dung lượng cho trò chơi
D.
Giúp người chơi dễ chiến thắng trò chơi
Đáp án đúng là: B
CÂU HỎI 2:
Nếu trò chơi có chủ đề mùa đông, hình ảnh của các nhân vật nên có điểm gì đặc trưng?
A.
Liên tưởng đến thời tiết lạnh
B.
Liên tưởng đến ngày Tết
C.
Liên tưởng đến động vật hoang dã
D.
Liên tưởng đến tình cảm gia đình
Đáp án đúng là: A
CÂU HỎI 3:
Màu của phông nền (backdrop) ảnh hưởng như thế nào đến tổng quan của trò chơi?
A.
Giúp làm nổi bật các nhân vật trên dự án
B.
Giúp tăng độ phân giải của hình ảnh
C.
Giúp các nhân vật khác di chuyển mượt mà hơn
D.
Giúp âm thanh của trò chơi trở nên dịu và êm hơn
Đáp án đúng là: A
CÂU HỎI 4:
Màu nền của dự án nên TRÁNH điều gì để không ảnh hưởng đến hình ảnh của nhân vật?
A.
Màu nền cần nổi bật
B.
Màu nền trùng với màu của nhân vật
C.
Màu nền cần ít hoạ tiết
D.
Màu nền cần màu sắc tối và trầm
Đáp án đúng là: B
CÂU HỎI 5:
Các trang phục của nhân vật giúp ích điều gì cho dự án?
A.
Có thể tạo được hiệu ứng chuyển động cho nhân vật
B.
Giúp nhân vật sắc nét hơn
C.
Giúp nhân vật di chuyển nhanh hơn
D.
Tất cả các phương án trên
Đáp án đúng là: A
CÂU HỎI 6:
Việc lựa chọn hình ảnh cho trò chơi cần dựa vào yếu tố nào?
A
Chủ đề của dự án
B.
Cách điều khiển nhân vật chính
C.
Quy mô của trò chơi
D.
Thời gian thực hiện dự án
Đáp án đúng là: A
CÂU HỎI 7:
Nếu màu nền trùng với màu của nhân vật, điều gì có thể xảy ra?
A.
Nhân vật sẽ di chuyển nhanh hơn
B.
Nhân vật sẽ trở nên nổi bậc hơn
C.
Nhân vật và phông nền sẽ bị lẫn vào nhau, khó nhận diện
D.
Nhân vật sẽ trở nên dễ nhìn hơn
Đáp án đúng là: C
CÂU HỎI 8:
Công cụ Craiyon có chức năng là gì?
A.
Tạo được hình ảnh theo mô tả cụ thể
B.
Tạo hiệu ứng âm thanh theo mô tả
C.
Hỗ trợ lập trình cho dự án
D.
Hỗ trợ hoàn thiện và đóng gói dự án
Đáp án đúng là: A
CÂU HỎI 9
Đâu là tên của một kho cung cấp tài nguyên thực hiện dự án trò chơi?
A.
Shutterstock
B.
Craftpix
C.
Freepik
D.
Youtube
Đáp án đúng là: D
CÂU HỎI 10:
Đâu KHÔNG PHẢI là một yếu tố để lựa chọn hình ảnh cho dự án
A.
Màu chủ đạo của dự án
B.
Cốt truyện của dự án
C.
Kích thước của các hình ảnh
D.
Tất cả các đáp án trên
Đáp án đúng là: C
THỰC HÀNH
ĐỀ BÀI:
Thực hiện hoàn thiện các tài nguyên cho dự án');
INSERT INTO homework_assignments (id, course_code, course_name, session_number, title, source_file, problem_text) VALUES ('SI-08', 'SI', 'Coding - Scratch Creator', 8, 'Hiệu ứng bắt đầu - kết thúc', '[SI - Homework] Buổi 8_ Hiệu ứng bắt đầu - kết thúc.docx', 'BÀI TẬP VỀ NHÀ
BUỔI 8: HIỆU ỨNG BẮT ĐẦU – KẾT THÚC
Bộ môn: Coding
Năm môn: Scratch Creator - Intensive
Độ tuổi học viên: … - … Tuổi
Thời lượng: … phút
TRẮC NGHIỆM
CÂU HỎI 1:
Hiệu ứng bắt đầu có vai trò như thế nào?
A.
Để thêm hiệu ứng hoạt ảnh cho tất cả các nhân vật
B.
Cho nhân vật chính di chuyển mượt mà hơn
C.
Để tăng độ khó cho trò chơi
D.
Có thêm thời gian để người chơi đặt tay lên bàn phím
Đáp án đúng là: D
CÂU HỎI 2:
Trên hiệu ứng bắt đầu mẫu, cần có bao nhiêu trang phục?
A.
1
B.
2
C.
3
D.
4
Đáp án đúng là: D
CÂU HỎI 3:
Trong phần định nghĩa thẻ lệnh Effect Start, biến costume có chức năng là gì?
A.
Để xác định trang phục được hiển thị
B.
Để xác định số lượng trang phục được sử dụng cho hiệu ứng
C.
Để cho nhân vật ẩn mượt hơn
D.
Để đếm thời gian ẩn nhân vật
Đáp án đúng là: A
CÂU HỎI 4:
Số lần lặp trên vòng lặp repeat quyết định điều gì?
A.
Số lần nhân vật ẩn và hiện
B.
Số lượng trang phục được thay đổi
C.
Độ mượt của hiệu ứng ẩn nhân vật
D.
Khoảng cách mà nhân vật di chuyển
Đáp án đúng là: C
CÂU HỎI 5:
Đâu không phải là một chức năng của hiệu ứng bắt đầu?
A.
Làm trò chơi trở nên chuyên nghiệp hơn
B.
Tạo khoảng thời gian trống để người chơi chuẩn bị
C.
Tạo sự thoải mái cho người chơi
D.
Nâng cao độ khó cho trò chơi
Đáp án đúng là: C
CÂU HỎI 6:
Trong phần lập trình tạo hiệu ứng bắt đầu mẫu, phần 1, 2, 3 và Start là gì?
A
Là tên của các trang phục sẽ xuất hiện
B.
Là thời gian xuất hiện của nhân vật
C.
Phát ra âm thanh tương ứng
D.
Là tổng thời gian cho hiệu ứng bắt đầu
Đáp án đúng là: A
CÂU HỎI 7:
Hiệu ứng bắt đầu sẽ được thêm vào thời điểm nào trong dự án?
A.
Khi người chơi bị mất máu
B.
Khi người chơi nhấn chuột vào nút Play
C.
Khi người chơi nhận được điểm số đầu tiên
D.
Nhân vật chạm phải con trỏ chuột
Đáp án đúng là: B
CÂU HỎI 8:
Khi kết thúc hiệu ứng bắt đầu, điều gì sẽ xảy ra tiếp theo?
A.
Quay lại menu chính
B.
Tăng điểm số thêm 1 đơn vị
C.
Hiển thị bảng điểm
D.
Trò chơi bắt đầu
Đáp án đúng là: D
CÂU HỎI 9
Trong phần hướng dẫn lập trình tạo hiệu ứng bắt đầu, đâu là kiến thức trọng tâm mà em đã vận dụng?
A.
Toạ độ
B.
Biến
C
My Blocks
D.
Danh sách
Đáp án đúng là: C
CÂU HỎI 10:
Chọn phương án đúng nhất: Vì sao thẻ vòng lặp repeat được sử dụng mà không phải là vòng lặp forever?
A.
Hoàn toàn có thể sử dụng vòng lặp forever để thay cho vòng lặp repeat
B.
Vòng lặp repeat sẽ có điểm dừng để các thẻ lệnh Effect Start tiếp theo được thực hiện
C.
Vì chỉ vòng lặp repeat mới có thể tạo được hiệu ứng mờ dần
D.
Vì vòng lặp forever không thể nối vào đoạn thẻ lệnh define
Đáp án đúng là: B
THỰC HÀNH
ĐỀ BÀI:
Thực hiện tạo hiệu ứng kết thúc trò chơi với nội dung “Game Over” sẽ được hiển thị sau khi nhấn chuột vào ⚑ và mờ  dần sau 3 giây.');
INSERT INTO homework_assignments (id, course_code, course_name, session_number, title, source_file, problem_text) VALUES ('SI-01', 'SI', 'Coding - Scratch Creator', 1, 'AI trong học tập', '[SI - Homework] Buổi 1_ AI trong học tập.docx', 'BÀI TẬP VỀ NHÀ
BUỔI 1: AI TRONG HỌC TẬP
Bộ môn: Coding
Năm môn: Scratch Creator - Intensive
Độ tuổi học viên: … - … Tuổi
Thời lượng: … phút
TRẮC NGHIỆM
CÂU HỎI 1:
Đâu là tên của một công cụ AI?
A.
ChatGPT
B.
Messenger
C.
Zalo
D.
WeChat
Đáp án đúng là: A
CÂU HỎI 2:
Công cụ ChatGPT dùng để làm gì?
A.
Là công cụ điều khiển nhà thông minh
B.
Dùng để nhắn tin với bạn bè
C.
Trả lời thực hiện các yêu cầu mà em đặt ra
D.
Có chức năng thay cho máy tính để bàn
Đáp án đúng là: C
CÂU HỎI 3:
Đâu là điều mà ChatGPT KHÔNG THỂ làm được?
A.
Hướng dẫn lập trình
B.
Trả lời bài tập toán
C.
Tạo ra các hình ảnh
D.
Tắt mở đèn trong nhà thông minh
Đáp án đúng là: D
CÂU HỎI 4:
Nhận định nào sau đây là đúng?
A.
ChatGPT có thể trả lời đúng tất cả các câu hỏi mà em đặt ra
B.
ChatGPT có thể tạo ra được một chiếc xe
C.
ChatGPT có thể hướng dẫn em lập trình Scratch
D.
ChatGPT có thể khởi tạo được một dự án Scratch
Đáp án đúng là: C
CÂU HỎI 5:
Đâu KHÔNG PHẢI cách ra lệnh cho ChatGPT?
A.
Nhập nội dung yêu cầu
B.
Ra lệnh bằng giọng nói
C.
Gửi file vản bản cho ChatGPT đọc
D.
Tưởng tượng yêu cầu trong đầu
Đáp án đúng là: D
CÂU HỎI 6:
ChatGPT có thể hỗ trợ em học lập trình Scratch như thế nào?
A
Hỗ trợ ý tưởng, gợi mở cách thực hiện một nhiệm vụ được giao
B.
Tạo ra các thẻ lệnh có thể sao chép vào giao diện làm việc của Scratch
C.
Tạo ra được một dự án Scratch hoàn chỉnh với những mô tả mà em nhập vào
D.
Thay em xử lý các bài tập về nhà mà thầy/cô đã giao
Đáp án đúng là: A
CÂU HỎI 7:
Trong phần lập trình tìm ra số trung bình trong danh sách Table Score, biến “sum” được dùng để làm gì?
A.
Lưu tổng các số trong Table Score
B.
Lưu giá trị trung bình của các số trong Table Score
C.
Lưu lần lượt các giá trị của các số trong Table Score
D.
Không được lưu gì cả
Đáp án đúng là: A
CÂU HỎI 8:
Trong phần lập trình tìm ra số trung bình trong danh sách Table Score, biến “index” được dùng để làm gì?
A.
Lưu lần lượt các giá trị của các số trong Table Score
B.
Lưu thứ tự của số đang được so sánh đến
C.
Lưu giá trị của số đang được xét
D.
Không lưu gì cả
Đáp án đúng là: B
CÂU HỎI 9
Số lần lặp để tìm ra tổng các phần tử trong danh sách Table Score là bao nhiêu lần?
A.
Tương ứng với số lượng phần tử của danh sách
B.
Cố định 10 lần lặp
C.
Lặp liên tục không ngừng
D.
Lặp đến khi biến sum vượt quá 100
Đáp án đúng là: A
CÂU HỎI 10:
Chọn phương án KHÔNG chính xác: Khi nhấn chuột vào ⚑ thì điều gì sẽ xảy ra?
A.
Giá trị trung bình của danh sách được lưu vào biến avg
B.
Tổng các phần tử của danh sách được lưu vào biến sum
C.
Giá trị lớn nhất của danh sách được lưu vào biến index
D.
Số lượng phần tử trong danh sách Table Score không thay đổi
Đáp án đúng là: C
THỰC HÀNH
ĐỀ BÀI:
Thực hiện tìm kiếm ý tưởng cho dự án của em');
INSERT INTO homework_assignments (id, course_code, course_name, session_number, title, source_file, problem_text) VALUES ('GB-04', 'GB', 'Coding - Game Creator', 4, '', '[GB - Homework] Buổi 4.docx', 'BUỔI 4: Điều kiện tiến hóa, trở thành vua cá
Bộ môn: Game Maker
Năm môn: Game Maker - Basic
Độ tuổi học viên:
Thời lượng:  phút
TRẮC NGHIỆM
CÂU HỎI 1:
Trong gamemaker, tại object spawner, nếu muốn sau 3 giây thì bắt đầu sinh ra kẻ địch thì tại sự kiện create làm sao ?
A.
Đặt alarm[0] = 120
B.
Đặt alarm[0] = 150
C.
Đặt alarm[0] = 180
D.
Đặt alarm[0] = 300
Đáp án đúng là:
CÂU HỎI 2:
Trong bài học, biến số level dùng để làm gì?
A.
Cho biết điểm số của người chơi
B.
Cho biết level hiện tại của người chơi
C.
Không cho biết điều gì
D.
Cho biết phòng của người chơi
Đáp án đúng là:
CÂU HỎI 3:
Để khởi tạo biến mới trong gamemaker, ta sử dụng action (hành động) nào sau đây?
A.
B.
C.
D.
Đáp án đúng là:
CÂU HỎI 4:
Nhân vật hiện tại đang ở vị trí (x= 0, y= 0), biết room có chiều cao là 600, chiều dài là 1200, hỏi tốc độ và hướng đi của người chơi như thế nào để sau 5 giây, nhân vật ở vị trí góc phải trên cùng? (biết 1 giây chạy 60 khung hình)?
A.
Hướng xuống dưới, tốc độ là 2
B.
Hướng sang phải, tốc độ là 2
C.
Hướng lên xuống dưới, tốc độ là 4
D.
Hướng sang phải, tốc độ là 4
Đáp án đúng là:
CÂU HỎI 5:
Đâu là biến trong gamemaker?
A.
B.
C.
Không có đáp án đúng
D.
Cả A và B đều đúng
Đáp án đúng là:
CÂU HỎI 6:
Làm sao để biết nhân vật đang ở đâu trên room?
A.
Dựa vào hướng
B.
Dựa vào tọa độ
C.
Dựa vào khoảng cách tới các cạnh
D.
Không thể xác định
Đáp án đúng là:
CÂU HỎI 7:
Trong gamemaker, trường hợp else xảy ra khi nào?
A.
Khi trường hợp của if trước đó không xảy ra
B.
Luôn xảy ra
C.
Không thể xảy ra
D.
Không có đáp án đúng
Đáp án đúng là:
CÂU HỎI 8:
Nếu trời không mưa thì đi chơi, vậy hỏi khi nào chúng ta không đi chơi?
A.
Khi trời nắng
B.
Khi trời râm
C.
cả 2 đáp án A và B
D
Khi trời không mưa
Đáp án đúng là:
CÂU HỎI 9:
Trong gamemaker, làm sao để thực hiện một đoạn lệnh mong muốn khi có điều kiện trước đó?
A.
Viết code trong sự kiện step
B.
Viết code trong sự kiện alarm
C.
Sử dụng cấu trúc điều kiện if, else
D.
Sử dụng biến
Đáp án đúng là:
CÂU HỎI 10:
Trong gamemaker, Có thể vẽ ra màn hình bằng sự kiện gì?
A.
draw gui
B.
step
C.
alarm
D.
Tất cả đáp án trên
Đáp án đúng là:
THỰC HÀNH
Câu 1
Câu 2:
Mô tả
Nhiệm vụ
Các bước đề xuất
Trong gamemaker, hãy nối các ý nghĩa sau với sự kiện tương ứng?
Tiến hóa và ghi điểm trong trò chơi
Lập trình thêm kẻ thù 3
Ghi điểm khi ăn kẻ thù yếu hơn
ăn đủ điểm sẽ tiến hóa thành pokemon tiếp theo
Lập trình kẻ thù số 3
Lập trình tính điểm
Lập trình tiến hóa (độ khó cao - có link sản phẩm cuối cùng ở cuối trang)
Material (hình)
Material
Bài cũ (nếu cần)
Link
Link
HƯỚNG DẪN:
Link chơi thử: Link
Không nhất thiết theo hướng dẫn!!
Bài tập chỉ lập trình kẻ thù số 3, tuy nhiên học viên có thể lập trình thêm kẻ thù số 4 với cơ chế (kẻ thù số 4 không thể bị tiêu diệt bất kể level của player)
B1: Lập trình nhanh kẻ thù số 3
Thêm sprite (nhớ duplicate - mirror để tạo ảnh trái)
Lập trình object kẻ thù 3: khi tạo ra thì tự động di chuyển về phía ngược lại
Trong sự kiện create của obj_ene3_right (tự lập trình left)
Sử dụng obj_spawner để tạo kẻ thù 3
Khi alarm được gọi, tạo kẻ thù 3, các bạn xem lại cách tạo kẻ thù 1 để làm theo
Xử lý va chạm kẻ thù số 3
B2: Lập trình tính điểm
Lập trình tính điểm số
+ Chúng ta sử dụng cơ chế tiến hóa như sau:
+ Nếu điểm số >10, phá hủy obj_player_lv1, tạo obj_player_lv2
+ Nếu điểm số >30, phá hủy obj_player_lv2, tạo obj_player_lv3
Do đó khác với bài học trên  lớp, object obj_player sẽ bị phá hủy, nên không thể để obj_player giữ điểm số được (như vậy thì biến số này sẽ bị mất trong quá trình chơi), chúng ta sử dụng object khác để giữ điểm số
+ object tồn tại xuyên suốt phòng chơi, không bị mất đi: object obj_spawner
Tạo điểm số trong obj_spawner
Vẽ điểm số ra ngoài màn hình vơi sự kiện draw_gui
set color để vẽ màu chữ, tùy các bạn chọn màu
Lập trình ăn điểm:
+ ene1   ||  1 điểm
+ ene2  ||  2 điểm
+ ene3  ||  3 điểm
Lập trình với obj_player lv 1
va chạm ene2 và ene3 bị phá hủy, không cần sửa
B3: Lập trình tiến hóa
Tạo sprite player_lv2, player_lv3
Dublicate object player (copy), đặt tên lại là lv2, lv3 - với việc dublicate, object được tạo sẽ có toàn bộ sự kiện của object được dublicate.
Thay đổi sprite cho đúng với level trong sự kiện nhấn nút A, D
Trong sự kiện step của obj_player (lv1): trên mọi khung hình, nếu điểm (của spawner )số lớn hơn hoặc bằng 10, thì phá hủy nó đi, đồng thời tạo object obj_player_lv2
Chơi thử rồi làm tiếp nhé!
Tới đây khi chúng ta hủy obj_player, sẽ tự động nhảy sang phòng thua, nên chúng ta tạm thời tắt hành động nhảy sang phòng thua đi
Chúng ta không sử dụng sự kiện destroy này nữa, sẽ sử dụng một biến trong obj_spawner để hỏi chương trình là đang thắng hay thua, vào tất cả obj_player (lv1 lv2 lv3) và xóa sự kiện destroy đi
Vào obj_spawner, tạo biến mới để kiểm tra người chơi còn tồn tại không, đặt tên biến là gì cũng được (không dấu, không bắt đầu bằng số, không dấu cách)
Trong sự kiện step của obj_spawner, nếu tontai = thì nhảy sang phòng thua
Qua obj_player, nếu chạm phải kẻ thù 2, hoặc kẻ thù 3 thì đặt biến tontai = 0 là đã hoàn thành chức năng bị tiêu diệt
Tiếp tục lập trình cho player 2, nếu chạm thì tăng 2 điểm, đồng thời xóa obj_ene2 đi
Các bạn tự lập trình lvl 3 nhé
Sản phẩm tham khảo (có code) : Link');
INSERT INTO homework_assignments (id, course_code, course_name, session_number, title, source_file, problem_text) VALUES ('GB-08', 'GB', 'Coding - Game Creator', 8, '', '[GB - Homework] Buổi 8.docx', 'BUỔI 8: Vượt qua thử thách với thuật toán
Bộ môn: Game Maker
Năm môn: Game Maker - Basic
Độ tuổi học viên:
Thời lượng:  phút
TRẮC NGHIỆM
CÂU HỎI 1:
Trong bài học, timeline được sử dụng nhằm mục đích gì?
A.
Đặt thời gian để tạo kẻ địch
B.
Đặt thời gian để tạo hành động cho kẻ địch
C.
Đặt thời gian để tắt một alarm nào đó
D.
Không có đáp án đúng
Đáp án đúng là:
CÂU HỎI 2:
Khi bật loop trong hành động này thì chuyện gì xảy ra?
A.
Âm thanh không được chơi
B.
Âm thanh chơi một lần
C.
Âm thanh chơi liên tục
D.
Cả B và C đều đúng
Đáp án đúng là:
CÂU HỎI 3:
Sự kiện step được thực hiện khi nào?
A.
Trên khung hình đầu tiên khi nhân vật được tạo
B.
Trên khung hình cuối cùng khi nhân vật bị phá hủy
C.
Trên mọi khung hình nhân vật tồn tại
D.
Khi nhân vật đang di chuyển
Đáp án đúng là:
CÂU HỎI 4:
Cho biết ý nghĩa của câu lệnh sau
A.
Hướng tới obj player
B.
Hướng ngược với phía player
C.
Không thay đổi hướng
D.
A và B đều đúng phụ thuộc vào vị trí hiện tại của vật thể đang thực hiện hành động này
Đáp án đúng là:
CÂU HỎI 5:
Cho biết các code trong đây thực hiện khi nào?
A.
Khi phòng chơi kết thúc
B.
Xuyên suốt trong lúc phòng chơi đang chạy
C.
Chỉ khung hình đầu tiên khi phòng chơi bắt đầu
D.
Tất cả đều đúng
Đáp án đúng là:
CÂU HỎI 6:
Hướng hiện tại của player là 90, sau 2 giây thì hướng hình ảnh của nhân vật là bao nhiêu nếu sự kiện step của nhân vật như sau:
A.
210 độ
B.
-30 độ
C.
90 độ
D.
1 độ
Đáp án đúng là:
CÂU HỎI 7:
Hướng hiện tại của player là 90, sau 2 giây thì hướng hình ảnh của nhân vật là bao nhiêu nếu sự kiện step của nhân vật như sau:
A.
210 độ
B.
-30 độ
C.
90 độ
D.
1 độ
Đáp án đúng là:
CÂU HỎI 8:
Cho biết ý nghĩa câu lệnh sau
A.
Đặt biến obj_playerbien bằng 0
B.
Đặt biến bien của obj_player bằng 0
C.
Tăng biến obj_playerbien một lượng 0
D.
Tăng biến bien của obj_player một lượng 0
Đáp án đúng là:
CÂU HỎI 9:
Thuộc tính persistent đóng vai trò gì?
A.
Cho người dùng thấy được object
B.
Nếu va chạm, object sẽ rơi về vị trí trước đó
C.
Khi di chuyển giữa các phòng, object không bị mất đi
D.
Không có đáp án chính xác
Đáp án đúng là:
CÂU HỎI 10:
Giải thích câu lệnh sau?
A.
Nếu star bằng 3, tạo superstar và giảm star đi 3
B.
Nếu star lớn hơn hoặc bằng 3, tạo superstar và tăng star lên 3
C.
Nếu star bằng 3, tạo superstar và tăng star lên 3
D.
Nếu star lớn hơn hoặc bằng 3, tạo superstar và giảm star đi 3
Đáp án đúng là: D
THỰC HÀNH
Nhiệm vụ
Các bước đề xuất
Hoàn thành các phòng chơi
Có chế độ 1 người chơi, 2 người chơi
sáng tạo thêm các kẻ địch mới
Thêm phòng chơi
Material
Bài cũ (nếu cần)
Link
Link
HƯỚNG DẪN:
Link chơi thử: Link
Không nhất thiết theo hướng dẫn!!
B1: Thêm phòng chơi
Thêm các hình ảnh cần thiết
Tạo các phòng chơi cần thiết gồm:
phòng menu
phòng chọn chế độ chơi
phòng chơi chính (đã lập trình)
phòng kết thúc
Đưa background menu vào các phòng menu, choose, end, nhớ strech để kích thước ổn định hơn
Đặt các object nút bấm vào các phòng đúng chức năng
menu: nút start, exit
choose: play1, play2
end: reset, exit
Lập trình chức năng cho các nút, tuy nhiên chúng ta sẽ đưa object controller vào room menu (controller sẽ kiểm soát tiến độ toàn bộ game)
Nhớ bỏ object controller trong phòng Room1 (phòng chơi chính) nhé!
Lập trình chức năng các nút
tất cả các nút: đưa chuột vào thì phóng to, đưa chuột ra thì trở lại kích thước cũ
khi nhấn vào:
start: vào room choose
exit: thoát game
replay: restart game
play1, play2: thiết lập số lượng người chơi, sau đó nhảy vào phòng chơi chính
Điều chỉnh tọa độ vị trí cho toàn bộ nút bấm thành chính giữa
Lập trình khi đưa chuột vào và đưa chuột ra cho tất cả các nút
nút start
nút exit
nút replay
B2: Lập trình chế độ 2 người chơi
nút 1 hoặc 2 người chơi, để xem phòng chơi có bao nhiêu người chơi, chúng ta tạo biến để xem có bao nhiêu người chơi trong phòng
Trong object controller, tạo biến num_play (số người chơi) và khởi tạo là 1 (ít nhất có 2 người chơi)
nút
nút
đưa phòng menu làm phòng bắt đầu
Có thể chạy thử, tuy nhiên khi vào phòng chơi chính, lúc nào cũng sẽ có 2 máy bay. Đó là do chúng ta đặt 2 object máy bay vào phòng chơi.
256 1074
Vào phòng chính, xóa 2 may bay đi và lập trình controller tạo 2 máy bay
vào creation code của Room1 (sự kiện creation code là khung hình đầu tiên khi phòng chơi được bắt đầu, thực hiện các hành động bên trên)
nếu num_play = 1 thì tạo player 1 tại vị trí (704, 576)
nếu num_play = 2 thì tạo player1 tại vị trí (254,576), tạo player2 tại vị trí (1024,576)
chúng ta sẽ hỏi biến num_play của obj_controller, có 2 cách như sau
hoặc có thể ghi như sau : obj_controller.numplayer
Trường hợp num_play = 1
trường hợp num_play = 2
Tất cả đoạn code trong creation code trông như thế này
Lập trình thua: nếu cả 2 bị tiêu diệt sẽ thua
trong spawner, trên mỗi khung hình, nếu không tồn tại cả 2 thì chuyển sang phòng thua
Trong sự kiện step của spawner
B3: Lập trình thêm các kẻ địch
Các bạn tự sáng tạo theo sở thích
Lưu ý: Trong bài có lập trình thêm kẻ địch để tăng độ khó cho game, các bạn có thể sáng tạo thêm
SP hoàn thiện: Link');
INSERT INTO homework_assignments (id, course_code, course_name, session_number, title, source_file, problem_text) VALUES ('GB-03', 'GB', 'Coding - Game Creator', 3, '', '[GB - Homework] Buổi 3.docx', 'BUỔI 3: Điều kiện va chạm, cá lớn ăn cá bé
Bộ môn: Game Maker
Năm môn: Game Maker - Basic
Độ tuổi học viên:
Thời lượng:  phút
TRẮC NGHIỆM
CÂU HỎI 1:
Trong gamemaker, 1 giây có bao nhiêu khung hình được chạy?
A.
15
B.
30
C.
60
D.
120
Đáp án đúng là:
CÂU HỎI 2:
Cách nào sau đây khiến vật thể đi theo đường đã được vẽ trước?
A.
Path
B.
speed và direction
C.
đưa vật thể vào room
D.
không có cách nào
Đáp án đúng là:
CÂU HỎI 3:
Khi áp dụng path cho vật thể, nếu muốn vật thể được tạo từ bất kỳ đâu cũng phải đi chính xác path để vẽ thì làm thế nào?
A.
không cần làm gì, vật tự đi chính xác theo path đã vẽ
B.
tắt thuộc tính absolute đi (absolute = false)
C.
bật thuộc tính absolute lên (absolute = true)
D.
đặt speed của path = 1
Đáp án đúng là:
CÂU HỎI 4:
Sau khi đi hết đoạn đường path đã vẽ, nếu muốn vật đi ngược lại thì đặt path_action như thế nào?
A.
path_action_stop
B.
path_action_reverse
C.
path_action_loop
D.
path_action_restart
Đáp án đúng là:
CÂU HỎI 5:
Nút start ở bài học, Ở sự kiện mouse enter, nút start sẽ như thế nào nếu có action sau?
A.
Không có gì khác biệt
B.
Nút start sẽ nhỏ đi
C.
Nút start sẽ to ra
D.
Nút start sẽ biến mất
Đáp án đúng là:
CÂU HỎI 6:
Biết chiều dài của phòng là 1000, chiều cao là 500, hỏi vị trí góc trái dưới cùng có tọa độ là bao nhiêu?
A.
x = 1000, y = 0
B.
x = 1000, y = 500
C.
x = 0, y = 0
D.
x = 0, y = 500
Đáp án đúng là:
CÂU HỎI 7:
Trong vật thể player, sự kiện collision với obj_fish1 xảy ra khi nào?
A.
Khi 2 vật thể cách nhau 1 px
B.
Khi 2 vật thể đụng nhau
C.
Khi khung ảnh tiếp theo sẽ đụng obj_fish
D.
Sau khi khung ảnh vừa rồi đụng obj_fish
Đáp án đúng là:
CÂU HỎI 8:
Hành động dưới đây là gì?
A.
Trở về room 1
B.
Đi đến room 1
C.
Thoát khỏi room 1
D
A và B đều đúng
Đáp án đúng là:
CÂU HỎI 9:
Sự kiện mouse left down xảy ra khi nào?
A.
Khi nhấn chuột phải vào object
B.
Khi đưa chuột vào object
C.
Khi đưa chuột ra khỏi object
D.
Khi nhấn chuột trái vào object
Đáp án đúng là:
CÂU HỎI 10:
Điều chỉnh x,y để tạo obj_jellyfish ngẫu nhiên từ bên dưới bơi lên trên, biết chiều dài phòng là 1000, chiều cao là 500?
A.
x = 0; y = ngẫu nhiên từ (0, 500)
B.
x = 0; y = ngẫu nhiên từ (0, 1000)
C.
x = ngẫu nhiên từ (0, 1000); y = 500
D.
x = ngẫu nhiên từ (0, 1000); y = 0
Đáp án đúng là:
THỰC HÀNH
Mô Tả
Nhiệm vụ
Các bước đề xuất
Kẻ thù có cách di chuyển khác biệt, kẻ mạnh săn kẻ yếu hơn!
Kẻ dịch di chuyển theo path đã vẽ sẵn
xử lý khi va chạm với các kẻ địch cụ thể
Tạo các phòng chơi menu, end
Lập trình kẻ thù số 2 đi theo path
dùng spawner để tạo kẻ địch số 2
Xử lý va chạm kẻ địch
Tạo phòng chơi và xử lý chuyển màn chơi
Material (hình)
Bài tuần trước (nếu cần)
Link
Link
Hướng dẫn
Link chơi thử: Link
Không nhất thiết theo hướng dẫn!!
B1: Lập trình kẻ thù
Thêm sprite kẻ thù số 2 (vẫn là ảnh gif)
Tạo path và vẽ đường di chuyển, vì hình ảnh đang quay sang phải, nên ta sẽ vẽ đường đi từ trái sang phải
Vào room, chọn layer path và chọn path p_ene2
Vẽ path theo mong muốn, nhưng sẽ vẽ từ trái sang phải
Gắn path vào sự kiện create của kẻ địch (sau khi đã tạo object kẻ địch)
Lưu ý: sẽ không tích vào ô absolute của path để di chuyển tùy thuộc vào vị trí tạo kẻ địch (sau khi chạy thử thì tích vào, xem thử khác nhau chỗ nào)
Đặt object ene_2 vào phòng chơi và chạy thử (nhớ đặt vào lớp Instance, không đặt vào lớp path)
Có thể chọn smooth curve để đường di chuyển mềm mại hơn
B2: Dùng spawner để tạo nhiều kẻ địch ene2
Vẫn object spawner cũ, tạo thêm alarm1 để kiểm soát việc tạo ene2
Đi kiểm tra các vị trí có thể tạo kẻ thù số 2 (vị trí x và y)
Vị trí X sẽ giao động từ -273 đến -59 (hoặc các bạn để là 0 cũng được)
Vị trí y sẽ giao động từ 552 đến 672(hoặc các bạn để là 0 cũng được)
Khi alarm1 của obj_spawner được gọi, tạo 3 obj_ene2 tại vị trí
+ x = random_range(-273, -59)
+ y = random_range (552, 672)
Đặt lại alarm1 để tiếp tục tạo kẻ thù
B3: Xử lý va chạm
Object player xử lý va chạm với ene1, ene2 như sau
+ Nếu player chạm ene1: ene1 biến mất
+ Nếu player chạm ene2: người chơi biến mất
Sau đó chơi thử
B4: Tạo các phòng chơi
Tạo sprite menu, nút play, restart
Tạo thêm 2 object start và restart
Đặt các nút vào phòng và lập trình
Lập trình nút start
Nút restart thì chỉ khác ở sự kiện left down
Để phóng to từ chính giữa, các bạn có thể điều chỉnh tọa độ gốc sprite của vật
Lập trình cho người chơi: khi bị tiêu diệt sẽ nhảy sang phòng thua
Chỉnh lại thứ tự phòng chơi
Chúc các bạn thành công!!
Có thể tự vẽ path theo sở thích, có thể làm thêm kẻ địch chạy từ phải sang trái
Có thể điều chỉnh lại vị trí tạo kẻ địch ene2 theo con số tự tìm được
Bài kế tiếp:  Điều kiện tiến hóa pokemon, càng lên cấp cao, càng ăn được quái vật lớn hơn
Kiến thức mới: Biến số, biến global, cấu trúc điều kiện nếu thì, nếu không thì
Sự kiện mới:  Các câu lệnh if - else
Hành động mới: Các câu lệnh if - else');
INSERT INTO homework_assignments (id, course_code, course_name, session_number, title, source_file, problem_text) VALUES ('GB-01', 'GB', 'Coding - Game Creator', 1, '', '[GB - Homework] Buổi 1.docx', 'BUỔI 1: Sức mạnh công cụ Gamemaker 2.0
Bộ môn: Game Maker
Năm môn: Game Maker - Basic
Độ tuổi học viên:
Thời lượng:  phút
TRẮC NGHIỆM
CÂU HỎI 1:
Gamemaker 2.0 là gì?
A.
Phần mềm lập trình game
B.
Trình duyệt web
C.
Một Tựa Game
D.
Người làm game
Đáp án đúng là:
CÂU HỎI 2:
Hình ảnh trong gamemaker là gì?
A.
Action
B.
Event
C.
Object
D.
Sprite
Đáp án đúng là:
CÂU HỎI 3:
Khái niệm nào sau đây đại diện cho vật thể tồn tại trong gamemaker?
A.
Action
B.
Event
C.
Object
D.
Sprite
Đáp án đúng là:
CÂU HỎI 4:
Trong gamemaker, đâu không phải là sự kiện của một object?
A.
Nhấn phím A
B.
Nhấn mũi tên sang trái
C.
Đặt tốc độ là 5
D.
Thả phím W
Đáp án đúng là:
CÂU HỎI 5:
Khái niệm hành động (action) trong gamemaker, đâu là mệnh đề không đúng?
A.
Hành động bắt buộc phải đi theo một sự kiện nào đó!
B.
Có thể tồn tại nhiều hành động trong một sự kiện bất kì!
C.
Có thể tồn tại các hành động giống nhau trong một sự kiện
D.
Hành động có thể tồn tại độc lập, không phụ thuộc vào sự kiện kèm theo
Đáp án đúng là:
CÂU HỎI 6:
Làm sao để đưa hình ảnh vào sprite
A.
Edit image -> import strip image
B.
Edit image -> image -> import image(s)
C.
Edit image -> image -> imports strip image
D.
Edit image -> image -> mirror
Đáp án đúng là:
CÂU HỎI 7:
Làm sao để lật các ảnh hướng từ phải sang trái, hoặc ngược lại?
A.
Edit image -> image -> flip
B.
Edit image -> image -> import image (s)
C.
Edit image -> image -> mirror
D.
Edit image -> image -> Reverse Frames
Đáp án đúng là:
CÂU HỎI 8:
Để lập trình nhân vật di chuyển sang trái và có tốc độ là 5, các tổ hợp khối lệnh nào sau đây là đúng?
A.
B.
C.
D
Đáp án đúng là:
CÂU HỎI 9:
Câu lệnh đặt hình ảnh là gì?
A.
Set speed
B.
Set sprite
C.
Get speed
D.
get sprite
Đáp án đúng là:
CÂU HỎI 10:
Sự kiện keyDown xảy ra khi nào?
A.
Khi người dùng bấm chuột
B.
Khi người dùng thả phím
C.
Khi người dùng nhấn phím
D.
Khi nhân vật di chuyển
Đáp án đúng là:
THỰC HÀNH
Mô Tả
Nhiệm vụ
Các bước đề xuất
Chúng ta là pokemon, trong quá trình chinh phục các thử thách để tiến hóa thành phiên bản mạnh nhất
Nhấn WASD để di chuyển
+ Thêm background
+ Thêm sprite người chơi (có sử dụng gif, xem thêm B2 hướng dẫn)
+ Điều khiển người chơi di chuyển
Material
Link
HƯỚNG DẪN:
Link chơi thử: Link
Không nhất thiết theo hướng dẫn!!
B1: Background
Thêm sprite background
Thêm sprite background vào Room
B2: Sprite người chơi
Thêm sprite người chơi
Lưu ý vì tài nguyên là ảnh gif, phải kéo tay vào
Khi vào editimage, các bạn sẽ tự động thấy các hình ảnh đã được dàn sẵn
B3: Lập trình người chơi
Tạo object player
Khi nhấn phím D, đi sang phải bằng cách set speed = 5, direction sang phải, đồng thời đổi hình ảnh sprite right
Tương tự với phím A
Phím W, S thì không cần đổi sprite, chỉ cần tốc độ và hướng
Khi thả phím WASD, đặt Tốc độ = 0 để dừng lại
Đưa object vào room và chạy thử
Chúc các bạn thành công!!
Không nhất thiết phải là phím WASD
Bài kế tiếp:  Lập trình kẻ thù xuất hiện và di chuyển từ hai bên, đặt thời gian tạo kẻ địch liên tục
Kiến thức mới: tọa độ vị trí, khung hình/ giây (fps), tạo số ngẫu nhiên
Sự kiện mới: khi alarm được gọi
Hành động mới: Đặt alarm sau ... giây thì reo, tạo vật thể');
INSERT INTO homework_assignments (id, course_code, course_name, session_number, title, source_file, problem_text) VALUES ('GB-02', 'GB', 'Coding - Game Creator', 2, '', '[GB - Homework] Buổi 2.docx', 'BUỔI 2: Xây dựng logic game với Alarm
Bộ môn: Game Maker
Năm môn: Game Maker - Basic
Độ tuổi học viên:
Thời lượng:  phút
TRẮC NGHIỆM
CÂU HỎI 1:
Chúng ta dựa vào đâu để biết vật thể đang nằm ở vị trí nào trên room?
A.
Dựa vào sprite
B.
Dựa vào hướng của vật
C.
Dựa vào tọa độ oxy
D.
Không có cách xác định, chỉ có thể đặt vật thể vào room
Đáp án đúng là:
CÂU HỎI 2:
Trong gamemaker, 2 giây sẽ có bao nhiêu khung hình được chạy?
A.
15
B.
30
C.
60
D.
120
Đáp án đúng là:
CÂU HỎI 3:
Gốc tọa độ của phòng (x = 0, y = 0 ) nằm ở đâu?
A.
góc trái dưới
B.
góc trái trên
C.
góc phải trên
D.
chính giữa room
Đáp án đúng là:
CÂU HỎI 4:
Trong gamemaker, room hiện tại có chiều cao là 1000, chiều dài là 1400, hỏi vị trí chính giữa màn hình có tọa độ bao nhiêu?
A.
x= 0; y = 0
B.
x = 700; y = 500
C.
x = 500; y = 500
D.
x = 500; y= 700
Đáp án đúng là:
CÂU HỎI 5:
Trong gamemaker, room hiện tại có chiều cao là 1000, chiều dài là 1400, hỏi vị trí góc phải dưới cùng của phòng có tọa độ bao nhiêu?
A.
x = 0; y = 1400
B.
x = 1000; y = 1400
C.
x = 0; y = 0
D.
x = 1000; y = 1400
Đáp án đúng là:
CÂU HỎI 6:
Trong bài làm trên lớp, object spawner dùng để tạo các đối tượng cá, nếu muốn sau 1 giây thì cá mới được sinh ra thì làm sao?
A.
trong sự kiện create -> đặt alarm[0] là 120 step
B.
trong sự kiện khi alarm[0] được gọi -> đặt alarm[0] là 60 step
C.
trong sự kiện create -> đặt alarm[0] là 60 step
D.
trong sự kiện khi alarm[0] được gọi -> đặt alarm[0] là 120 step
Đáp án đúng là:
CÂU HỎI 7:
Làm sao để tạo một số ngẫu nhiên từ 10 đến 50?
A.
random(10,50)
B.
irandom(10,50)
C.
random_choose(10,50)
D.
random_range(10,50)
Đáp án đúng là:
CÂU HỎI 8:
Điều chỉnh x,y để tạo obj_fish_left ngẫu nhiên từ bên phải bơi sang trái, biết chiều dài phòng là 1366, chiều cao là 768?
A.
x = 0; y = ngẫu nhiên từ (0, 768)
B.
x = ngẫu nhiên từ (0, 1366); y = 0
C.
x = ngẫu nhiên từ (0, 1366); y = 768
D
x = 1366; y = ngẫu nhiên từ (0, 768)
Đáp án đúng là:
CÂU HỎI 9:
Điều chỉnh x,y để tạo obj_fish_left ngẫu nhiên từ bên trái bơi sang phải, biết chiều dài phòng là 1000, chiều cao là 500?
A.
x = 0; y = ngẫu nhiên từ (0, 500)
B.
x = 0; y = ngẫu nhiên từ (500,1000)
C.
x = 1000; y = ngẫu nhiên từ (0, 500)
D.
x = 1000; y = ngẫu nhiên từ (500,1000)
Đáp án đúng là:
CÂU HỎI 10:
Điều chỉnh x,y để tạo obj_jellyfish ngẫu nhiên từ bên dưới bơi lên trên, biết chiều dài phòng là 1000, chiều cao là 500?
A.
x = 0; y = ngẫu nhiên từ (0, 500)
B.
x = 0; y = ngẫu nhiên từ (0, 1000)
C.
x = ngẫu nhiên từ (0, 1000); y = 500
D.
x = ngẫu nhiên từ (0, 1000); y = 0
Đáp án đúng là:
THỰC HÀNH
Mô Tả
Nhiệm vụ
Các bước đề xuất
Trong quá trình phát triển, chúng ta thêm kẻ thù để tăng độ thú vị cho trò chơi
Lập trình kẻ địch, tạo kẻ địch xuất hiện từ 2 phía màn hình
+ Thêm ảnh kẻ địch (trái phải)
+ Lập trình cho kẻ địch di chuyển khi được tạo ra
+ Tạo object spawner, dùng spawner để tạo ra kẻ địch tại các vị trí ngẫu nhiên
Material (hình)
Bài tuần trước (nếu cần)
Link
Link
HƯỚNG DẪN:
Link chơi thử: Link
Không nhất thiết theo hướng dẫn!!
B1: Thêm sprite kẻ thù với mirror
Thêm ảnh right như bình thường (vẫn là ảnh gif nên phải kéo từ file vào!)
Tạo sprite ene1_left với mirror: duplicate sprite right, sau đó mirror ảnh đó, nhớ đặt tên là left
Vào edit image, chọn Mirror -> all frames
B2: Lập trình object_ene1
Tạo 2 object ene1 left và right, sau đó lập trình di chuyểnặt
Đặt 2 object vào room để chạy thử
B3: Lập trình object_spawn để tạo kẻ địch
Tạo object spawner, đặt thời gian sau 30 step (nửa giây) thì bắt đầu tạo kẻ địch
Khi báo thức reo
+ Tạo obj_ene1_left:  x = 1366, y = ngẫu nhiên từ (100, 700)
+ Tạo obj_ene1_right: x = 0,       y = ngẫu nhiên từ (100, 700)
+ Đặt thời gian sau 2 giây thì tiếp tục gọi alarm
+ Tạo số ngẫu nhiên: random_range(100,700)
Đưa object obj_spawner vào room và chạy thử, nhớ xóa các object kẻ địch cũ
Chúc các bạn thành công!!
Có thể tự điều chỉnh thời gian theo ý thích bản thân
Bài kế tiếp:  Cách di chuyển mới: di chuyển theo đường đi có sẵn, chuyển động giữa các phòng chơi (phòng bắt đầu, phòng chơi, phòng kết thúc)
Kiến thức mới: Room, button
Sự kiện mới:  Va chạm, khi đưa chuột ra, vào vật thể, khi nhấn chuột vào vật thể
Hành động mới: Di chuyển tới phòng khác');
INSERT INTO homework_assignments (id, course_code, course_name, session_number, title, source_file, problem_text) VALUES ('GB-06', 'GB', 'Coding - Game Creator', 6, '', '[GB - Homework] Buổi 6.docx', 'BUỔI 6: Làm chủ bầu trời với Animation
Bộ môn: Game Maker
Năm môn: Game Maker - Basic
Độ tuổi học viên:
Thời lượng:  phút
TRẮC NGHIỆM
CÂU HỎI 1:
Trong gamemaker, tọa độ hướng 90 là hướng nào?
A.
lên trên
B.
bên trái
C.
bên phải
D.
xuống dưới
Đáp án đúng là:
CÂU HỎI 2:
Trong gamemaker, tọa độ hướng 180 là hướng nào?
A.
lên trên
B.
bên trái
C.
bên phải
D.
xuống dưới
Đáp án đúng là:
CÂU HỎI 3:
Trong gamemaker, tọa độ hướng 0 là hướng nào?
A.
lên trên
B.
bên trái
C.
bên phải
D.
xuống dưới
Đáp án đúng là:
CÂU HỎI 4:
Làm sao để thêm ảnh và cắt ảnh trong gamemaker?
A.
import image(s)
B.
cắt ảnh bên ngoài, sau đó thêm vào với import image(s)
C.
import strip image
D.
B và C đều đúng
Đáp án đúng là:
CÂU HỎI 5:
Trong bài học, timeline được sử dụng để làm gì?
A.
Sinh ra kẻ thù
B.
Tạo ra đạn
C.
Quyết định hành động của kẻ thù tại các thời điểm đặt sẵn
D.
Không có đáp án đúng
Đáp án đúng là:
CÂU HỎI 6:
Tọa độ điểm của vật mặc định nằm ở đâu?
A.
Bên trái góc trên
B.
Bên trái góc dưới
C.
Chính giữa ảnh
D.
Bên phải góc trên
Đáp án đúng là:
CÂU HỎI 7:
Sự kiện outside room thực hiện các hành động bên trong khi nào?
A.
Nếu tại khung hình đó, nhân vật đang ở trong màn chơi
B.
Nếu tại khung hình đó, nhân vật rời khỏi màn chơi
C.
Nếu tại khung hình đó, nhân vật đụng cạnh trò chơi
D.
Nếu tại khung hình tiếp theo, nhân vật sẽ rời khỏi màn chơi
Đáp án đúng là:
CÂU HỎI 8:
Cho biết góc độ hình ảnh của vật sau 2 giây sẽ là bao nhiêu, biết góc độ hình ảnh lúc đầu là 0 độ?
A.
0 độ
B.
60 độ
C.
120 độ
D
1 độ
Đáp án đúng là:
CÂU HỎI 9:
Trong gamemaker, sự kiện step có nghĩa là gì?
A.
trên mọi khung hình, làm gì đó
B.
Nếu nhân vật đang di chuyển, làm gì đó
C.
Nếu tại khung hình đó, nhân vật đang di chuyển
D.
Nếu đó là khung hình đầu tiên của nhân vật
Đáp án đúng là:
CÂU HỎI 10:
Chiều dài phòng là 1000, chiều cao là 500, vật đang ở chính giữa màn hình, với sự kiện sau thì sau 2 giây, vị trí của vật là bao nhiêu?
A.
x = 240, y = 500
B.
x = 760, y = 500
C.
x = 240, y = 250
D.
x = 260, y = 250
Đáp án đúng là:
THỰC HÀNH
Đề bài
Câu 1
Câu 2
Nhiệm vụ
Các bước đề xuất
Em hãy nêu cách sử dụng timeline?
Background di chuyển (parrallax)
Nhân vật di chuyển với phím WASD, bắn khi nhấn space
Kẻ địch di chuyển với timeline
kẻ địch bắn đạn
Thêm background, thêm hiệu ứng di chuyển cho background
lập trình di chuyển và bắn đạn cho nhân vật chính
lập trình cho kẻ địch
Material
Link
HƯỚNG DẪN
Link
Không nhất thiết theo hướng dẫn!!
B1: Thêm background
Thêm background, chúng ta sẽ làm thêm cách hành động sau
+ Horizontal Tile: lặp lại theo chiều ngang (vì hình gốc không đủ chiều dài)
+ Vertical Tile: lặp lại theo chiều dọc (để phụ cho hình ảnh chuyển động từ trên xuống)
+ speed y = 3: background di chuyển theo chiều dọc (y)
B2: Lập trình nhân vật chính
Thêm ảnh player 1
Lập trình WASD cho nhân vật chính: như bài trước, phần này các bạn tự làm nhéưa
Đưa object player1 vào phòng chơi và chạy thử
Thêm sprite và object đạn vào trò chơi
khi đạn được tạo ra: chạy lên trên với tốc độ là 18
Khi người chơi nhấn space, tạo đạn ở vị trí người chơi
Chạy thử thì sẽ thấy đạn tạo ở bị lệch sang trái, chúng ta chỉnh lại tọa độ điểm hình ảnh để có hình ảnh đúng hơn
Đã xong hình ảnh, chúng ta thêm phần nếu đạn ra ngoài phòng chơi thì hủy, để giải phóng bộ nhớ cho máy tính!
B3: Lập trình kẻ thù
Thêm sprite và object kẻ thù
Thêm sprite và object đạn kẻ địch
Lập trình timeline cho kẻ thù như sau:
+ tại khung hình 180: tạo đạn
+ tại khung hình 360: phóng tới người chơi
+ tại khung hình 440: phá hủy bản thân để tiết kiệm tài nguyên cho máy
Có thể sử dụng alarm, tuy nhiên bài này chúng ta sẽ sử dụng timeline để làm quen
Tạo timeline tl_ene1
Tuy nhiên có trường hợp người chơi đã bị tiêu diệt, lúc đó gamemaker sẽ báo lỗi là không tìm thấy obj_player. vì thế ta có thể thêm điều kiện: nêu player có tồn tại thì mới hướng tới người chơi
Tại 440: phá hủy bản thân
Vào object ene1, gắn timeline vào khi vừa tạo object obj_ene1
Chỗ đạn tạo ra bị lệch , chúng ta có thể điều chỉnh lại tọa độ hình ảnh
Khi đạn tạo ra chưa dí theo người chơi, chúng ta có thể lập trình đạn của nhân vật
Ra khỏi phòng thì xóa đạn luôn
Có thể chạy thử
Lập trình va chạm người chơi: khi người chơi va chạm đạn kẻ địch hoặc kẻ địch thì bị phá hủy
Vùng va chạm: là vùng xác định khi nào thì đang va chạm, chúng ta có thể chỉnh vùng va chạm cho các hình ảnh
Chuyển sang chế độ manual và tự chỉnh lại
Lập trình spawner để tạo quái vật
ưa
Đưa spawner vào phòng chơi và chạy thử
Bài kế tiếp: 2 người chơi, gia tăng lối chơi với các kỹ năng
Kiến thức mới: ôn tập
Sự kiện mới:  ôn tập
Hành động mới: phóng to thu nhỏ hình ảnh');
INSERT INTO homework_assignments (id, course_code, course_name, session_number, title, source_file, problem_text) VALUES ('GB-07', 'GB', 'Coding - Game Creator', 7, '', '[GB - Homework] Buổi 7.docx', 'BUỔI 7: Phân chia màn chơi, sải cánh cùng đồng đội
Bộ môn: Game Maker
Năm môn: Game Maker - Basic
Độ tuổi học viên:
Thời lượng:  phút
TRẮC NGHIỆM
CÂU HỎI 1:
Trong gamemaker, làm sao để nhân vật đi theo đường đã vẽ sẵn?
A.
Sử dụng speed và direction
B.
Sử dụng path
C.
Sử dụng timeline
D.
Sử dụng alarm
Đáp án đúng là:
CÂU HỎI 2:
Khi sử dụng path, nhận định nào sau đây là sai?
A.
Khi không tích vào ô absolute, nhân vật sẽ di chuyển tương đối theo path đã vẽ, vị trí bắt đầu có ảnh hưởng đến cách nhân vật di chuyển
B.
Khi tích vào ô absolute, nhân vật sẽ di chuyển tuyệt đối theo path đã vẽ, vị trí bắt đầu không ảnh hưởng đến cách nhân vật di chuyển
C.
Khi tích vào ô absolute, nhân vật sẽ di chuyển tương đối theo path đã vẽ, vị trí bắt đầu có ảnh hưởng đến cách nhân vật di chuyển
D.
Không có nhận định sai
Đáp án đúng là:
CÂU HỎI 3:
Đặt alarm bằng mấy để có thể hủy không gọi nữa?
A.
đặt alarm bằng 1
B.
đặt alarm bằng 30
C.
đặt alarm bằng 0
D.
chỉ có thể hủy object tạo alarm đó
Đáp án đúng là:
CÂU HỎI 4:
Làm sao để vật to gấp 2 theo chiều ngang
A.
B.
C.
D.
cả a và b đều đúng
Đáp án đúng là:
CÂU HỎI 5:
Cho biết ý nghĩa của câu lệnh sau?
A.
tăng biến star một lượng 1
B.
đặt biến star bằng -1
C.
giảm biến star một lượng 1
D.
không tác động gì đến biến star
Đáp án đúng là:
CÂU HỎI 6:
Hướng 90 độ trong gamemaker hướng về phía nào?
A.
Lên trên
B.
Xuống dưới
C.
Sang trái
D.
Sang phải
Đáp án đúng là:
CÂU HỎI 7:
Cho biết hướng 45 độ sẽ chỉ theo hướng nào sau đây?
A.
B.
C.
D.
Đáp án đúng là:
CÂU HỎI 8:
cho biết trong 2 giây, nhân vật sẽ như thế nào?
A.
Liên tục to ra
B.
Liên tục nhỏ lại
C.
Nhỏ lại ngay lập tức và giữ nguyên trạng thái đó
D
To lên ngay lập tức và giữ nguyên trạng thái đó
Đáp án đúng là:
CÂU HỎI 9:
Trong gamemaker, sự kiện step có nghĩa là gì?
A.
trên mọi khung hình, làm gì đó
B.
Nếu nhân vật đang di chuyển, làm gì đó
C.
Nếu tại khung hình đó, nhân vật đang di chuyển
D.
Nếu đó là khung hình đầu tiên của nhân vật
Đáp án đúng là:
CÂU HỎI 10:
Chiều dài phòng là 1200, chiều cao là 600, vật đang ở chính giữa màn hình, với sự kiện sau thì sau 1 giây, vị trí của vật là bao nhiêu?
A.
x = 600, y = 0
B.
x = 600, y = 300
C.
x = 300, y = 120
D.
x = 600, y = 480
Đáp án đúng là:
THỰC HÀNH
Đề bài
Nhiệm vụ
Các bước đề xuất
Lập trình thêm người chơi thứ 2
Sáng tạo lối chơi
Lập trình di chuyển và bắn đạn cho người chơi thứ hai
sáng tạo lối chơi cho riêng bạn
Material
Bài cũ (nếu cần)
Link
Link
HƯỚNG DẪN:
Link chơi thử: Link
Không nhất thiết theo hướng dẫn!!
B1: Tạo thêm người chơi 2
Tạo thêm người chơi thứ 2, di chuyển bằng các phím mũi tên, bắn bằng phím enter (tùy các bạn). các bạn tự lập trình phần này!
Với object player2, các bạn có thể dublicate từ object player1
B2: Sáng tạo lối chơi (băng)
Khi băng tồn tại, khiến tốc độ đạn là 0 (đứng yên). khi băng bị hủy, phá hủy đồng thời các đạn của kẻ địch
Mỗi 10s sẽ có một quả băng
Đầu tiên ta thêm sprite và hình ảnh băng
Chúng ta sẽ điều khiển tiến độ game với object controller, obj_controller cũng sẽ quyết định xem chúng ta đang có bao nhiêu băng
Tạo object controller, trong sự kiện create, khởi tạo biến ice = 1 (mới vào game cho 1 băng)
Đặt object controller vào room, như đã mô tả, sau mỗi 10s thì sẽ cho người chơi thêm 1 quả cầu, vậy tạo thêm sự kiện alarm, khi alarm được gọi thì tăng ice lên 1 đơn vị, sau đó đặt lại alarm
Các bạn để ý, chúng ta có sự kiện khi alarm được gọi, tuy nhiên chúng ta chưa đặt báo thức tại bất cứ chỗ nào. Câu hỏi là chúng ta sẽ đặt báo thức khi nào?
Có thể đặt báo thức tại sự kiện create của obj_controller, tuy nhiên bài sau, controller sẽ tồn tại ở phòng khác, nhưng băng chỉ nên xuất hiện ở phòng chơi chính thôi, do đó chúng ta nên đặt báo thức của controller ở sự kiện create của player sẽ tốt hơn.
Từ controller, có thể vẽ biến ice, và alarm 0 ở sự kiện draw_gui để xem có đúng không
Test thử nó sẽ ra thế này, cứ sau 10s thì ice sẽ tăng lên
Khi nhấn M, tạo ra object ice tại vị trí (512,192)
trong controller, lập trình như sau:
Chạy thử và nhấn M, đã có quả cầu, tuy nhiên quả cầu chưa có chức năng gì!
Chúng ta lập trình quả cầu băng chức năng: khi tồn tại, khiến tốc độ đạn kẻ địch dừng lại, sau 4s quả cầu bị phá hủy, đồng thời phá hủy toàn bộ đạn của kẻ địch
Khi được tạo ra sẽ đặt alarm là 240 (4s)
Có thể chạy thử: các bạn có thể thử sáng tạo, đóng băng luôn kẻ địch, sau khi quả cầu biến mất thì kẻ thù tiếp tục di chuyển
Các bạn tự lập trình va chạm giữa đạn với kẻ địch để tiêu diệt kẻ địch!
Chúc các bạn thành công!
Bài kế tiếp: Thêm phòng chơi
Kiến thức mới: ôn tập
Sự kiện mới:  creation code của room
Hành động mới: phóng to thu nhỏ hình ảnh');
INSERT INTO homework_assignments (id, course_code, course_name, session_number, title, source_file, problem_text) VALUES ('GA-08', 'GA', 'Coding - Game Creator', 8, '', '[GA - Homework] Buổi 8.docx', 'BUỔI 8: Hoàn thành game Dangerouse Maze
Bộ môn: Game Maker
Năm môn: Game Maker - Advanced
Độ tuổi học viên:
Thời lượng:  phút
TRẮC NGHIỆM
CÂU HỎI 1:
Bật một âm thanh trong gamemaker sử dụng hàm nào?
A.
audio_play_sound()
B.
audio_sound_play()
C.
sound_audio_play()
D.
play_audio_sound()
Đáp án đúng là: A
CÂU HỎI 2:
Mảng khác biến ở chỗ nào?
A.
Mảng lưu được 1 giá trị, biến lưu được nhiều giá trị
B.
Như nhau
C.
Biến có thể nhận được một hoặc nhiều giá trị, mảng bắt buộc phải nhận nhiều giá trị
D.
Biến lưu được 1 giá trị, Mảng lưu được nhiều giá trị
Đáp án đúng là: D
CÂU HỎI 3:
Vị trí đầu tiên của mảng (index) sẽ mang giá trị bao nhiêu?
A.
0
B.
1
C.
-1
D.
2
Đáp án đúng là: A
CÂU HỎI 4:
Hàm dùng để chuyển đến một màn cụ thể là?
A.
room_goto()
B.
goto_room()
C.
room_next()
D.
room_end()
Đáp án đúng là: A
CÂU HỎI 5:
Hàm tắt âm thanh trong gamemaker
A.
audio_sound_play()
B.
audio_play_sound()
C.
audio_all_stop()
D.
audio_stop_all()
Đáp án đúng là: D
CÂU HỎI 6:
Lệnh gán (đặt) giá trị trong gamemaker là gì?
Ví dụ: đặt biến diem là 1
A.
diem == 1
B.
diem : 1
C.
diem = 1
D.
1 = diem
Đáp án đúng là: C
CÂU HỎI 7:
Lệnh so sánh có bằng trong gamemaker là gì?
Ví dụ: hỏi biến diem có bằng 10 hay không?
A.
if diem > 1
B.
if diem == 1
C.
if diem = 1
D.
Cả B và C
Đáp án đúng là: B C D
CÂU HỎI 8:
Ý nghĩa của hàm random_range(1,10) trong gamemaker?
A.
Tạo một số có giá trị ngẫu nhiên từ 1 tới 10
B.
Tạo một số có giá trị ngẫu nhiên từ 2 tới 9
C.
Tạo số 1.10
D
Tạo số ngẫu nhiên khác giá trị từ 1 tới 10
Đáp án đúng là: A
CÂU HỎI 9:
Biết index hiện tại là 1, sau khi chạy câu lệnh sau thì index có giá trị là?
A.
0
B.
1
C.
2
D.
3
Đáp án đúng là: B
CÂU HỎI 10:
Biết index hiện tại là 2, sau khi chạy câu lệnh sau thì index có giá trị là?
A.
0
B.
1
C.
2
D.
3
Đáp án đúng là: A
THỰC HÀNH
Đề bài
Mô tả: Game Finding way out: tiếp tục với game mê cung lần trước
Link chơi thử: Link
Yêu cầu:
+ Lập trình bẫy
+ Khi va chạm bẫy, nếu là trạng thái hoạt động thì về trạng thái không hoạt động ngay lập tức
Gợi ý:
Lập trình bẫy có 2 trạng thái (active và inactive), đặt alarm để chuyển trạng thái của bẫy. Khi va chạm bẫy, xét index của bẫy để xét có chạm bẫy hay không.
Lập trình chuyển đổi giữa các room.
Material
Material');
INSERT INTO homework_assignments (id, course_code, course_name, session_number, title, source_file, problem_text) VALUES ('GA-02', 'GA', 'Coding - Game Creator', 2, '', '[GA - Homework] Buổi 2.docx', 'BUỔI 2: Ngôn ngữ lập trình GML
Bộ môn: Game Maker
Năm môn: Game Maker - Advanced
Độ tuổi học viên:
Thời lượng:  phút
TRẮC NGHIỆM
CÂU HỎI 1:
Trong Gamemaker, biến để đi sang trái với tốc độ là 5, chúng ta sử dụng câu lệnh nào?
A.
speed = 5; direction = 10
B.
speed = 5; direction = 0
C.
speed = 180; direction = 5
D.
speed = 5; direction = 180
Đáp án đúng là: D
CÂU HỎI 2:
Khi nhấn Up, làm sao để đi lên trên với tốc độ là 5?
A.
speed = 5; direction = 180
B.
speed = 90; direction = 5
C.
vspeed = -5 (vertical speed: di chuyển theo chiều dọc)
D.
hspeed = -5 (horizontal speed: di chuyển theo chiều ngang)
Đáp án đúng là: C
CÂU HỎI 3:
Khi (trọng lực) gravity = 1; (hướng trọng lực) gravity_direction = 90 thì nhân vật sẽ bay đi đâu
A.
Lên trên
B.
Xuống dưới
C.
Qua trái
D.
Qua phải
Đáp án đúng là: A
CÂU HỎI 4:
Khi (trọng lực) gravity = 1; (hướng trọng lực) gravity_direction = 0 thì nhân vật có biến nào sau đây là đúng?
A.
hspeed > 0 (horizontal speed - tốc độ chiều ngang)
B.
hspeed < 0
C.
vspeed > 0 (vertical speed - tốc độ chiều dọc)
D.
vspeed < 0
Đáp án đúng là: A
CÂU HỎI 5:
Trong việc tạo mặt đất "Mario Run", tại sao phải bật thuộc tính solid lên?
A.
Không có tác dụng
B.
Để Mario không bị lún xuống, nếu lún thì vẫn di chuyển hình ảnh nên không bật solid cũng được
C.
Để Mario không bị lún xuống, nếu lún thì không di chuyển hình ảnh, bị xấu nhân vật
D.
Để Mario có thể bị lún xuống, tạo cảm giác đang đứng trên mặt đất
Đáp án đúng là: C
CÂU HỎI 6:
Mặc định cho nhân vật quay sang phải, nếu chúng ta chỉnh image_xscale = -1 thì chuyện gì sẽ xảy ra?
A.
Nhân vật bị co nhỏ lại
B.
Nhân vật không xảy ra chuyện gì hết
C.
Nhân vật quay sang trái
D.
Nhân vật biến mất
Đáp án đúng là: C
CÂU HỎI 7:
Cho hành động sau nghĩa là gì?
A.
Đặt báo thức, sẽ thực hiện sau 2 giây
B.
Khi báo thức được gọi
C.
Đặt báo thức, sẽ thực hiện sau 4 giây
D.
Đặt báo thức, sẽ thực hiện sau 3 giây
Đáp án đúng là: A
CÂU HỎI 8:
Sự kiện nào có thể dùng để vẽ chữ ra ngoài màn hình?
A.
Sự kiện draw_gui
B.
Sự kiện step
C.
Sự kiện draw
D
Cả A và C
Đáp án đúng là: D
CÂU HỎI 9:
Cho biết ý nghĩa của biến trong hình
A.
Hướng dọc của vật
B.
Hướng ngang của vật
C.
Tọa độ chiều ngang của vật
D.
Tọa độ chiều dọc của vật
Đáp án đúng là: D
CÂU HỎI 10:
Các câu lệnh trong Else được thực hiện khi nào?
A.
Khi điều kiện trong if sai
B.
Khi điều kiện trong if đúng
C.
Không bao giờ thực hiện
D.
Khi game xảy ra lỗi
Đáp án đúng là: A
THỰC HÀNH
Đề bài
Mô tả: Game Flappy plane: tiếp tục với game Flappy plane
Nhấn nút UP để chơi, RIGHT, LEFT để điều khiển nhân vật sang trái, phải
Link chơi thử: Link
Gợi ý:
Người chơi di chuyển trái phải với sự kiện nhấn phím AD (hoặc mũi tên) và đặt speed horizontal tương ứng
Tạo điểm số và vẽ lên phòng chơi
Cơ chế tăng điểm: có nhiều cách tùy học viên
Có thể đặt một vật thế thanh chắn bên phải ngoài phòng chơi, khi kẻ thù đụng vào thì bị hủy đi, đồng thời tăng điểm số của người chơi lên
Hoặc khi x < 0, hủy đi kẻ thù. Khi bị hủy đi, điểm số người chơi tăng lên 1
Khi người chơi va chạm kẻ địch sẽ bị thua (có thể reset phòng chơi hoặc hủy người chơi đi)
Material
Material');
INSERT INTO homework_assignments (id, course_code, course_name, session_number, title, source_file, problem_text) VALUES ('GA-07', 'GA', 'Coding - Game Creator', 7, '', '[GA - Homework] Buổi 7.docx', 'BUỔI 7: Camera và View Port
Bộ môn: Game Maker
Năm môn: Game Maker - Advanced
Độ tuổi học viên:
Thời lượng:  phút
TRẮC NGHIỆM
CÂU HỎI 1:
Chúng ta sử dụng gì để điều khiển khung hình trò chơi ?
A.
Camera - View
B.
Room
C.
Object
D.
Tileset
Đáp án đúng là: A
CÂU HỎI 2:
Nếu camera properties có tỉ lệ là 500:600 thì nếu chỉnh view properties có tỉ lệ là 500:700 thì có chuyện gì xảy ra?
A.
Khung hình chơi vẫn vậy
B.
Khung hình chơi bị kéo giãn theo chiều ngang
C.
Khung hình chơi bị kéo giãn theo chiều dọc
D.
Khung hình chơi giãn đúng tỉ lệ
Đáp án đúng là: B
CÂU HỎI 3:
Tại sao phải bật thuộc tính persistence cho object nhân vật?
A.
Để xử lý va chạm chính xác hơn
B.
Không tạo sự khác biệt trong game Dangerous Maze
C.
Để lập trình nhân vật như một vật thể 3d
D.
Để nhân vật không bị mất đi khi chuyển sang các phòng khác
Đáp án đúng là: D
CÂU HỎI 4:
Hàm dùng để chuyển đến một màn cụ thể là?
A.
room_goto()
B.
goto_room()
C.
room_next()
D.
room_end()
Đáp án đúng là: A
CÂU HỎI 5:
Lập trình object có tính kế thừa là gì?
A.
Là các children sẽ kế thừa cách hành xử của parent
B.
Là các parent sẽ kế thừa cách hành xử của children
C.
Là để phân biệt cách hành xử giữa các object với nhau
D.
Không có sự khác biệt giữa lập trình bình thường và lập trình mang tính kế thừa
Đáp án đúng là: A
CÂU HỎI 6:
Biến nào dùng để thay đổi sprite?
A.
sprite_image
B.
sprite_index
C.
sprite
D.
image_sprite
Đáp án đúng là: D
CÂU HỎI 7:
Hàm nhận biết khi đang nhấn nút “A” ?
A.
keyboard_check(ord(“A”))
B.
keyboard_check(A)
C.
keyboard_check(vk(“A”))
D.
keyboard_check(“A”)
Đáp án đúng là: A
CÂU HỎI 8:
Trong sự kiện step của nhân vật có đoạn code sau, hỏi khi nhấn phím D thì hspeed bằng bao nhiêu
A.
hspeed = 0
B.
hspeed = -4
C.
hspeed = 4
D
hspeed = 1
Đáp án đúng là: C
CÂU HỎI 9:
Cho biết ý nghĩa của đoạn lệnh sau
A.
Đặt _right là 1
B.
Tăng _right thêm 1
C.
hỏi xem nếu biến _right hiện tại có giá trị là 1
D.
Cả B và C
Đáp án đúng là: C
CÂU HỎI 10:
Cho biết ý nghĩa đoạn lệnh sau
A.
Lấy toàn bộ object lay_ts_wall và bỏ vào biến tilemap_wall
B.
Lấy toàn bộ sprite lay_ts_wall và bỏ vào biến tilemap_wall
C.
lấy toàn bộ tileset lay_ts_wall và bỏ vào biến tilemap_wall
D.
lấy toàn bộ layer lay_ts_wall và bỏ vào biến tilemap_wall
Đáp án đúng là: C
THỰC HÀNH
Đề bài
Mô tả: Game Finding way out: tiếp tục với game mê cung lần trước
Link chơi thử: Link
Yêu cầu:
+ Lập trình camera
+ Lập trình các vật phẩm
+ Khi đụng quả cầu thì qua màn
Gợi ý
Lập trình camera di chuyển theo người chơi (viewport và camera)
Lập trình điểm số, thời gian trong player (nhớ đặt global)
Lập trình các vật phẩm tăng điểm và thời gian (sử dụng lập trình kế thừa để tiết kiệm tài nguyên)
Lập trình thêm màn chơi thứ 2 tùy sự sáng tạo của các bạn
Người chơi có thuộc tính persistent để không mất đi khi di chuyển giữa các màn
Material
Material');
INSERT INTO homework_assignments (id, course_code, course_name, session_number, title, source_file, problem_text) VALUES ('GA-03', 'GA', 'Coding - Game Creator', 3, '', '[GA - Homework] Buổi 3.docx', 'BUỔI 3: Làm quen với GML
Bộ môn: Game Maker
Năm môn: Game Maker - Advanced
Độ tuổi học viên:
Thời lượng:  phút
TRẮC NGHIỆM
CÂU HỎI 1:
Làm cách nào mở phần code bằng gml thay vì kéo thả?
A.
Tự động, không cần chỉnh
B.
chọn GML code
C.
chọn Visual
D.
chọn DnD
Đáp án đúng là: B
CÂU HỎI 2:
Trong Gamemaker, khi nhấn phím up, để nhảy lên thì ta sử dụng cách nào?
A.
speed = 5; direction = 90
B.
speed = 5; direction = 270
C.
hspeed = -5
D.
vspeed = 5
Đáp án đúng là: A
CÂU HỎI 3:
Trong Gamemaker, mặc định một giây chạy bao nhiêu khung hình?
A.
30
B.
60
C.
1
D.
0
Đáp án đúng là: B
CÂU HỎI 4:
Biến môi trường có sẵn trong gamemaker có màu gì?
A.
Xám
B.
Tím
C.
Cam
D.
Xanh lá
Đáp án đúng là: D
CÂU HỎI 5:
Hàm có sẵn trong gamemaker có màu gì?
A.
Xám
B.
Tím
C.
Cam
D.
Xanh lá
Đáp án đúng là: C
CÂU HỎI 6:
Trong sự kiện collision, làm sao để biết vị trí của ai cao hơn?
A.
Xem tọa độ y của ai bé hơn thì người đó cao hơn
B.
Xem tọa độ y của ai cao hơn thì người đó cao hơn
C.
Xem tọa độ x của ai bé hơn thì người đó cao hơn
D.
Xem tọa độ x của ai cao hơn thì người đó cao hơn
Đáp án đúng là: A
CÂU HỎI 7:
Gốc tọa độ vị trí 0:0 nằm ở:
A.
góc trái trên
B.
Góc trái dưới
C.
giữa phòng chơi
D.
góc phải dưới
Đáp án đúng là: B
CÂU HỎI 8:
Cho biết ý nghĩa của câu lệnh sau?
A.
Cộng thêm biến diem một lượng 0
B.
Xóa biến diem
C.
Đặt biến diem là 0
D
Cả A và B
Đáp án đúng là: C
CÂU HỎI 9:
Kích thước phòng chơi có chiều dài là width = 1000, chiều rộng là height = 500. Hỏi vị trí chính giữa phòng chơi có tọa độ bao nhiêu?
A.
(500,500)
B.
(250,500)
C.
(250,250)
D.
(500,250)
Đáp án đúng là: D
CÂU HỎI 10:
Cho biết sự kiện sau là gì?
A.
Nếu đó là khung hình đầu tiên nhân vật được tạo ra
B.
Nếu khung hình tiếp theo, nhân vật sẽ va chạm với obj_enemy
C.
Nếu khung hình hiện tại, nhân vật đang va chạm với obj_enemy
D.
Nếu nhân vật là obj_enemy
Đáp án đúng là: C
THỰC HÀNH
Đề bài
Mô tả: Game Flappy plane: tiếp tục với game Flappy plane
Nhảy lên đầu kẻ thù sẽ làm kẻ thù bị rơi xuống
Link chơi thử: Link
Yêu cầu:
Thực hiện được chức năng nếu nhảy lên đầu kẻ địch thì bị rơi xuống
Khi người chơi va chạm kẻ địch, xét vị trí y của ai thấp hơn ( nhớ bật thuộc tính solid của đối tượng người chơi hoặc kẻ địch ) thì người đó thắng
Khi người chơi thắng, cho nhân vật nhảy nhẹ lên (set vertical speed) và hủy kẻ địch đi (hoặc có thể cho kẻ thù rơi xuống)
Khi kẻ địch thắng, hủy người chơi đi hoặc reset lại game
Material
Material');
INSERT INTO homework_assignments (id, course_code, course_name, session_number, title, source_file, problem_text) VALUES ('GA-04', 'GA', 'Coding - Game Creator', 4, '', '[GA - Homework] Buổi 4.docx', 'BUỔI 4: Tìm hiểu thêm GML
Bộ môn: Game Maker
Năm môn: Game Maker - Advanced
Độ tuổi học viên:
Thời lượng:  phút
TRẮC NGHIỆM
CÂU HỎI 1:
Sử dụng câu lệnh nào để đặt alarm0 sẽ báo sau 2 giây?
A.
alarm[0] = 60
B.
alarm[0] = 30
C.
alarm[0] = 90
D.
alarm[0] = 120
Đáp án đúng là: D
CÂU HỎI 2:
image_xscale = 2 và image_yscale = 2 thì hình ảnh sẽ trông như thế nào?
A.
To gấp 2 lần
B.
Nhỏ gấp 2 lần
C.
Không có gì thay đổi
D.
To chiều ngang gấp 2 lần
Đáp án đúng là: A
CÂU HỎI 3:
Biến tự tạo trong sự kiện create có màu gì?
A.
Xám
B.
Tím
C.
Cam
D.
Xanh lá
Đáp án đúng là: B
CÂU HỎI 4:
khi hspeed = -5 thì có chuyện gì xảy ra?
A.
Nhân vật đi sang trái
B.
Nhân vật đi sang phải
C.
Nhân vật đi lên trên
D.
Nhân vật đi xuống dưới
Đáp án đúng là: A
CÂU HỎI 5:
Cho biết ý nghĩa câu lệnh sau?
A.
Tắt âm thanh snd_background
B.
Chơi âm thanh snd_background
C.
Tìm xem âm thanh snd_background có đang được chơi không
D.
Không có đáp án đúng
Đáp án đúng là: B
CÂU HỎI 6:
Khi tích vào ô loop trong câu lệnh sau, thì sẽ có chức năng gì?
A.
Không có gì khác biệt
B.
Chơi xong âm thanh thì tắt hẳn đi
C.
Giảm âm lượng âm thanh
D.
Chơi xong âm thanh thì tiếp tục chơi lại từ đầu
Đáp án đúng là: D
CÂU HỎI 7:
Các object khác có thể đọc biến số global.diem không?
A.
Không thể
B.
tùy vào object tạo biến số global.diem có còn tồn tại không
C.
Có thể
D.
Không có đáp án đúng
Đáp án đúng là: C
CÂU HỎI 8:
global.diem hiện tại có giá trị là 6, sau khi thực hiện câu lệnh dưới thì global.diem có giá trị bao nhiêu?
A.
1
B.
6
C.
7
D
5
Đáp án đúng là: C
CÂU HỎI 9:
Cho biết ý nghĩa câu lệnh dưới đây?
A.
Đi tới phòng rm_main
B.
rời khỏi phòng rm_main
C.
hỏi xem phòng hiện tại có phải rm_main
D.
Cả B và C
Đáp án đúng là: A
CÂU HỎI 10:
Cho biết ý nghĩa của 2 số 100 trong câu lệnh dưới đây
A.
Hướng của vật thực hiện câu lệnh
B.
Tọa độ x,y để vẽ chữ
C.
Tốc độ và hướng của vật để vẽ chữ
D.
Không có đáp án đúng
Đáp án đúng là: B
THỰC HÀNH
Đề bài
Link chơi thử: Link
Yêu cầu:
Boss xuất hiện thì có chức năng bắn đạn
Sau một lượng thời gian thì boss sẽ bay tới
Hoặc sáng tạo chức năng của boss theo tính sáng tạo cá nhân
Gợi ý:
Dùng alarm của spawner để tạo boss
Khi boss được tạo ra, có thể sử dụng alarm để boss di chuyển lên xuống và bắn đạn, tạo thêm một alarm nữa hẹn giờ boss di chuyển sang trái
Material
Material');
INSERT INTO homework_assignments (id, course_code, course_name, session_number, title, source_file, problem_text) VALUES ('GA-01', 'GA', 'Coding - Game Creator', 1, '', '[GA - Homework] Buổi 1.docx', 'BUỔI 1: Master Game maker
Bộ môn: Game Maker
Năm môn: Game Maker - Advanced
Độ tuổi học viên:
Thời lượng:  phút
TRẮC NGHIỆM
CÂU HỎI 1:
Ngôn ngữ lập trình GML trong GameMaker Studio hỗ trợ thực hiện hiệu ứng nào sau đây?
A.
Hiệu ứng ánh sáng.
B.
Hiệu ứng Parallax.
C.
Hiệu ứng nước.
D.
Hiệu ứng hỏa.
Đáp án đúng là: B
CÂU HỎI 2:
Trong việc tạo hiệu ứng Parallax cho một game 2D, tại sao việc sử dụng nhiều layer là quan trọng?
A.
Tạo độ sâu và chiều sâu cho cảnh quan game.
B.
Tăng tốc độ của game.
C.
Giảm kích thước của tệp game.
D.
Làm cho game dễ phát triển hơn.
Đáp án đúng là: A
CÂU HỎI 3:
Khi lập trình hiệu ứng Parallax, điều quan trọng cần lưu ý là:
A.
Tất cả các layer nên di chuyển với tốc độ như nhau.
B.
Các layer xa hơn nên di chuyển nhanh hơn các layer gần.
C.
Các layer gần hơn nên di chuyển nhanh hơn các layer xa.
D.
Chỉ một layer duy nhất được di chuyển.
Đáp án đúng là: C
CÂU HỎI 4:
Sử dụng chức năng nào để cắt nhiều hình ảnh làm sprite?
A.
Import image (s)
B.
Import strip image
C.
Export to png
D.
Convert to frame
Đáp án đúng là: B
CÂU HỎI 5:
khi (trọng lực) gravity = 1 và  (hướng trọng lực) gravity_direction = 270, kết quả nào là đúng?
A.
Nhân vật càng chạy nhanh qua trái
B.
Nhân vật càng chạy nhanh qua phải
C.
Nhân vật càng chạy nhanh xuống dưới
D.
Nhân vật càng chạy nhanh lên trên
Đáp án đúng là: C
CÂU HỎI 6:
Bật solid cho object wall để làm gì?
A.
Không có tác dụng gì
B.
Khi va chạm (collision) sẽ dừng lại
C.
Khi va chạm (collision) sẽ dừng lại và đẩy vật thể lùi về trước vị trí va chạm
D.
Khi va chạm (collision) sẽ làm cho vật thể bị lún xuống
Đáp án đúng là: C
CÂU HỎI 7:
Trong gamemaker, mặc định 1 giây chạy bao nhiêu khung hình?
A.
30
B.
1
C.
60
D.
0
Đáp án đúng là: C
CÂU HỎI 8:
Trong gamemaker,các hành động trong sự kiện step được thực thi khi nào?
A.
Tại khung hình đầu tiên khi vật được tạo ra
B.
Tại khung hình mà vật đang di chuyển
C.
Tại khung hình trước khi vật bị phá hủy
D
Tại mọi khung hình vật đang tồn tại
Đáp án đúng là: D
CÂU HỎI 9:
Làm cách nào để xác định vị trí của vật ?
A.
Dựa vào tọa độ OXY
B.
Dựa vào hướng của vật (direction)
C.
Dựa vào độ to nhỏ hiện tại của vật (scale)
D.
Không thể xác định
Đáp án đúng là: A
CÂU HỎI 10:
Các hành động trong sự kiện collision được thực thi khi nào?
A.
Tại khung hình đầu tiên vật được tạo ra
B.
Tại khung hình vật đang va chạm với vật thể chỉ định
C.
Tại khung hình vật đang di chuyển
D.
Nếu khung hình tiếp theo sẽ chạm vật thể chỉ định, các hành động của sự kiện collision sẽ được thực thi
Đáp án đúng là: B
THỰC HÀNH
Đề bài
Mô tả: Game Flappy plane: nhân vật chính sẽ bay vào hang động, tìm né các kẻ địch bay qua, sẽ bị tiêu diệt nếu trúng mỏm đá, bị va chạm kẻ địch hoặc bay quá cao
Nhấn nút UP để chơi
Link chơi thử: Link
Gợi ý:
Người chơi chịu trọng lực
Khi nhấn W hoặc up, người chơi nhảy lên (nên sử dụng speed vertical)
Kẻ địch khi xuất hiện thì đi sang trái (vẫn sử dụng spawner để tạo kẻ địch và lập trình kẻ địch di chuyển với tốc độ ngẫu nhiên)
Khi rời khỏi phòng chơi, kẻ địch nên bị hủy để giảm tài nguyên hao tổn cho laptop (trong mọi khung hình, nếu x < 0, hủy kẻ thù đí)
Material
Material');
INSERT INTO homework_assignments (id, course_code, course_name, session_number, title, source_file, problem_text) VALUES ('GA-06', 'GA', 'Coding - Game Creator', 6, '', '[GA - Homework] Buổi 6.docx', 'BUỔI 6: Lập trình di chuyển với GML
Bộ môn: Game Maker
Năm môn: Game Maker - Advanced
Độ tuổi học viên:
Thời lượng:  phút
TRẮC NGHIỆM
CÂU HỎI 1:
chúng ta sử dụng gì để dựng tường cho game Dangerous Maze?
A.
Grid
B.
TileSet
C.
Object
D.
sprite
Đáp án đúng là: B
CÂU HỎI 2:
Trong game Dangerous Maze, khi điều khiển nhân vật, chúng ta chỉ cho nhân vật dừng lại khi nào?
A.
Khi nằm trên một tileset nào đó
B.
khi thả phím và đang nằm trên một tileset nào đó
C.
Khi thả phím và đang chuẩn bị chạm tileset nào đó
D.
Khi thả phím
Đáp án đúng là: C
CÂU HỎI 3:
Vẽ tileset vào layer nào trong room được?
A.
Background
B.
Tile map
C.
Instances
D.
Path
Đáp án đúng là: B
CÂU HỎI 4:
3 giây trong gamemaker tương đương bao nhiêu step?
A.
60
B.
120
C.
90
D.
180
Đáp án đúng là: D
CÂU HỎI 5:
Làm sao để biết đang va chạm theo chiều ngang với tile_wall?
A.
if place_meeting(x,y,tilemap_wall)
B.
if place_meeting(x+vspeed,y,tilemap_wall)
C.
if place_meeting(x+hspeed,y,tilemap_wall)
D.
if place_meeting(x,y+hspeed,tilemap_wall)
Đáp án đúng là: C
CÂU HỎI 6:
Biến nào dùng để thay đổi sprite?
A.
sprite_image
B.
sprite_index
C.
sprite
D.
image_sprite
Đáp án đúng là: B
CÂU HỎI 7:
Hàm nhận biết khi đang nhấn nút “A” ?
A.
keyboard_check(ord(“A”))
B.
keyboard_check(A)
C.
keyboard_check(vk(“A”))
D.
keyboard_check(“A”)
Đáp án đúng là: A
CÂU HỎI 8:
Trong sự kiện step của nhân vật có đoạn code sau, hỏi khi nhấn phím D thì hspeed và vspeed bằng bao nhiêu
A.
hspeed = 0; vspeed  = 4
B.
hspeed = 4; vspeed  = 4
C.
hspeed = 4; vspeed  = 0
D
Cả B và C
Đáp án đúng là: D
CÂU HỎI 9:
Cho biết ý nghĩa của đoạn lệnh sau
A.
Đặt _right là 1
B.
Tăng _right thêm 1
C.
hỏi xem nếu biến _right hiện tại có giá trị là 1
D.
Cả B và C
Đáp án đúng là: C
CÂU HỎI 10:
Cho biết ý nghĩa đoạn lệnh sau
A.
Lấy toàn bộ object lay_ts_wall và bỏ vào biến tilemap_wall
B.
Lấy toàn bộ sprite lay_ts_wall và bỏ vào biến tilemap_wall
C.
lấy toàn bộ tileset lay_ts_wall và bỏ vào biến tilemap_wall
D.
lấy toàn bộ layer lay_ts_wall và bỏ vào biến tilemap_wall
Đáp án đúng là: C
THỰC HÀNH
Đề bài
Mô tả: Game Finding way out: cũng giống một dạng game mê cung
Link chơi thử: Link
Yêu cầu:
+ Tự vẽ được mê cung riêng
+ Lập trình xử lý va chạm được
Gợi ý:
Vẽ phòng chơi bằng tileset
Lập trình di chuyển khi nhấn các phím AWSD hoặc mũi tên, đặt hspeed, vspeed tương ứng
Xử lý va chạm (khi đụng tường là tileset), đặt hspeed hoặc vspeed bằng 0 để dừng lại
Khi dừng lại (hspeed hoặc vspeed = 0) thì đặt tốc độ ảnh (image speed) là 0, nếu có di chuyển thì image_speed = 1
Material
Material');
INSERT INTO homework_assignments (id, course_code, course_name, session_number, title, source_file, problem_text) VALUES ('GI-02', 'GI', 'Coding - Game Creator', 2, '', '[GI - Homework] Buổi 2.docx', 'BUỔI 2: Xử lý va chạm
Bộ môn: Game Maker
Năm môn: Game Maker - Intensive
Độ tuổi học viên:
Thời lượng:  phút
TRẮC NGHIỆM
CÂU HỎI 1:
Biến hspeed và vpseed khác nhau điểm gì?
A.
hspeed là lực theo chiều ngang, vspeed là lực theo chiều dọc
B.
hspeed là lực theo chiều dọc, vspeed là lực theo chiều ngang
C.
Như nhau, ta chỉ đặt tên khác nhau
D.
Khác nhau nhưng không ảnh hưởng đến gamemaker
Đáp án đúng là:
CÂU HỎI 2:
Hàm sau để làm gì?  (0.5 đ)
A.
Lấy toàn bộ object lay_ts_wall ra và gán vào biến tile_wall
B.
Lấy toàn bộ tileset trong lớp lay_ts_wall ra và gán vào biến tile_wall
C.
Lấy toàn bộ object tồn tại trong layer lay_ts_wall
D.
Lấy toàn bộ tileset trong phòng chơi
Đáp án đúng là:
CÂU HỎI 3:
Trong bài học, tại object_player, trong sự kiện step, code sau có ý nghĩa gì?
A.
Nếu đang chạm tường, dừng lại
B.
Nếu đang chạm tường thì đi bình thường
C.
Nếu bước đi tiếp theo chạm tường thì dừng lại
D.
Nếu bước đi tiếp theo chạm tường, tiến đến 1px cho đến khi cách tường 1px thì dừng lại
Đáp án đúng là:
CÂU HỎI 4:
Trong bài học, tại object_player, trong sự kiện step, code sau có ý nghĩa gì?
A.
Nếu đang chạm tường, dừng lại
B.
Nếu đang chạm tường thì đi bình thường
C.
Nếu bước đi tiếp theo chạm tường thì dừng lại
D.
Nếu bước đi tiếp theo chạm tường, tiến đến 1px cho đến khi cách tường 1px thì dừng lại
Đáp án đúng là:
CÂU HỎI 5:
Vòng lặp sau có vấn đề gì không?
A.
Không, tạo ra 3 obj_fish
B.
Có, không tạo ra con cá nào
C.
Không, vòng lặp sẽ chạy 3 đoạn code instance_create_layer()
D.
Có, vòng lặp chạy vô tận
Đáp án đúng là:
CÂU HỎI 6:
Trong bài học, hàm move_yspeed() và move_yspeed_gra() khác nhau điểm nào?  (0.5 đ)
A.
Không có sự khác biệt, chỉ đặt tên khác!
B.
Không có sự khác biệt, đoạn code bên trong giống nhau
C.
move_yspeed() di chuyển chiều dọc bằng phím WS, còn move_yspeed_gra di chuyển chiều dọc bằng trọng lực
D.
move_yspeed_gra() di chuyển chiều dọc bằng phím WS, còn move_yspeed di chuyển chiều dọc bằng trọng lực
Đáp án đúng là:
CÂU HỎI 7:
Trong bài học, tại hàm move_yspeed_gra, chúng ta cho nhân vật chính nhảy lên bằng phím w, vậy chúng ta dùng cách gì để nhân vật nhảy lên?
A.
Đặt speed = 10, direction = 90 (hướng lên)
B.
Đặt vspeed = -10
C.
Đặt hspeed = 10
D.
Đặt hspeed = -10
Đáp án đúng là:
CÂU HỎI 8:
Các đoạn code trong sự kiện step sẽ được thực hiện khi nào
A.
Khi nhân vật đang di chuyển
B.
Trên mọi khung hình miễn là object sử dụng sự kiện step còn tồn tại
C.
Trong khung hình đầu tiên khi nhân vật được tạo ra
D
A và B đều đúng
Đáp án đúng là:
CÂU HỎI 9:
Các câu lệnh trong sự kiện create được thực hiện khi nào?
A.
Khi nhân vật đang di chuyển
B.
Trên mọi khung hình miễn là object sử dụng sự kiện step còn tồn tại
C.
Trong khung hình đầu tiên khi nhân vật được tạo ra
D.
A và B đều đúng
Đáp án đúng là:
CÂU HỎI 10:
Phòng chơi có chiều dài là 1000, chiều cao là 800, hỏi vị trí chính giữa nằm ở đâu?
A.
X = 500, y = 400
B.
X = 500, y = 500
C.
X = 400, y = 400
D.
X = 1000, y = 400
Đáp án đúng là:
THỰC HÀNH
Đề bài
Tải tài nguyên về máy và lập trình theo yêu cầu sau:
Nhân vật di chuyển chịu trọng lực (2 đ)
Xử lý va chạm chuẩn theo bài học (2 đ)
Gom ra hàm (1 đ)
Material
Homework 2.yyz - Google Drive');
INSERT INTO homework_assignments (id, course_code, course_name, session_number, title, source_file, problem_text) VALUES ('GI-06', 'GI', 'Coding - Game Creator', 6, '', '[GI - Homework] Buổi 6.docx', 'BUỔI 6: Xây dựng thuật toán kẻ thù với FSM
Bộ môn: Game Maker
Năm môn: Game Maker - Intensive
Độ tuổi học viên:
Thời lượng:  phút
TRẮC NGHIỆM
CÂU HỎI 1:
Câu lệnh image_index sử dụng để làm gì?
A.
Cho biết sprite hiện tại object đang sử dụng
B.
Cho biết khung hình hiện tại của sprite đang sử dụng
C.
Cho biết hướng vật thể là bao nhiêu
D.
Cho biết góc độ hình ảnh của vật thể là bao nhiêu
Đáp án đúng là:
CÂU HỎI 2:
Cho biết hspeed = -5, vậy image_xscale có giá trị là bao nhiêu?, và điều đó khiến hình ảnh của vật như thế nào?
A.
Image_xscale = 1, nhân vật quay ngược theo chiều ngang
B.
Image_xscale = -1, nhân vật quay ngược theo chiều ngang
C.
Image_xscale = 1, nhân vật bình thường
D.
Image_xscale = -1, nhân vật bình thường
Đáp án đúng là:
CÂU HỎI 3:
Trong sự kiện create, câu lệnh sau có ý nghĩa gì?
A.
Tile_wall là object lay_ts_wall
B.
Tile_wall là phòng chơi có tên lay_ts_wall
C.
Tile_wall là toàn bộ tileset trong lớp tileset tên lay_ts_wall
D.
Cả 3 đáp án đều đúng
Đáp án đúng là:
CÂU HỎI 4:
Cho biết câu lệnh sau có nghĩa gì?
A.
Nếu khoảng cách đến người chơi bé hơn hoặc bằng 200, chuyển sang trạng thái 1
B.
Nếu khoảng cách đến người chơi lớn hơn hoặc bằng 200, chuyển sang trạng thái 1
C.
Nếu khoảng cách đến người chơi lớn hơn hoặc bằng 2, chuyển sang trạng thái 200
D.
Nếu khoảng cách đến người chơi bé hơn 200, chuyển sang trạng thái 1
Đáp án đúng là:
CÂU HỎI 5:
Cho biết hspeed của kẻ thù là bao nhiêu trong trường hợp sau
Tại sự kiện step của obj_enemy
A.
90
B.
270
C.
0.5
D.
-0.5
Đáp án đúng là:
CÂU HỎI 6:
Cho biết câu lệnh sau có nghĩa là làm gì?
A.
đặt tốc độ hình ảnh là -1
B.
đặt hình ảnh là ảnh cuối cùng của sprite
C.
đặt lại hình ảnh trước khi chuyển trạng thái
D.
Cả B và C
Đáp án đúng là: D
CÂU HỎI 7:
Đâu là câu lệnh đúng nhất để biết đối tượng đang ở hình ảnh cuối cùng?
A.
if image_number == image_index - 1
B.
if image_number >= image_index - 1
C.
if image_index >= image_number -1
D.
if image_index == image_number - 1
Đáp án đúng là:C
CÂU HỎI 8:
Đoạn lệnh sau trong sự kiện step của enemy có tác dụng gì?
A.
Xử lý va chạm trên dưới
B.
Xử lý va chạm trái phải
C.
Xử lý va chạm cả 2 hướng
D
Không có đáp án đúng
Đáp án đúng là: B
CÂU HỎI 9:
Tại sao nên áp dụng lập trình fsm?
A.
Tối ưu tài nguyên cho sản phẩm
B.
Dễ quản lý các tiến trình đang hoạt động của object
C.
Cả đáp án A và B
D.
Để có thể tiết kiệm bộ nhớ cho máy
Đáp án đúng là:
CÂU HỎI 10:
Trong bài học, chúng ta sử dụng biến step có mục đích gì?
A.
Đếm khung hình hiện tại của object
B.
Đếm khung hình tính từ một state đang hoạt động
C.
Đặt thời gian để phá hủy vật thể
D.
3
Đáp án đúng là:
THỰC HÀNH
Câu 1
Các bạn chạy thử và có thể thấy nhân vật chính đã hoạt động, tuy nhiên quái vật vẫn chưa hoạt động, các bạn hãy lập trình quái vật với trạng thái sau:
Đứng yên (0):
Nếu người chơi tới quá gần sẽ chuyển sang chế độ tấn công (1)
Tấn công (1):
Chạy xong hoạt ảnh tấn công, tạo đạn bắn tới người chơi, sau đó về lại chế độ đứng yên (0)
Chết: Nếu trúng đạn của người chơi thì bị tiêu diệt
Link chơi thử: Link
Material: Link');
INSERT INTO homework_assignments (id, course_code, course_name, session_number, title, source_file, problem_text) VALUES ('GI-07', 'GI', 'Coding - Game Creator', 7, '', '[GI - Homework] Buổi 7.docx', 'BUỔI 7: Tính kế thừa trong FSM
Bộ môn: Game Maker
Năm môn: Game Maker - Intensive
Độ tuổi học viên:
Thời lượng:  phút
TRẮC NGHIỆM
CÂU HỎI 1:
Đâu là đúng nhất khi nói về lập trình ế thừa trong gamemaker ?
A.
Có tác dụng xóa hết đoạn code từ object parent
B.
Khiến các đối tượng con tự động chép các đoạn code của đối tượng cha
C.
Có tác dụng dễ quan sát đoạn code từ object parent hơn khi đang lập trình trong obj được kế thừa
D.
Cả A và C đều đúng
Đáp án đúng là:
CÂU HỎI 2:
Cho biết override một sự kiện khi kế thừa là làm gì?
A.
Xóa hết code của parent
B.
Kế thừa đoạn code từ parent
C.
Xem đoạn code của đối tượng parent
D.
Xóa hết code của đối tượng kế thừa của sự kiện đó
Đáp án đúng là:
CÂU HỎI 3:
Cho biết ý nghĩa của đoạn lệnh sau khi viết trong sự kiện create?
A.
Kế thừa toàn bộ code từ đối tượng parent
B.
Không có tác dụng gì
C.
Khởi tạo sự ngẫu nhiên cho chương trình
D.
Cả 3 đáp án đều đúng
Đáp án đúng là:
CÂU HỎI 4:
Cho biết ý nghĩa của đoạn code dưới đây:
A.
Đặt lại hình ảnh
B.
Nếu là hình ảnh đầu tiên của sprite thì đặt hình ảnh cuối, sau đó chuyển trạng thái
C.
Nếu là hình ảnh cuối cùng của sprite thì đặt hình ảnh cuối, sau đó chuyển trạng thái
D.
Nếu là hình ảnh cuối cùng của sprite thì đặt hình ảnh đầu, sau đó chuyển trạng thái
Đáp án đúng là: C
CÂU HỎI 5:
Trong sự kiện create của đối tượng cha, tại sao cần tạo các biến sau?
A.
Vì đây là các giá trị giống nhau giữa đối tượng cha và đối tượng con
B.
Vì đây là các giá trị khácnhau giữa đối tượng cha và đối tượng con
C.
Không cần thiết
D.
Không có đáp án đúng
Đáp án đúng là:
CÂU HỎI 6:
Khi nào thì nên áp dụng lập trình kế thừa object parent?
A.
Nếu đối tượng children (con) có nhiều đặc điểm giống đối tượng paren (cha)
B.
Khi muốn tiết kiệm thời gian lập trình các đối tượng chia sẻ nhiều đặc điểm chung
C.
Không có đáp án đúng
D.
Cả A và B đều đúng
Đáp án đúng là:
CÂU HỎI 7:
Khi lập trình hướng đối tượng, cần tạo các biến khi nào?
A.
Khi xác định đó là sự khác biệt giữa các đối tượng
B.
Khi chúng ta muốn
C.
Cả A và B đều đúng
D.
Cả A và B đều sai
Đáp án đúng là:
CÂU HỎI 8:
Trong đối tường obj_ene1, hành động sau là đang làm gì?
A.
Huỷ tất cả đối tượng obj_box trong phòng chơi
B.
Tạo đối tượng obj_box và có sprite là sprite_bullet
C.
Tạo đối tượng obj_box và có sprite là biến sprite_bullet của đối tượng obj_ene1
D
Sự kiện step xoá các đối tượng có sprite là sprite_bullet của obj_player
Đáp án đúng là:
CÂU HỎI 9:
Tại sao nên áp dụng lập trình fsm?
A.
Tối ưu tài nguyên cho sản phẩm
B.
Dễ quản lý các tiến trình đang hoạt động của object
C.
Cả đáp án A và B
D.
Để có thể tiết kiệm bộ nhớ cho máy
Đáp án đúng là:
CÂU HỎI 10:
Trong bài học, chúng ta sử dụng biến step có mục đích gì?
A.
Đếm khung hình hiện tại của object
B.
Đếm khung hình tính từ một state đang hoạt động
C.
Đặt thời gian để phá hủy vật thể
D.
3
Đáp án đúng là:
THỰC HÀNH
Câu 1
Các bạn hãy lập trình kẻ thù số 2 kế thừa kẻ thù số 1 với các đặc tính khác như sau:
Người chơi 1 có khoảng cách là 600, người chơi 2 có khoảng cách tấn công là 800
Link chơi thử: Link
Material: Homework7.yyz - Google Drive
Đã có sprite, các bạn tạo object enemy2 và lập trình!');
INSERT INTO homework_assignments (id, course_code, course_name, session_number, title, source_file, problem_text) VALUES ('GI-08', 'GI', 'Coding - Game Creator', 8, '', '[GI - Homework] Buổi 8.docx', 'BUỔI 8: Camera thông minh
Bộ môn: Game Maker
Năm môn: Game Maker - Intensive
Độ tuổi học viên:
Thời lượng:  phút
TRẮC NGHIỆM
CÂU HỎI 1:
Cho biết ý nghĩa câu lệnh sau?
A.
Nếu nhấn phím D, biến _right có giá trị là 0
B.
Nếu nhấn phím D, biến _right có giá trị là 1
C.
Nếu nhấn phím D hoặc mũi tên phải, biến _right có giá trị là 0
D.
Nếu nhấn phím D hoặc mũi tên phải, biến _right có giá trị là 1
Đáp án đúng là:
CÂU HỎI 2:
Trong sự kiện step, đoạn code sau trong chương trình học dùng để làm gì?
A.
Nếu đang chạm tường thì dừng lại
B.
Nếu bước tiếp theo va chạm tường, tiến đến 1px cho tới khi cho tới khi chỉ cách tường 1 px
C.
Nếu đang chạm tường lùi về 1 px cho tới khi cách tường 1 px
D.
Nếu bước tiếp theo chạm tường thì dừng lại ngay lập tức
Đáp án đúng là:
CÂU HỎI 3:
Để điều khiển khung hình, chúng ta điều chỉnh phần nào trong game?
A.
Điều khiển object
B.
Điều chỉnh camera
C.
Điều chỉnh view
D.
Điều chỉnh room
Đáp án đúng là:
CÂU HỎI 4:
Để điều chỉnh khung hình người chơi thấy khi bật game, chúng ta điều khiển gì?
A.
Điều khiển object
B.
Điều chỉnh camera
C.
Điều chỉnh view
D.
Điều chỉnh room
Đáp án đúng là:
CÂU HỎI 5:
Chạy câu lệnh sau, kết quả của “k” là gì? (0.5 đ)
A.
3
B.
8
C.
16
D.
1
Đáp án đúng là:
CÂU HỎI 6:
Trong bài học, tại sao hspeed = _right - _left?
A.
Vì càng sang phải, y càng giảm
B.
Vì càng sang phải, y càng tăng
C.
Vì càng sang phải, x càng tăng
D.
Vì càng sang phải, x càng giảm
Đáp án đúng là:
CÂU HỎI 7:
Hàm sau để làm gì?  (0.5 đ)
A.
Đặt vị trí camera0 theo x_cam và y_cam
B.
Đặt vị trí view0 theo x_cam và y_cam
C.
lấy vị trí camera0
D.
lấy vị trí view0
Đáp án đúng là: A
CÂU HỎI 8:
Lập trình trong người chơi (obj_player), để người chơi nằm giữa camera, cần điều chỉnh như thế nào?
A.
x = xto - cam_width/2
B.
x_to = x - cam_width
C.
x = x_to - cam_width
D
x_to = x - cam_width/2
Đáp án đúng là:
CÂU HỎI 9:
Phòng chơi có chiều dài là 1000, chiều cao là 800, hỏi vị trí chính giữa nằm ở đâu?
A.
X = 500, y = 400
B.
X = 500, y = 500
C.
X = 400, y = 400
D.
X = 1000, y = 400
Đáp án đúng là:
CÂU HỎI 10:
Hỏi sau 4 giây thì biến a = bao nhiêu?
Trong sự kiện step
A.
0
B.
1
C.
2
D
3
Đáp án đúng là:
THỰC HÀNH
Câu 1
Các bạn hãy lập trình camera cho nhân vật trong trò chơi
Link chơi thử: Link
Material: Homework8.yyz - Google Drive
Hướng dẫn: các bạn vào player, chọn object player để lập trình!
Bên sự kiện create đã tạo sẵn các biến số cần thiết, chúng ta cần lập trình camera bên sự kiện step');
INSERT INTO homework_assignments (id, course_code, course_name, session_number, title, source_file, problem_text) VALUES ('GI-04', 'GI', 'Coding - Game Creator', 4, '', '[GI - Homework] Buổi 4.docx', 'BUỔI 4: Finite State Machine
Bộ môn: Game Maker
Năm môn: Game Maker - Intensive
Độ tuổi học viên:
Thời lượng:  phút
TRẮC NGHIỆM
CÂU HỎI 1:
Tại sao nên áp dụng lập trình fsm?
A.
Tối ưu tạ nguyên cho sản phẩm
B.
Dễ quản lý các tiến trình đang hoạt động của object
C.
Cả đáp án A và B
D.
Để có thể tiết kiệm bộ nhớ cho máy
Đáp án đúng là:
CÂU HỎI 2:
Để thay đổi tốc độ hình ảnh, ta sử dụng biến nào?
A.
image_xscale
B.
image_alpha
C.
image_speed
D.
speed
Đáp án đúng là:
CÂU HỎI 3:
Trong bài học, chúng ta sử dụng biến step có mục đích gì?
A.
Đếm khung hình hiện tại của object
B.
Đếm khung hình tính từ một state đang hoạt động
C.
Đặt thời gian để phá hủy vật thể
D.
Đặt thời gian để đổi trạng thái
Đáp án đúng là:
CÂU HỎI 4:
Trong sự kiện step, hỏi sau bao lâu thì state chuyển sang state 2
A.
1 giây
B.
2 giây
C.
3 giây
D.
Không có đáp án đúng
Đáp án đúng là:
CÂU HỎI 5:
Cho biết ý nghĩa của câu lệnh sau?
A.
Tìm hướng đến người chơi, đặt giá trị đó vào biến _direction
B.
Đặt hướng của vật thể là hướng đến người chơi
C.
Tìm hướng từ người chơi đến vật thể đang lập trình
D.
Cả B và C đều đúng
Đáp án đúng là:
CÂU HỎI 6:
Hướng hiện tại là 95, hỏi image_xscale của vật bằng bao nhiêu ?
A.
0
B.
1
C.
-1
D.
Không có đáp án đúng
Đáp án đúng là:
CÂU HỎI 7:
Cho biết ý nghĩa của câu lệnh sau?
A.
Làm nhỏ dần
B.
Làm to dần
C.
Làm rõ dần
D.
Làm mờ dần
Đáp án đúng là:
CÂU HỎI 8:
Hỏi sau 4 giây thì biến a = bao nhiêu?
Trong sự kiện step
A.
0
B.
1
C.
2
D
3
Đáp án đúng là:
CÂU HỎI 9:
Hỏi sau 1 giây thì biến a = bao nhiêu?
Trong sự kiện step
A.
0
B.
1
C.
2
D.
3
Đáp án đúng là:
CÂU HỎI 10:
Hỏi sau 3 giây thì biến a = bao nhiêu?
Trong sự kiện step
A.
0
B.
1
C.
2
D.
3
Đáp án đúng là:
THỰC HÀNH
Câu 1
Em hãy nêu ý nghĩa của biến step trong bài học?
Câu 2
Các bạn hãy lập trình nhân vật ghost có các trạng thái sau:
Đứng yên:
Nếu người chơi đến gần sẽ chuyển sang trạng thái hét
Hét:
Đứng hét 2 giây, sau đó chuyển sang trạng thái đuổi
Đuổi:
Liên tục truy đuổi người chơi trong 3 giây, sau đó sang trạng thái chết
Chết: dừng lại và mờ dần, sau đó biến mất
Trải nghiệm thử game: Link
Material: Homework4.yyz - Google Drive
Nhân vật ghost chưa được lập trình trong sự kiện step, các bạn lập trình như yêu cầu trên nhé');
INSERT INTO homework_assignments (id, course_code, course_name, session_number, title, source_file, problem_text) VALUES ('GI-01', 'GI', 'Coding - Game Creator', 1, '', '[GI - Homework] Buổi 1.docx', 'BUỔI 1: Master Game maker
Bộ môn: Game Maker
Năm môn: Game Maker - Intensive
Độ tuổi học viên:
Thời lượng:  phút
TRẮC NGHIỆM
CÂU HỎI 1:
Tại object_spawn, Làm sao để tạo nhiều kẻ địch khi alarm[0] được gọi?
A.
Sử dụng câu lệnh tạo kẻ địch nhiều lần
B.
Sử dụng vòng lặp while và đưa câu lệnh tạo kẻ địch vào trong đó
C.
Tạo Kẻ địch, sau đó đặt lại alarm[0]
D.
Cả A và B đều đúng
Đáp án đúng là:
CÂU HỎI 2:
Hàm sau đây sẽ làm gì? (0.5 đ)
A.
Tạo obj_fish ở lớp “Instances”, tại vị trí x ngẫu nhiên từ 100 đến 700, y bằng 0
B.
Tạo obj_fish ở lớp “_yrandom”, tại vị trí x bằng 0, y ngẫu nhiên từ 100 đến 700
C.
Tạo obj_fish ở lớp “Instances”, tại vị trí x bằng 0, y ngẫu nhiên từ 100 đến 700
D.
Tạo obj_fish ở lớp “Instances”, tại vị trí x bằng 100, y bằng 700
Đáp án đúng là:
CÂU HỎI 3:
Chạy câu lệnh sau, kết quả của “k” là gì? (0.5 đ)
A.
3
B.
8
C.
16
D.
1
Đáp án đúng là:
CÂU HỎI 4:
Điểm khác biệt khi sử dụng hspeed, vspeed khi di chuyển thay vì speed và direction là gì?
A.
Không khác biệt, chỉ là cách sử dụng khác
B.
Tốc độ theo chiều ngang (hspeed) và tốc độ theo chiều dọc (vspeed) không ảnh hưởng đến nhau khi tương tác, do đó có thể tạo các hướng di chuyển chéo linh hoạt, speed và direction chỉ có thể di chuyển cụ thể theo direction cho trước
C.
Tốc độ theo chiều ngang (hspeed) và tốc độ theo chiều dọc (vspeed) có bị ảnh hướng theo công thức: khi hspeed tăng thì vspeed tăng và ngược lại. Đối với speed và direction thì chỉ quan trọng direction là hướng nào để di chuyển
D.
Cả B và C đều đúng
Đáp án đúng là:
CÂU HỎI 5:
Trong sự kiện step, biến _left có giá trị là bao nhiêu khi ta nhấn phím “A”?
A.
0
B.
1
C.
-1
D.
không có đáp án đúng
Đáp án đúng là:
CÂU HỎI 6:
Trong bài học, tại sao hspeed = _right - _left?
A.
Vì càng sang phải, y càng giảm
B.
Vì càng sang phải, y càng tăng
C.
Vì càng sang phải, x càng tăng
D.
Vì càng sang phải, x càng giảm
Đáp án đúng là:
CÂU HỎI 7:
Vì sao lại sử dụng hàm tự tạo?
A.
Để code gọn hơn, có ý nghĩa
B.
Để tái sử dụng nhiều nơi khi cần thiết mà không cần copy một đoạn code liên tục
C.
Cả A và B đều sai
D.
Cả A và B đều đúng
Đáp án đúng là:
CÂU HỎI 8:
Khởi tạo hàm là làm gì?
A.
Khởi tạo để định nghĩa các câu lệnh sẽ chạy khi hàm được sử dụng
B.
Khởi tạo hàm để sử dụng hàm đó tại chỗ chúng ta cần
C.
Khởi tạo hàm là viết các câu lệnh chạy trong sự kiện step
D
Không có đáp án đúng
Đáp án đúng là:
CÂU HỎI 9:
Sử dụng  hàm là làm gì?
A.
Là gọi hàm để sử dụng, các câu lệnh ở phần định nghĩa hàm sẽ không được thực thi
B.
Là bỏ qua đoạn code gọi hàm để chạy đoạn code bên dưới
C.
Là định nghĩa hàm, viết các câu lệnh cần chạy
D.
Là gọi hàm để sử dụng, các câu lệnh ở phần định nghĩa hàm sẽ được thực thi
Đáp án đúng là:
CÂU HỎI 10:
Trong bài học, hàm nên được viết ở đâu?
A.
Sự kiện create
B.
Sự kiện step
C.
Script
D.
Note
Đáp án đúng là:
THỰC HÀNH
Đề bài
Tải tài nguyên về máy và lập trình theo yêu cầu sau:
lập trình cho người chơi di chuyển bằng code (khuyến khích sau khi làm xong thì đưa ra một hàm riêng) (2 đ)
Tạo nhiều kẻ địch đi từ trái sang phải, hoặc trên xuống dưới hoặc bất cứ hướng nào (2 đ)
khi người chơi chạm kẻ thù thì thua hoặc restart game (có hàm sẵn của gamemaker là game_end() hoặc game_restart() ) (1 đ)
Material
Homework 1.yyz - Google Drive');
INSERT INTO homework_assignments (id, course_code, course_name, session_number, title, source_file, problem_text) VALUES ('GI-03', 'GI', 'Coding - Game Creator', 3, '', '[GI - Homework] Buổi 3.docx', 'BUỔI 3: Cấu trúc điều kiện switch case
Bộ môn: Game Maker
Năm môn: Game Maker - Intensive
Độ tuổi học viên:
Thời lượng:  phút
TRẮC NGHIỆM
CÂU HỎI 1:
Chức năng của hàm là làm gì?
A.
Để tóm gọn các đoạn lệnh nào đó
B.
Để có thể tái sử dụng một đoạn lệnh ở nhiều nơi
C.
Để các đoạn code dễ tổ chức, có ý nghĩa hơn
D.
Tất cả đáp án đều đúng
Đáp án đúng là:
CÂU HỎI 2:
Trong sự kiện step, đoạn lệnh sau có nghĩa gì?
A.
Di chuyển lên xuống
B.
Di chuyển trái phải
C.
Di chuyển cả 4 phía
D.
Không hoạt động được
Đáp án đúng là:
CÂU HỎI 3:
Biết tại create, trangthai = 1, trong sự kiện step có đoạn code sau, hỏi vật sẽ di chuyển như thế nào?
A.
Đi lên
B.
Đi xuống
C.
Sang trái
D.
Sang phải
Đáp án đúng là:
CÂU HỎI 4:
Biết trong sự kiện create, trangthai = 0, hỏi biến a có giá trị là bao nhiêu nếu đoạn code sau được thực hiện bên sự kiện step?
A.
4
B.
6
C.
8
D.
Không có đáp án đúng
Đáp án đúng là:
CÂU HỎI 5:
Tại sao nên lập trình trạng thái cho nhân vật?
A.
Tránh việc tạo thêm các object, giảm lượng tài nguyên sử dụng
B.
Không có tác dụng, chỉ làm phức tạp thêm
C.
Tránh việc tạo thêm các sprite không cần thiết
D.
Cả B và C đều đúng
Đáp án đúng là:
CÂU HỎI 6:
Cho biết sau vòng lặp while này, câu lệnh bên trong được thực hiện mấy lần?
A.
1
B.
2
C.
3
D.
Vô tận
Đáp án đúng là:
CÂU HỎI 7:
Cho biết sau vòng lặp while này, câu lệnh bên trong được thực hiện mấy lần? (lưu ý i = i + 2)
A.
0
B.
1
C.
3
D.
Vô tận
Đáp án đúng là:
CÂU HỎI 8:
Cho biết trang phục của nhân vật là gì sau câu lệnh này, biết trong create, trangthai = 1?
A.
spr_player
B.
spr_player_jump
C.
Noone (không có trang phục)
D
Lỗi!
Đáp án đúng là:
CÂU HỎI 9:
Biết bên create, trangthai = 1, khung hình hiện tại đang chạm với tưởng, hỏi hiện tại nhân vật ở trang phục nào?
A.
spr_player
B.
spr_player_jump
C.
Noone (không có trang phục)
D.
Lỗi!
Đáp án đúng là:
CÂU HỎI 10:
Các câu hỏi khi lập trình trạng thái cho nhân vật
A.
Hành động trong các trạng thái là gì?
B.
Điều kiện chuyển sang trạng thái là gì?
C.
Trước khi chuyển trạng thái cần làm gì không?
D.
Tất cả đáp án trên
Đáp án đúng là:
THỰC HÀNH
Câu 1
Em hãy nêu ý nghĩa của lập trình theo trạng thái
Câu 2
‘
Hướng dẫn
Các bạn hãy lập trình nhân vật như sau:
Có 2 trạng thái, di chuyển và thua
Chuyển sprite theo hành động (đứng im, chạy, nhảy, thua)
Trải nghiệm thử game: Link
Nhân vật di chuyển với AD, nhảy bằng W, R để restart game
Material : Homework3.yyz - Google Drive
Khi mở material, các bạn vào obj_player, và bắt đầu lập trình tại sự kiện step!');
INSERT INTO homework_assignments (id, course_code, course_name, session_number, title, source_file, problem_text) VALUES ('PTB-03', 'PTB', 'Coding - App Producer', 3, '', '[PTB - Homework] Buổi 03.docx', 'HOMEWORK BUỔI 3
Tính toán toán tử
Bộ môn: Coding
Năm môn: App Producer - Basic
Độ tuổi học viên: 11 - 13 Tuổi
Thời lượng: 60 phút
TRẮC NGHIỆM
CÂU HỎI 1:
Thứ tự ưu tiên của các phép tính:
A.
+  -  * // % **
B.
* / // % + - **
C.
** +  -  * // %
D.
** * / // % + -
Đáp án đúng là: D
CÂU HỎI 2:
Kết quả của phép tính nào sẽ trả về giá trị 2
A.
6/3
B.
7//3
C.
7%5
D.
Cả 3 đáp án trên
Đáp án đúng là: D
CÂU HỎI 3:
Kết quả in ra màn hình câu lệnh sau:
print((16-13//4)%
A.
1
B.
2
C.
3
D.
4
Đáp án đúng là: A
CÂU HỎI 4:
Kết quả in ra màn hình câu lệnh sau:
A.
Hello world!Hello world!
B.
Hello world!
C.
Hello world!2
D.
Chương trình lỗi
Đáp án đúng là: A
CÂU HỎI 5:
Kết quả của biểu thức sau:
A.
64
B.
256
C.
123
D.
12
Đáp án đúng là: B
CÂU HỎI 6:
Đâu là các phép so sánh trong Python
A.
>, =, <
B.
>, =, !=
C.
>, ==, <=, !=
D.
>, =, <=, !=
Đáp án đúng là: C
CÂU HỎI 7:
Kết quả in ra màn hình của đoạn chương trình sau:
a = 5
b = 10
c = a*a + b*b <= 100
print(c)
A.
True
B.
False
C.
Chương trình lỗi
Đáp án đúng là: A
CÂU HỎI 8:
Kết quả in ra màn hình của đoạn chương trình sau:
a = 5
b = 10
c = (a < b) and (a+5 != b)
d = not (a*a + b*b <= 100)
e = (3*a > b) or (2*a == b)
print(c, d, e)
A.
False False True
B.
True False False
C.
False True False
D.
False True True
Đáp án đúng là: D
CÂU HỎI 9:
Biểu thức nào trả về quả True?
A.
B.
C.
D.
Cả A và C đều đúng
Đáp án đúng là: D
CÂU HỎI 10:
Kết quả in ra màn hình của đoạn chương trình sau:
True
B.
False
C.
Chương trình lỗi
Đáp án đúng là: C
THỰC HÀNH
CÂU 1:
Thầy giáo mang kẹo làm quà cho cả lớp nhân dịp lớp có kết quả kiểm tra tốt. Túi kẹo có n viên và lớp có m học sinh. Số kẹo được chia đều cho tất cả học sinh trong lớp.
Viết chương trình: Nhập n và m vào từ bàn phím, đưa ra màn hình số kẹo mỗi học sinh nhận được và số kẹo còn thừa sau khi chia.
HƯỚNG DẪN:
CÂU 2:
Viết chương trình nhập vào một số nguyên s là số giây cần xử lý. Hãy đổi số giây cho trước lần lượt thành số giờ, số phút, số giây và in kết quả ra màn hình.
Gợi ý: Sử dụng các phép toán chia lấy nguyên và chia lấy số dư với cách chuyển đổi sau:
- 1 giờ = 3 600 giây
- 1 phút = 60 giây
HƯỚNG DẪN:');
INSERT INTO homework_assignments (id, course_code, course_name, session_number, title, source_file, problem_text) VALUES ('PTB-07', 'PTB', 'Coding - App Producer', 7, '', '[PTB - Homework] Buổi 07.docx', 'HOMEWORK BUỔI 7
Vòng lặp vô hạn: Lặp đến khi nào?
Bộ môn: Coding
Năm môn: App Producer - Basic
Độ tuổi học viên: 11 - 13 Tuổi
Thời lượng: 60 phút
TRẮC NGHIỆM
CÂU HỎI 1:
Vòng lặp while được sử dụng để thực hiện một khối mã cho đến khi điều kiện kiểm tra trở thành _______.
A.
Đúng
B.
Sai
Đáp án đúng là: B
CÂU HỎI 2:
Hoạt động nào sau đây lặp lại với số lần chưa biết trước?
A.
Học bài cho đến khi thuộc bài
B.
Một ngày tắm hai lần
C.
Mỗi tuần đi nhà sách một lần
D.
Giải 10 bài tập trước khi đi ngủ
Đáp án đúng là: A
CÂU HỎI 3:
Cú pháp của vòng lặp while trong Python là:
A.
B.
C.
D.
Đáp án đúng là: B
CÂU HỎI 4:
Khi sử dụng vòng lặp while, cần đảm bảo rằng điều kiện kiểm tra sẽ trở thành False sau một số lần lặp để tránh _______.
A.
Vòng lặp vô hạn
B.
Vòng lặp chỉ thực hiện một lần
C.
Vòng lặp không được thực thi
D.
Vòng lặp tự động dừng
Đáp án đúng là: A
CÂU HỎI 5:
Vòng lặp while được dừng lại khi?
A.
˂Điều kiện˃ trả về End
B.
˂Điều kiện˃ trả về 0
C.
˂Điều kiện˃ trả về False
D.
˂Điều kiện˃ trả về True
Đáp án đúng là: C
CÂU HỎI 6:
Có thể sử dụng nhiều điều kiện trong vòng lặp while bằng cách sử dụng toán tử logic AND hoặc OR. Điều này đúng hay sai?
A.
Đúng
B.
Sai
Đáp án đúng là: A
CÂU HỎI 7:
Kết quả in ra màn hình câu lệnh sau:
i = 1
while i < 6:
print(i)
i += 1
A.
1 2 3 4 5
B.
1 2 3 4 5 6
C.
15
D.
21
Đáp án đúng là: A
CÂU HỎI 8:
Sau khi thực hiện đoạn chương trình sau trên giá trị của s là:
A.
15
B.
5
C.
9
D.
10
Đáp án đúng là: B
CÂU HỎI 9:
Trong trường hợp sau, vòng lặp while sẽ thực thi bao nhiêu lần?
A.
0 lần
B.
4 lần
C.
5 lần
D.
6 lần
Đáp án đúng là: C
CÂU HỎI 10:
Trong trường hợp sau, vòng lặp while sẽ thực thi bao nhiêu lần?
0 lần
B.
4 lần
C.
5 lần
D.
6 lần
Đáp án đúng là: C
THỰC HÀNH
CÂU 1:
Xây dựng chương trình nhập vào một số nguyên dương n. Hãy xử lý và xuất ra màn hình dãy số tăng dần bắt đầu từ 1 để tổng của dãy số vừa có thể lớn hơn n sao cho dãy số ngắn nhất.
HƯỚNG DẪN:
Dữ liệu vào: Số nguyên dương n
Dữ liệu ra: Dãy số ngắn nhất có tổng lớn hơn n bắt đầu từ 1
Thuật toán:
Bước 1: Nhập số nguyên dương n từ người dùng. (Lệnh input + int)
Bước 2: Khởi tạo biến sum và biến i bằng 0.
Bước 3: Cộng dồn biến i vào biến sum
Bước 4: Kiểm tra biến sum có lớn hơn n hay không, nếu có thì chuyển sang bước 6.
Bước 5: In giá trị i ra màn hình
Bước 6: Kết thúc
Sơ đồ khối:
CÂU 2:
Xây dựng chương trình tạo một biến password cho trước, hãy nhập vào các mật khẩu và kiểm tra mật khẩu vừa nhập có khớp với biến password cho trước hay không. Nếu mật khẩu vừa nhập khớp với biến password cho trước thì xuất ra màn hình thông báo "Đăng nhập thành công", ngược lại xuất ra màn hình "Mật khẩu không chính xác" và tiến hành nhập lại đến khi Đăng nhập thành công.
HƯỚNG DẪN:
Dữ liệu vào: Xâu ký tự
Dữ liệu ra: Thông báo xâu ký tự
Thuật toán:
Bước 1: Tạo và gán dữ liệu cho biến password
Bước 2: Nhập vào từ bàn phím mật khẩu
Bước 3: Kiểm tra mật khẩu vừa nhập có khớp với biến password hay không. Nếu có thì chuyển đến bước 5.
Bước 4: Xuất ra thông báo “Mật khẩu không chính xác” và nhập vào từ bàn phím mật khẩu, chuyển đến bước 3.
Bước 5: Xuất ra thông báo “Đăng nhập thành công”.
Sơ đồ khối:');
INSERT INTO homework_assignments (id, course_code, course_name, session_number, title, source_file, problem_text) VALUES ('PTB-12', 'PTB', 'Coding - App Producer', 12, '', '[PTB - Homework] Buổi 12.docx', 'HOMEWORK BUỔI 12
Hàm: Chia nhỏ công việc
Bộ môn: Coding
Năm môn: App Producer - Basic
Độ tuổi học viên: 11 - 13 Tuổi
Thời lượng: 60 phút
TRẮC NGHIỆM
CÂU HỎI 1:
Hàm trong Python được định nghĩa bằng từ khóa nào?
A.
def
B.
function
C.
define
D.
call
Đáp án đúng là: A
CÂU HỎI 2:
Cách tạo một hàm trong Python là gì?
A.
function my_function()
B.
def my_function()
C.
my_function = function()
D.
my_function = def()
Đáp án đúng là: B
CÂU HỎI 3:
Đâu là tên hợp lệ để đặt tên cho hàm:
A.
123Hello
B.
True
C.
SayHi
D.
class
Đáp án đúng là: C
CÂU HỎI 4:
Cú pháp gọi hàm trong chương trình
A.
tem_ham[]
B.
ten_ham{}
C.
ten_ham()
D.
tenham<>
Đáp án đúng là: C
CÂU HỎI 5:
Chọn câu trả lời đúng nhất: Hàm còn được gọi với tên gọi khác là gì?
A.
Khối lệnh
B.
Nhóm lệnh
C.
Chương trình con
D.
Chức năng
Đáp án đúng là: C
CÂU HỎI 6:
Biến cục bộ là gì:
A.
Là biến được khởi tạo và có phạm vi sử dụng bên trong hàm
B.
Là biến được khởi tạo và có phạm vi sử dụng toàn chương trình
C.
Là biến được khởi tạo ngoài hàm và sử dụng bất kì đâu bên trong chương trình
D.
Là biến được khởi tạo và không thay đổi giá trị trong suốt chương trình
Đáp án đúng là: A
CÂU HỎI 7:
Từ khoá global trong đoạn code sau dùng để:
a = 10
b = 5
def tinh_tong():
global b
b = 5
print(a+b)
A.
Khởi tạo một biến toàn cục bên trong hàm
B.
Khởi tạo một biến có kiểu dữ liệu global
C.
Khởi tạo một biến cục bộ
D.
Khởi tạo một biến không thể thay đổi giá trị trong chương trình
Đáp án đúng là: A
CÂU HỎI 8:
Kết quả in ra màn hình của đoạn chương trình sau là gì?
a = 10
b = 5
def tinh_tong():
b = 2
x = a + b
print(x)
tinh_tong()
A.
15
B.
17
C.
12
D.
Chương trình lỗi
Đáp án đúng là: C
CÂU HỎI 9:
Kết quả in ra màn hình cho đoạn câu lệnh sau:
A.
200 100
B.
100 200
C.
100 100
D.
200 200
Đáp án đúng là: A
CÂU HỎI 10:
Cách truyền tham số vào hàm trong Python là gì?
def my_function(param)
B.
def my_function = param
C.
def my_function < param
D.
def my_function : param
Đáp án đúng là: A
THỰC HÀNH
CÂU 1:
Viết một hàm có tham số truyền vào là một xâu ký tự. Hãy xử lý và hiển thị các bước tạo thành xâu ban đầu. Mỗi bước sẽ hiển thị một phần của xâu theo cấu trúc tăng dần
Ví dụ: Với xâu “MindX”, hàm sẽ in ra màn hình:
M
Mi
Min
Mind
MindX
HƯỚNG DẪN:
CÂU 2:
Viết một hàm có tham số truyền vào là một danh sách điểm số môn Tin học của An. Hãy xử lý và in ra màn hình điểm trung bình môn Tin học của An, trong đó điểm cuối cùng trong danh sách điểm có hệ số là 2.
Ví dụ: Danh sách điểm: 9 6 10 7
Trung bình điểm là: (9 + 6 + 10 + 2*7)/5 = 7.8
HƯỚNG DẪN:');
INSERT INTO homework_assignments (id, course_code, course_name, session_number, title, source_file, problem_text) VALUES ('PTB-02', 'PTB', 'Coding - App Producer', 2, '', '[PTB - Homework] Buổi 02.docx', 'HOMEWORK BUỔI 2
Sức mạnh của biến và kiểu dữ liệu
Bộ môn: Coding
Năm môn: App Producer - Basic
Độ tuổi học viên: 11 - 13 Tuổi
Thời lượng: 60 phút
TRẮC NGHIỆM
CÂU HỎI 1:
Dữ liệu được lưu trữ trong một biến không thể thay đổi khi chạy chương trình
A.
Đúng
B.
Sai
Đáp án đúng là: B
CÂU HỎI 2:
Trong Python, kiểu dữ liệu nào sau đây được sử dụng để lưu trữ các số thực?
A.
int
B.
float
C.
real
D.
number
Đáp án đúng là: B
CÂU HỎI 3:
Để gán giá trị cho một biến trong Python, câu lệnh nào sau đây là đúng?
A.
size 35;
B.
class := 7
C.
age = 13
D.
Tất cả đều đúng
Đáp án đúng là: C
CÂU HỎI 4:
Đâu là một biến hợp lệ trong Python
A.
123abc
B.
print
C.
the_number
D.
My class
Đáp án đúng là: C
CÂU HỎI 5:
Kết quả hiển thị của đoạn chương trình sau:
A.
class ˂float˃
B.
class ˂int˃
C.
class ˂str˃
D.
class ˂bool˃
Đáp án đúng là: A
CÂU HỎI 6:
Giá trị của kiểu dữ liệu của biến n là ?
A.
integer
B.
string
C.
float
D.
boolean
Đáp án đúng là: B
CÂU HỎI 7:
Dữ liệu nhập từ bàn phím bằng câu lệnh input() có dạng gì?
A.
Xâu kí tự
B.
Số nguyên
C.
Số thực
D.
Boolean
Đáp án đúng là: A
CÂU HỎI 8:
Cách nhập từ bàn phím một số nguyên
A.
Dùng 2 câu lệnh input và int:
B.
Lồng 2 câu lệnh input và int:
C.
Cả 2 đáp án đều đúng
D.
Cả 2 đáp án đều sai
Đáp án đúng là: C
CÂU HỎI 9:
Cho đoạn chương trình sau: Kết quả của biến a là gì?
A.
"15.5"
B.
“15”
C.
“10 + 5.5”
D.
Chương trình lỗi
Đáp án đúng là: A
CÂU HỎI 10:
Cho đoạn chương trình sau: Kết quả của biến a là gì
2
B.
3
C.
2.5
D.
Chương trình lỗi
Đáp án đúng là: D
THỰC HÀNH
CÂU 1:
Viết chương trình tạo 2 biến số d, r là độ dài chiều dài và chiều rộng của hình chữ nhật, tính và đưa ra màn hình:
- Chu vi hình chữ nhật
- Diện tích hình chữ nhật
HƯỚNG DẪN:
CÂU 2:
Viết chương trình tạo và gán giá trị cho 2 biến số a và b. Hãy xử lý và xuất ra màn hình kết quả của các phép tính a và b:
Tổng
Hiệu
Tích
Thương
HƯỚNG DẪN:
Khai báo và gán giá trị cho hai biến a và b (ví dụ: a = 15).
Thực hiện các phép tính cơ bản (+, -, *, /) và lưu kết quả vào các biến mới (ví dụ: tong = a + b).
Sử dụng lệnh print() để in kết quả của các biến ra màn hình, kèm theo mô tả rõ ràng.
Lặp lại bước 2 và 3 cho tất cả các phép tính được yêu cầu.');
INSERT INTO homework_assignments (id, course_code, course_name, session_number, title, source_file, problem_text) VALUES ('PTB-11', 'PTB', 'Coding - App Producer', 11, '', '[PTB - Homework] Buổi 11.docx', 'HOMEWORK BUỔI 11
Xâu ký tự
Bộ môn: Coding
Năm môn: App Producer - Basic
Độ tuổi học viên: 11 - 13 Tuổi
Thời lượng: 60 phút
TRẮC NGHIỆM
CÂU HỎI 1:
Xâu rỗng là xâu có độ dài bằng:
A.
1
B.
-1
C.
0
D.
-∞
Đáp án đúng là: C
CÂU HỎI 2:
Để biết độ dài của xâu s ta dùng lệnh:
A.
str(s)
B.
len(s)
C.
length(s)
D.
s.len()
Đáp án đúng là: B
CÂU HỎI 3:
Giá trị của result trong đoạn code sau là:
n = 10
s1= ‘MindX Technology School’
s2= ’ndX’
result = s2 in s1
A.
False
B.
True
C.
2
D.
MindX
Đáp án đúng là: B
CÂU HỎI 4:
Để khởi tạo xâu s rỗng ta dùng lệnh:
A.
s= ''0''
B.
s= ""
C.
s= []
D.
len(s) = 0
Đáp án đúng là: B
CÂU HỎI 5:
Lệnh để lấy kí tự cuối cùng của xâu S là:
A.
S[n]
B.
S[len(S)]
C.
S[len(S)-1]
D.
S.len(S)]
Đáp án đúng là: C
CÂU HỎI 6:
Cho xâu s= ''ab bc cd 123 456 00''. Lệnh s.find(''c'') cho kết quả là:
A.
2
B.
3
C.
4
D.
5
Đáp án đúng là: C
CÂU HỎI 7:
Kết quả in ra màn hình đoạn chương trình sau:
s = “0123456789”
t = “”
for i in range(len(s)):
t = s[i] + t
print(t)
A.
‘02468’
B.
‘13579’
C.
‘0123456789’
D.
‘9876543210’
Đáp án đúng là: D
CÂU HỎI 8:
Sau khi chạy chương trình sau, kết quả hiển thị trên màn hình là gì?
s = ‘Chúc em thi tốt’
a = s.split()
print(a)
A.
Chúc em thi tốt
B.
Chúc, em, thi, tốt
C.
[‘Chúc’, ’em’, ‘thi’, ‘tốt’]
D.
S
Đáp án đúng là: C
CÂU HỎI 9:
Cách nối hai xâu lại với nhau trong Python là gì?
A.
s1 + s2
B.
s1.append(s2)
C.
s1.extend(s2)
D.
s1.concat(s2)
Đáp án đúng là: A
CÂU HỎI 10:
Cách thay thế một ký tự trong xâu bằng một ký tự khác trong Python là gì?
s.replace(old, new)
B.
replace(s, old, new)
C.
s.substitute(old, new)
D.
substitute(s, old, new)
Đáp án đúng là: A
THỰC HÀNH
CÂU 1:
Viết chương trình nhập từ bàn phím xâu s gồm ngày tháng với định dạng dd/mm/yyyy, trong đó dd là hai kí tự chỉ ngày, mm là hai kí tự chỉ tháng, yyyy là bốn chỉ tự chỉ năm. Hãy xử lý và đưa ra màn hình ngày, tháng, năm dưới dạng xâu "Ngày dd tháng mm năm yyyy".
HƯỚNG DẪN:
CÂU 2:
Viết chương trình nhập vào một danh sách điểm số, mỗi điểm được cách nhau bởi một dấu khoảng trắng. Hãy kiểm tra xem trong danh sách điểm số vừa nhập có tồn tại điểm 10 hay không, nếu có thì in ra số lượng điểm 10, nếu không thì xuất ra màn hình thông báo "Bạn chưa có điểm 10".
HƯỚNG DẪN:');
INSERT INTO homework_assignments (id, course_code, course_name, session_number, title, source_file, problem_text) VALUES ('PTB-01', 'PTB', 'Coding - App Producer', 1, '', '[PTB - Homework] Buổi 01.docx', 'HOMEWORK BUỔI 1:
Thế giới ngôn ngữ máy và xứ Python kỳ diệu
Bộ môn: Coding
Năm môn: App Producer - Basic
Độ tuổi học viên: 11 - 13 Tuổi
Thời lượng: 60 phút
TRẮC NGHIỆM
CÂU HỎI 1:
Ngôn ngữ lập trình là gì?
A.
Ngôn ngữ khoa học
B.
Ngôn ngữ tự nhiên
C.
Ngôn ngữ giao tiếp
D.
Ngôn ngữ để viết chương trình
Đáp án đúng là: D
CÂU HỎI 2:
Ngôn ngữ máy là gì?
A.
Là bất cứ ngôn ngữ lập trình nào mà có thể mô tả thuật toán để giao cho máy tính thực hiện
B.
Là ngôn ngữ duy nhất mà máy tính có thể hiểu và thực hiện được
C.
Là ngôn ngữ gần với ngôn ngữ tự nhiên, có tính độc lập cao và không phụ thuộc vào các loại máy
D.
Phương án khác
Đáp án đúng là: B
CÂU HỎI 3:
Ngôn ngữ lập trình bậc cao là gì?
A.
Là ngôn ngữ duy nhất mà máy tính có thể hiểu và thực hiện được
B.
Là ngôn ngữ gần với ngôn ngữ tự nhiên, có tính độc lập cao và không phụ thuộc vào các loại máy
C.
Là ngôn ngữ phổ biến để giao tiếp giữa người với người
D.
Là ngôn ngữ không sử dụng bảng chữ cái Latinh (a, b, c,...)
Đáp án đúng là: B
CÂU HỎI 4:
Mã nhị phân sau khi chuyển đổi từ số 56 là:
A.
111000
B.
000111
C.
11000
D.
101000
Đáp án đúng là: A
CÂU HỎI 5:
Câu lệnh in ra màn hình trong Python là
A.
pint()
B.
print()
C.
show()
D.
output()
Đáp án đúng là: B
CÂU HỎI 6:
Câu lệnh nhập vào từ bàn phím trong Python là
A.
input()
B.
keypress()
C.
show()
D.
output()
Đáp án đúng là: A
CÂU HỎI 7:
Kết quả in ra màn hình của câu lệnh sau:
A.
7x2
B.
14
C.
Chương trình lỗi
D.
Cả A và B đều đúng
Đáp án đúng là: A
CÂU HỎI 8:
Phần mở rộng của file Python là gì?
A.
.docx
B.
.txt
C.
.python
D.
.py
Đáp án đúng là: D
CÂU HỎI 9:
Viết câu lệnh in ra màn hình dòng chữ: "Học lập trình với Python" (Không có dấu nháy kép ")
Đáp án đúng là: print("Học lập trình với Python") hoặc print(‘Học lập trình với Python’)
CÂU HỎI 10:
Viết câu lệnh in ra màn hình kết quả của phép toán 12 x 4 với định dạng:
Đáp án đúng là: print("12 x 4 = ", 12*4)
THỰC HÀNH
CÂU 1:
Viết chương trình Python sử dụng ký tự * để vẽ tam giác dạng như sau:
HƯỚNG DẪN:
CÂU 2:
Viết chương trình Python sử dụng câu lệnh input() để nhập thông tin cá nhân của em. Yêu cầu tối thiểu phải có các nội dung như Họ và tên, ngày sinh, quê quán, sở thích.
HƯỚNG DẪN:');
INSERT INTO homework_assignments (id, course_code, course_name, session_number, title, source_file, problem_text) VALUES ('PTB-10', 'PTB', 'Coding - App Producer', 10, '', '[PTB - Homework] Buổi 10.docx', 'HOMEWORK BUỔI 10
Danh sách và hơn thế nữa
Bộ môn: Coding
Năm môn: App Producer - Basic
Độ tuổi học viên: 11 - 13 Tuổi
Thời lượng: 60 phút
TRẮC NGHIỆM
CÂU HỎI 1:
Để khởi tạo danh sách a có 3 phần tử 10, 20, 30, câu lệnh nào sau đây là đúng?
A.
a = (10,20,30)
B.
a = {10,20,30}
C.
a = [10,20,30]
D.
a = 10,20,30
Đáp án đúng là: C
CÂU HỎI 2:
Câu lệnh khởi tạo danh sách nào là không hợp lệ?
A.
a = ["", 1, True]
B.
age = [0, -1, 4]
C.
class = ["7A1", "7A2", "7A3"]
D.
KhongCoGi = []
Đáp án đúng là: C
CÂU HỎI 3:
Để xuất phần tử đầu tiên trong danh sách a, câu lệnh nào sau đây là đúng?
A.
print(a[1])
B.
print(a[0])
C.
print(a0)
D.
print(a1)
Đáp án đúng là: B
CÂU HỎI 4:
Điền vào chỗ trống: Để truy cập đến từng phần tử trong danh sách, ta sử dụng ____ của các phần tử.
A.
vị trí
B.
kiểu dữ liệu
C.
giá trị
D.
chỉ số
Đáp án đúng là: D
CÂU HỎI 5:
Đâu là cách thức truy cập từng phần tử trong mảng và xuất ra màn hình:
A.
B.
C.
D.
Đáp án đúng là: D
CÂU HỎI 6:
Lệnh nào được sử dụng để thêm một phần tử vào cuối danh sách?
A.
append()
B.
insert()
C.
extend()
D.
add()
Đáp án đúng là: A
CÂU HỎI 7:
Để thêm một phần tử vào danh sách tại vị trí tuỳ chọn, ta sử dụng lệnh nào?
A.
append()
B.
insert()
C.
extend()
D.
add()
Đáp án đúng là: B
CÂU HỎI 8:
Để xóa tất cả các phần tử trong danh sách A, lệnh nào sau đây là đúng?
A.
clear(0, len(A))
B.
clear(A)
C.
A.clear()
D.
A.clear(all)
Đáp án đúng là: C
CÂU HỎI 9:
Để lấy ra phần tử cuối cùng trong danh sách A và xóa nó khỏi danh sách, lệnh nào sau đây là đúng?
A.
x=A.pop()
B.
x=pop(A)
C.
x=A[len(A)]
D.
x=A[len(A)-1]
Đáp án đúng là: A
CÂU HỎI 10:
Để sắp xếp danh sách A theo thứ tự tăng dần, lệnh nào sau đây là đúng?
reverse(A)
B.
A.reverse()
C.
A.sort()
D.
sort(A)
Đáp án đúng là: C
THỰC HÀNH
ĐỀ BÀI
Viết chương trình nhập vào một số nguyên dương n là số bài kiểm tra mà em đã làm, nhập n số tiếp lần lượt là điểm số của em cho các bài kiểm tra tương ứng. Hãy:
1. Sắp xếp danh sách điểm số theo chiều tăng dần
2. Xoá số điểm nhỏ nhất (Nếu có hai số điểm nhỏ nhất thì xoá cả hai)
3. Xuất danh sách điểm sau khi đã xử lý yêu cầu 1 và 2
4. Đếm số lượng điểm lớn hơn hoặc bằng 8 và xuất ra màn hình
HƯỚNG DẪN:');
INSERT INTO homework_assignments (id, course_code, course_name, session_number, title, source_file, problem_text) VALUES ('PTB-04', 'PTB', 'Coding - App Producer', 4, '', '[PTB - Homework] Buổi 04.docx', 'HOMEWORK BUỔI 4
Rẽ nhánh bằng câu điều kiện
Bộ môn: Coding
Năm môn: App Producer - Basic
Độ tuổi học viên: 11 - 13 Tuổi
Thời lượng: 60 phút
TRẮC NGHIỆM
CÂU HỎI 1:
Trong câu lệnh rẽ nhánh if, câu lệnh được thực hiện khi nào?
A.
Khi ˂Điều kiện˃ đúng
B.
Khi ˂Điều kiện˃ sai
C.
Khi ˂Điều kiện˃ == 0
D.
Khi chương trình lỗi
Đáp án đúng là: A
CÂU HỎI 2:
Trong quy tắc vẽ lưu đồ thuật toán, ký hiệu hình elip có chức năng là gì?
A.
Thể hiện thao tác so sánh
B.
Thể hiện các phép tính toán
C.
Thể hiện điểm bắt đầu, kết thúc
D.
Không nằm trong quy tắc vẽ lưu đồ thuật toán
Đáp án đúng là: C
CÂU HỎI 3:
Đâu là cú pháp của câu điều kiện:
A.
if <Điều kiện>
<Khối lệnh>
else
<Khối lệnh>
B.
if <Điều kiện>
<Khối lệnh>
C.
if <Điều kiện>:
<Khối lệnh>
else:
<Khối lệnh>
D.
if <Điều kiện>:
then:
<Khối lệnh>
else
<Khối lệnh>
Đáp án đúng là: C
CÂU HỎI 4:
Kết quả in ra màn hình của khối lệnh sau:
a = 3
b = 7
c = 12
if not a+b<c:
print(‘Condition 1’)
elif a*b < b+c:
print(‘Condition 2’)
else:
print(‘Condition 3’)
A.
Condition 1
B.
Condition 2
C.
Condition 3
D.
Không có kết quả in ra màn hình
Đáp án đúng là: C
CÂU HỎI 5:
Đâu là câu điều kiện kiểm tra số n có chia hết cho 7 hay không?
A.
B.
C.
D.
Đáp án đúng là: C
CÂU HỎI 6:
Từ khóa nào được sử dụng để kiểm tra một điều kiện thay thế nếu điều kiện if đầu tiên không đúng?
A.
elseif
B.
else if
C.
elif
D.
ifelse
Đáp án đúng là: C
CÂU HỎI 7:
Từ khóa nào được sử dụng để xử lý trường hợp khi không có điều kiện nào ở trên đúng?
A.
otherwise
B.
default
C.
else
D.
none
Đáp án đúng là: C
CÂU HỎI 8:
Kết quả của đoạn mã sau là gì?
A.
x is greater than 8
B.
x is not greater than 8
C.
Không có gì in ra màn hình
D.
Error
Đáp án đúng là: A
CÂU HỎI 9:
Cú pháp nào là đúng để kiểm tra xem biến y có chia hết cho 3 và 5 hay không?
A.
if y % 3 and y % 5:
B.
if y % 3 = 0 and y % 5 = 0
C.
if y // 3 == 0 and y // 5 == 0
D.
if y % 3 == 0 and y % 5 == 0
Đáp án đúng là: D
CÂU HỎI 10:
Từ khóa nào được sử dụng để kết thúc khối điều kiện if trong Python?
end
B.
endif
C.
}
D.
Không có từ khoá kết thúc
Đáp án đúng là: D
THỰC HÀNH
CÂU 1:
Viết chương trình nhập vào hai số nguyên dương a và b là đại diện cho a chiếc kẹo và b em bé. Hãy kiểm tra xem a chiếc kẹo có chia đều được cho b em bé hay không và thông báo ra màn hình "Có" hoặc "Không".
HƯỚNG DẪN:
CÂU 2:
An có hai người bạn là Minh và Lan, ba người bạn đang so sánh  ai cao nhất. Em hãy viết chương trình nhập vào chiều cao của An, Minh và Lan, xử lý và xuất ra màn hình người cao nhất trong 3 bạn nhé!
HƯỚNG DẪN:');
INSERT INTO homework_assignments (id, course_code, course_name, session_number, title, source_file, problem_text) VALUES ('PTB-13', 'PTB', 'Coding - App Producer', 13, '', '[PTB - Homework] Buổi 13.docx', 'HOMEWORK BUỔI 13
Hàm với giá trị mang lại
Bộ môn: Coding
Năm môn: App Producer - Basic
Độ tuổi học viên: 11 - 13 Tuổi
Thời lượng: 60 phút
TRẮC NGHIỆM
CÂU HỎI 1:
Giá trị trả về của một hàm được xác định bằng từ khóa nào?
A.
define
B.
function
C.
def
D.
return
Đáp án đúng là: D
CÂU HỎI 2:
Hàm trả về căn bậc hai của một số từ thư viện math là gì?
A.
lower()
B.
abs()
C.
pow()
D.
sqrt()
Đáp án đúng là: D
CÂU HỎI 3:
Hàm upper() của thư viện string có chức năng gì?
A.
Đảo ngược các ký tự trong xâu
B.
Tăng giá trị của biến lên một lượng nhất định
C.
Trả về xâu với tất cả các chữ cái đều được in hoa
D.
Hàm chưa được định nghĩa
Đáp án đúng là: C
CÂU HỎI 4:
Hàm có giá trị trả về trong Python có thể được gán cho:
A.
Biến
B.
Chuỗi
C.
Danh sách
D.
Tất cả các phương án trên
Đáp án đúng là: D
CÂU HỎI 5:
Đâu là một hàm không được dựng sẵn trong Python
A.
sum()
B.
gcd()
C.
average()
D.
Tất cả các phương án trên
Đáp án đúng là: C
CÂU HỎI 6:
Chọn đáp án đúng nhất: Hàm func dùng để?
def func(ls):
total = 0
for i in range(len(ls)):
if ls[i]%2==0:
total += l[i]
return total
A.
Trả về số lượng các số chẵn có trong danh sách
B.
Trả về số lượng các số chẵn có trong danh sách và xuất kết quả ra màn hình
C.
Trả về giá trị tổng các số chẵn có trong danh sách
D.
Trả về giá trị tổng các số chẵn có trong danh sách và xuất kết quả ra màn hình
Đáp án đúng là: C
CÂU HỎI 7:
Kết quả in ra màn hình của đoạn chương trình sau:
def tinhtien(so_luong, don_gia):
return so_luong*don_gia
tong = tinhtien(3, 2000) + tinhtien(1, 5000)
print(tong)
A.
6000
B.
11000
C.
16000
D.
Chương trình lỗi
Đáp án đúng là: B
CÂU HỎI 8:
Chương trình sau khi được thực thi sẽ xuất ra màn hình kết quả gì?
A.
4
B.
2
C.
16
D.
Chương trình lỗi
Đáp án đúng là: C
CÂU HỎI 9:
Từ khoá để nhập thư viện vào chương trình Python?
A.
import
B.
export
C.
add
D.
from
Đáp án đúng là: A
CÂU HỎI 10:
Cho hàm my_function như sau:
Kết quả trả về khi gọi hàm là gì?
None
B.
0
C.
False
D.
Error
Đáp án đúng là: A
THỰC HÀNH
CÂU 1:
Xây dựng một phần mềm quản lý điểm số học tập với các chức năng sau, mỗi chức năng tương ứng với một hàm.
1. Tính trung bình cộng các số điểm
2. Tìm ra số điểm lớn thứ hai trong danh sách điểm
3. Kiểm tra danh sách điểm có điểm dưới trung bình (< 5) hay không. Nếu có, cải thiện chúng thành 9.
Hãy giúp xây dựng các hàm trả về dữ liệu tương ứng với từng chức năng trong phần mềm quản lý điểm.
HƯỚNG DẪN:
def tinh_trung_binh(diem):
if not diem:
return 0
tong_diem = sum(diem)
trung_binh = tong_diem / len(diem)
return trung_binh
def tim_diem_lon_thu_hai(diem):
sorted_diem = sorted(diem, reverse=True)
max = sorted_diem[0]
result = sorted_diem[1]
for d in sorted_diem:
if d < max:
return d
return result
def cai_thien_diem_duoi_tb(diem):
for i in range(len(diem)):
if (diem[i] < 5):
diem[i] = 9
return diem
n = int(input("Nhập số lượng cột điểm: "))
danh_sach_diem = []
for i in range(n):
diem = float(input("Nhập điểm số " +str(i) + ":"))
danh_sach_diem.append(diem)
# Chức năng 1: Tính trung bình cộng các cột điểm
trung_binh= tinh_trung_binh(danh_sach_diem)
print("Trung bình cộng các cột điểm:", trung_binh)
# Chức năng 2: Tìm số điểm lớn thứ hai
diem_lon_thu_hai = tim_diem_lon_thu_hai(danh_sach_diem)
print("Số điểm lớn thứ hai:", diem_lon_thu_hai)
# Chức năng 3: Cải thiện các điểm dưới TB thành 9
diem_cai_thien = cai_thien_diem_duoi_tb(danh_sach_diem)
print("Danh sách điểm sau khi cải thiện các điểm dưới 6:")
for d in diem_cai_thien:
print(d)');
INSERT INTO homework_assignments (id, course_code, course_name, session_number, title, source_file, problem_text) VALUES ('PTB-06', 'PTB', 'Coding - App Producer', 6, '', '[PTB - Homework] Buổi 06.docx', 'HOMEWORK BUỔI 6
Vòng lặp hữu hạn: Lặp bao nhiêu lần?
Bộ môn: Coding
Năm môn: App Producer - Basic
Độ tuổi học viên: 11 - 13 Tuổi
Thời lượng: 60 phút
TRẮC NGHIỆM
CÂU HỎI 1:
Vòng lặp for trong Python được sử dụng để làm gì?
A.
Thực hiện một đoạn mã một lần
B.
Thực hiện lặp lại một đoạn mã với số lần không biết trước
C.
Thực hiện lặp lại một đoạn mã với số lần biết trước
D.
Thực hiện lặp lại một đoạn mã 4 lần
Đáp án đúng là: C
CÂU HỎI 2:
Cú pháp nào được sử dụng để tạo một vòng lặp for trong Python?
A.
for ˂biến đếm˃ in range(˂start˃, ˂end˃, ˂step˃):
B.
for ˂biến đếm˃ = ˂start˃ to ˂end˃:
C.
for (int ˂biến đếm˃ = 0; i < ˂end˃; ˂step˃):
D.
for ˂biến đếm˃= 1:
Đáp án đúng là: A
CÂU HỎI 3:
Kết quả in ra màn hình của đoạn chương trình sau:
for i in range(2, 10, 2):
print(i)
A.
2 4 6 8 10
B.
2 4 6 8
C.
2 3 4 5 6 7 8 9 10
D.
2 3 4 5 6 7 8 9
Đáp án đúng là: B
CÂU HỎI 4:
Vòng lặp for có thể được thực hiện một lần, đúng hay sai?
A.
Đúng
B.
Sai
Đáp án đúng là: A
CÂU HỎI 5:
Cho đoạn chương trình sau:
Sau khi thực hiện đoạn chương trình trên giá trị của s là:
A.
1
B.
15
C.
6
D.
21
Đáp án đúng là: B
CÂU HỎI 6:
Hàm range(101) sẽ tạo ra:
A.
Một dãy số từ 1 đến 101
B.
Một dãy số ngẫu nhiên giới hạn từ 0 đến 101
C.
Một dãy số từ 0 đến 100
D.
101 số ngẫu nhiên
Đáp án đúng là: C
CÂU HỎI 7:
Hàm range(2, 100, 2) sẽ tạo ra:
A.
Một dãy số chẵn từ 2 đến 99
B.
Một dãy số chẵn từ 2 đến 100
C.
Một dãy số lẻ từ 2 đến 99
D.
Một dãy số chẵn từ 2 đến 100
Đáp án đúng là: C
CÂU HỎI 8:
Kết quả in ra màn hình câu lệnh sau:
sum = 0
for i in range(5):
if i%2 == 0:
sum = sum + i
print(sum)
A.
4
B.
6
C.
2,6
D.
1,3,5
Đáp án đúng là: B
CÂU HỎI 9:
Đâu là chương trình tính tổng các số chẵn từ 1 đến 100?
A.
B.
C.
D.
Đáp án đúng là: C
CÂU HỎI 10:
Chương trình sau dùng để làm gì?
s = 0
for i in range(100):
if i%2 != 0:
s = s + i
print(s)
Chương trình in danh sách số chẵn từ 0 đến 99
B.
Chương trình tính tổng các số chẵn từ 0 đến 99
C.
Chương trình in danh sách số lẻ từ 0 đến 99
D.
Chương trình tính tổng các số lẻ từ 0 đến 99
Đáp án đúng là: D
THỰC HÀNH
CÂU 1:
Xây dựng chương trình nhập vào một số nguyên dương n. Hãy tính tổng các số chẵn từ 1 đến n bằng cách sử dụng vòng lặp for và in kết quả ra màn hình.
HƯỚNG DẪN:
Mô tả bài toán:
Dữ liệu vào: Số nguyên dương n
Dữ liệu ra: Tổng các số chẵn từ 1 đến n
Thuật toán:
Bước 1: Nhập số nguyên dương n từ người dùng.
Bước 2: Khởi tạo biến sum để tính tổng các số chẵn.
Bước 3: Sử dụng vòng lặp for để lặp qua các số từ 0 đến n.
Bước 4: Trong vòng lặp, nếu số đang xét là số chẵn (i % 2 == 0), thì cộng giá trị của số đó vào biến sum.
Bước 5: Sau khi vòng lặp kết thúc, biến sum lưu trữ tổng các số chẵn từ 1 đến n.
Bước 6: In kết quả tổng ra màn hình.
Sơ đồ khối:
CÂU 2:
Xây dựng chương trình nhập vào một số nguyên dương n. Hãy xử lý và in ra màn hinh các số chẵn từ 1 đến n.
HƯỚNG DẪN:
Dữ liệu vào: Số nguyên dương n
Dữ liệu ra: Các số chẵn từ 1 đến n
Thuật toán:
Bước 1: Nhập số nguyên dương n từ người dùng.
Bước 2: Sử dụng vòng lặp for để lặp qua các số từ 1 đến n.
Bước 3: Trong vòng lặp, nếu số đang xét là số chẵn (i % 2 == 0), thì in số đang xét ra màn hình
Sơ đồ khối:');
INSERT INTO homework_assignments (id, course_code, course_name, session_number, title, source_file, problem_text) VALUES ('PTB-08', 'PTB', 'Coding - App Producer', 8, '', '[PTB - Homework] Buổi 08.docx', 'HOMEWORK BUỔI 8
Lập trình giải quyết vấn đề
Bộ môn: Coding
Năm môn: App Producer - Basic
Độ tuổi học viên: 11 - 13 Tuổi
Thời lượng: 60 phút
TRẮC NGHIỆM
CÂU HỎI 1:
Bước đầu tiên trong quy trình lập trình giải quyết vấn đề là gì?
A.
Viết mã
B.
Phân tích vấn đề
C.
Thử nghiệm
D.
Tối ưu hóa
Đáp án đúng là: B
CÂU HỎI 2:
Để tính tổng các số chẵn từ 1 đến n, điều kiện nào được sử dụng để kiểm tra xem một số có phải là số chẵn hay không?
A.
number % 2 == 1
B.
number // 2 == 0
C.
number % 2 == 0
D.
number // 2 == 1
Đáp án đúng là: C
CÂU HỎI 3:
Kết quả của đoạn mã sau là gì?
n = 10
total = 0
for i in range(2, n+1, 2):
total += i
print(total)
A.
30
B.
20
C.
25
D.
35
Đáp án đúng là: A
CÂU HỎI 4:
Trong quy trình lập trình, bước nào sau đây được sử dụng để xác định giải pháp cụ thể cho vấn đề đã được phân tích?
A.
Viết mã
B.
Tìm kiếm giải pháp
C.
Thử nghiệm và sửa lỗi
D.
Tối ưu hóa
Đáp án đúng là: B
CÂU HỎI 5:
Trong quá trình thử sai và làm lại, việc nào sau đây không nên thực hiện?
A.
Chạy chương trình với nhiều giá trị khác nhau
B.
Kiểm tra chương trình với trường hợp đầu vào không hợp lệ
C.
So sánh kết quả chương trình với kết quả tính toán bằng tay
D.
Viết mã trước khi phân tích vấn đề
Đáp án đúng là: D
CÂU HỎI 6:
Kết quả của đoạn mã sau là gì?
n = 0
total = 0
for i in range(2, n+1, 2):
total += i
print(total)
A.
0
B.
2
C.
1
D.
Error
Đáp án đúng là: A
CÂU HỎI 7:
Đoạn mã nào dưới đây đúng để tính tổng các số chẵn từ 1 đến n bằng cách sử dụng vòng lặp while?
A.
i = 1
while i < n:
if i % 2 == 0:
total += i
i += 2
B.
i = 1
while i < n:
total += i
i += 2
C.
i = 2
while i <= n:
total += i
i += 2
D.
i = 2
while i < n:
total += i
i += 1
Đáp án đúng là: C
CÂU HỎI 8:
Để kiểm tra xem giá trị n có phải là số âm trong Python, câu lệnh nào sau đây là đúng?
A.
if n > 0:
B.
if n < 0:
C.
if n <= 0:
D.
if n == 0:
Đáp án đúng là: B
CÂU HỎI 9:
Trong thuật toán tính tổng các số chẵn từ 1 đến n, nếu n là số âm, chương trình nên xử lý như thế nào?
A.
In ra "Số nhập vào không hợp lệ"
B.
Tính tổng và in ra kết quả âm
C.
Bỏ qua giá trị âm và tiếp tục tính tổng
D.
Không làm gì cả
Đáp án đúng là: A
CÂU HỎI 10:
Khi viết thuật toán, tại sao việc phân chia vấn đề lớn thành các phần nhỏ hơn lại quan trọng?
Giúp giảm chi phí
B.
Giúp dễ dàng hơn trong việc quản lý và giải quyết từng phần
C.
Giúp chương trình chạy nhanh hơn
D.
Giúp giảm lỗi logic trong mã nguồn
Đáp án đúng là: B
THỰC HÀNH
CÂU 1:
Viết chương trình nhập và kiểm tra xem 3 số nguyên có phải là cạnh của tam giác hay không?
HƯỚNG DẪN:
Điều kiện để 3 cạnh a,b,c tạo thành hình tam giác: Tổng hai cạnh bất kỳ luôn lớn hơn cạnh còn lại: a+b>c và b+c>a và a+c>b.
Các bước thực hiện:
Bước 1: Nhập 3 số nguyên bất kỳ.
Bước 2: Kiểm tra theo điều kiện sau: Nếu a + b > c và b + c > a và a + c > b thì hiển thị thông báo: Đây là hình tam giác. Ngược lại sẽ hiển thị: Đây không phải là hình tam giác.
Bước 3: Chạy chương trình.
CÂU 2:
Viết chương trình nhập tháng trong năm và cho biết tháng đó có bao nhiêu ngày.
HƯỚNG DẪN:
Các tháng có 31 ngày gồm có: Tháng 1, Tháng 3, Tháng 5, Tháng 7, Tháng 8, Tháng 10, Tháng 12.
Các tháng có 30 ngày gồm có: Tháng 4, Tháng 6, Tháng 9, Tháng 11.
Riêng Tháng 2 đối với năm nhuận có 29 ngày, năm không nhuận có 28 ngày.
Các bước thực hiện:
Bước 1: Nhập tháng tùy chọn.
Bước 2: Đặt điều kiện: Nếu tháng = 1,3,5,7,8,10,12, thì hiển thị: Đây là tháng có 31 ngày. Nếu tháng = 4,6,9,11, thì hiển thị: Đây là tháng có 30 ngày. Nếu tháng = 2 thì hiển thị: Tháng này có 28 hoặc 29 ngày. Trong trường hợp không trùng tháng nào như trên sẽ hiển thị: Không đúng số tháng trong năm.
Bước 3: Chạy chương trình.');
INSERT INTO homework_assignments (id, course_code, course_name, session_number, title, source_file, problem_text) VALUES ('PTA-02', 'PTA', 'Coding - App Producer', 2, 'HW02', 'HW02.docx', 'Trắc nghiệm (8 câu - 8.0 điểm)
Câu 1: Thuộc tính trong lập trình hướng đối tượng đại diện cho:
A. Điều kiện của đối tượng.
B. Hành động của đối tượng.
C. Đặc điểm của đối tượng.
D. Quan hệ giữa các đối tượng.
Câu 2: Trong Python, OOP là viết tắt của thuật ngữ nào?
A. Object-Oriented Programming
B. Oreo - Object Protocol
C. Oriented - Object Python
D. Object - Orange Program
Câu 3: Để cập nhật giá trị cho đối tượng friend, câu lệnh gán giá trị "John" cho thuộc tính name là?
A. name = "John";
B. Friend.name = "John";
C. name = Friend(“John”)
D. “John”.name()
Câu 4: Đâu là một câu lệnh khởi tạo đối tượng?
A. DongVat Cho = “”
B. Fish.Shark()
C. DuaHau = TraiCay()
D. Tất cả đều đúng.
Câu 5:  Cú pháp để khởi tạo một đối tượng là:
A. ˂Tên đối tượng˃.˂Tên lớp˃()
B.  ˂Kiểu dữ liệu˃.˂Tên lớp˃()
C.  ˂Tên lớp˃.˂Tên biến˃()
D.  ˂Tên thuộc tính˃.˂Tên lớp˃()
Câu 6: Trong Python, cú pháp để khai báo một lớp là
A. class <Tên lớp>:
<Mô tả lớp>
B. class <Thuộc tính>:
<Mô tả lớp>
C. class <Điều kiện>:
<Mô tả lớp>
D. class <Đối tượng>:
<Mô tả lớp>
Câu 7: Ta có lớp NuocUong gồm đơn giá của và số lượng chai nước đã bán. Hãy viết thêm câu lệnh in ra số tiền thu về khi bán chai sting như trong chương trình bên dưới?
class NuocUong:
DonGia = 0
SoLuong = 0
sting = NuocUong()
sting.DonGia = 10000
sting.SoLuong = 3
A. print(sting(DonGia * SoLuong))
B. print(NuocUong.DonGia * NuocUong*SoLuong)
C. print(sting.DonGia * sting.SoLuong)
D. print(DonGia * SoLuong)
Câu 8: Chương trình sau khi được thực thi sẽ xuất ra màn hình kết quả gì?
class Student:
name = ""
age = 0
student1 = Student()
student1.name = "Nguyễn Văn A"
student1.age = 14
student2 = Student()
student2.name = "Trần Thị B"
student2.age = 13
print("Danh sách học viên gồm:")
print(student2.name)
print(student1.name)
A.
Danh sách sinh viên gồm:
name
name
B.
Danh sách học viên gồm:
student1
student2
C.
Danh sách học viên gồm
Trần Thị B
Nguyễn Văn A
D.
Danh sách học viên gồm:
Nguyễn Văn A
14
Trần Thị B
13
Tự luận (1 câu - 2.0 điểm)
Viết chương trình xây dựng một lớp Quản lý điểm học sinh gồm các thuộc tính:
HoTen
Lop
Truong
DiemToan
DiemVan
DiemAnh
Hãy gán xây dựng dữ liệu cho ít nhất 3 học sinh thông qua lớp QuanLyDiemHS. Xử lý và xuất ra màn hình thông tin của học sinh có điểm trung bình ba môn Toán,  Văn và Anh cao nhất. Nếu có nhiều học sinh có điểm trung bình của ba môn bằng nhau, hãy xuất ra thông tin của tất cả các học sinh đó.
Đáp án tham khảo:
# Xây dựng lớp QuanLyDiemHocSinh
class QuanLyDiemHocSinh:
HoTen =""
Lop = ""
Truong =""
DiemToan = 0.0
DiemVan = 0.0
DiemAnh = 0.0
# Gán dữ liệu cho ba học sinh
hs1 = QuanLyDiemHocSinh()
hs1.HoTen = "Nguyen Van A"
hs1.Lop = "10A"
hs1.Truong = "Truong A"
hs1.DiemToan = 8.5
hs1.DiemVan = 7.9
hs1.DiemAnh = 9.2
hs2 = QuanLyDiemHocSinh()
hs2.HoTen = "Tran Thi B"
hs2.Lop = "10B"
hs2.Truong = "Truong B"
hs2.DiemToan = 9.7
hs2.DiemVan = 8.2
hs2.DiemAnh = 9.5
hs3 = QuanLyDiemHocSinh()
hs3.HoTen = "Le Van C"
hs3.Lop = "10A"
hs3.Truong = "Truong A"
hs3.DiemToan = 8.9
hs3.DiemVan = 9.1
hs3.DiemAnh = 8.7
# Tính điểm trung bình ba môn và tìm học sinh có điểm cao nhất
TB_hs1 = (hs1.DiemToan + hs1.DiemVan + hs1.DiemAnh) / 3
TB_hs2 = (hs2.DiemToan + hs2.DiemVan + hs2.DiemAnh) / 3
TB_hs3 = (hs3.DiemToan + hs3.DiemVan + hs3.DiemAnh) / 3
max_diem_tb = TB_hs1
if TB_hs2 > max_diem_tb:
max_diem_tb = TB_hs2
if TB_hs3 > max_diem_tb:
max_diem_tb = TB_hs3
# Xuất thông tin của học sinh có điểm trung bình ba môn cao nhất
if TB_hs1 == max_diem_tb:
print("Họ và tên:", hs1.HoTen)
print("Lớp:", hs1.Lop)
print("Trường:", hs1.Truong)
print("Điểm Toán:", hs1.DiemToan)
print("Điểm Văn:", hs1.DiemVan)
print("Điểm Anh:", hs1.DiemAnh)
print("--------------------", TB_hs1)
if TB_hs2 == max_diem_tb:
print("Họ và tên:", hs2.HoTen)
print("Lớp:", hs2.Lop)
print("Trường:", hs2.Truong)
print("Điểm Toán:", hs2.DiemToan)
print("Điểm Văn:", hs2.DiemVan)
print("Điểm Anh:", hs2.DiemAnh)
print("--------------------", TB_hs2)
if TB_hs3 == max_diem_tb:
print("Họ và tên:", hs3.HoTen)
print("Lớp:", hs3.Lop)
print("Trường:", hs3.Truong)
print("Điểm Toán:", hs3.DiemToan)
print("Điểm Văn:", hs3.DiemVan)
print("Điểm Anh:", hs3.DiemAnh)
print("--------------------", TB_hs3)');
INSERT INTO homework_assignments (id, course_code, course_name, session_number, title, source_file, problem_text) VALUES ('PTA-03', 'PTA', 'Coding - App Producer', 3, 'HW03', 'HW03.docx', 'Trắc nghiệm (8 câu - 8.0 điểm)
Câu 1: Phương thức (method) là gì trong lập trình hướng đối tượng (OOP)?
A. Biến lưu trữ dữ liệu của đối tượng.
B. Hàm được sử dụng để thực hiện các thao tác liên quan đến đối tượng.
C. Đối tượng lưu trữ các thuộc tính của phương thức.
D. Kiểu dữ liệu được sử dụng để định nghĩa đối tượng.
Câu 2: Trong Python, phương thức của một lớp được định nghĩa bằng cách sử dụng từ khóa nào?
A. method
B. define
C. function
D. def
Câu 3: Để gọi một phương thức của đối tượng trong Python, chúng ta sử dụng cú pháp nào?
A. ˂Tên đối tượng˃.˂Tên phương thức˃()
B. ˂Tên phương thức˃.˂Tên đối tượng˃()
C. ˂Tên đối tượng˃:˂Tên phương thức˃()
D. ˂Tên phương thức˃:˂Tên đối tượng˃()
Câu 4: Phương thức __init__() dùng để làm gì?
A. Khởi tạo một danh sách các phần tử.
B. Xóa một đối tượng khỏi bộ nhớ.
C. Đặt giá trị ban đầu cho các thuộc tính của đối tượng
D. Thêm một phần tử vào cuối danh sách.
Câu 5: Từ khóa self trong phương thức của một lớp được sử dụng để làm gì?
A. Là từ khoá mặc định, bắt buộc phải có khi xây dựng phương thức
B. Xác định số lượng tham số của phương thức
C. Truy cập đến các thuộc tính của lớp đang xây dựng
D. Đánh dấu là một phương thức có thể dùng bên ngoài lớp
Câu 6: Cho lớp HinhChuNhat gồm hai thuộc tính là chieudai, chieurong và phương thức __init__ để khởi tạo đối tượng, ta cần xây dựng thêm phương thức để tính chu vi của hình chữ nhật. Hãy chọn phương án đúng nhất.
class HinhChuNhat:
chieudai = 0
chieurong = 0
def __init__(self, d, r):
self.chieudai = d
self.chieurong = r
A.
def ChuVi(self):
CV = 2*(self.chieudai + self.chieurong)
return CV
B
def ChuVi(self):
CV = 2*chieudai + chieurong
return CV
C.
def ChuVi():
CV = 2*(chieudai + chieurong)
return CV
D.
def ChuVi(self):
CV = self.(chieudai + chieurong)
return CV
Câu 7: Cho chương trình
class Circle:
radius = 0
def __init__(self, _radius):
self.radius = _radius
def circumference(self):
return 2 * 3.14 * self.radius
circle1 = Circle(5)
print(circle1.circumference())
Hỏi đoạn mã trên đang thực hiện gì?
A. Tạo một đối tượng Circle mới với bán kính là 5, sau đó in ra chu vi của hình tròn.
B. Tạo một đối tượng Circle mới với bán kính là 5, sau đó in ra thông báo "5".
C. Tạo một đối tượng Circle mới với bán kính là 5, sau đó in ra chuỗi ký tự "circumference".
D. In ra lỗi vì không thể tính chu vi của đối tượng circle1.
Câu 8: Chương trình sau khi được thực thi sẽ xuất ra màn hình kết quả gì?
class MathOperations:
result = 0
def __init__(self, x):
self.result = x
def add(self, x, y):
self.result += x + y
def multiply(self, x, y):
self.result += x * y
math_ops = MathOperations(20)
math_ops.add(3, 5)
math_ops.multiply(2, 4)
print(math_ops.result)
A. 16
B. 6
C. 36
D. 8
Tự luận (1 câu - 2.0 điểm)
Tài khoản Ngân hàng: Hãy xây dựng một lớp BankAccount đại diện cho tài khoản ngân hàng của khách hàng. Lớp này bao gồm các thông tin sau:
- Tên ngân hàng
- Tên chủ tài khoản
- Số tài khoản
- Số tiền trong tài khoản
Lớp BankAccount sẽ có các phương thức khởi tạo, rút tiền từ tài khoản, nạp tiền vào tài khoản và hiển thị số tiền có trong tài khoản.
Hãy xây dựng lớp với các yêu cầu trên.
class TaiKhoanNganHang:
def __init__(self, ten_ngan_hang, ten_chu_tai_khoan, so_tai_khoan, so_tien_trong_tai_khoan):
self.ten_ngan_hang = ten_ngan_hang
self.ten_chu_tai_khoan = ten_chu_tai_khoan
self.so_tai_khoan = so_tai_khoan
self.so_tien_trong_tai_khoan = so_tien_trong_tai_khoan
def rut_tien(self, so_tien_rut):
if so_tien_rut > self.so_tien_trong_tai_khoan:
print("Số dư không đủ để thực hiện giao dịch.")
else:
self.so_tien_trong_tai_khoan -= so_tien_rut
print("Giao dịch rút tiền thành công.")
def nap_tien(self, so_tien_nap):
self.so_tien_trong_tai_khoan += so_tien_nap
print("Giao dịch nạp tiền thành công.")
def hien_thi_so_tien_trong_tai_khoan(self):
print("Số tiền trong tài khoản: ",self.so_tien_trong_tai_khoan,"VND")');
INSERT INTO homework_assignments (id, course_code, course_name, session_number, title, source_file, problem_text) VALUES ('PTA-07', 'PTA', 'Coding - App Producer', 7, 'HW07', 'HW07.docx', 'Trắc nghiệm (6 câu - 6.0 điểm)
Câu 1: Sự kiện (event) là gì?
A) Một loại dự kiến mà người dùng muốn xảy ra trong ứng dụng.
B) Một đối tượng lưu trữ dữ liệu người dùng nhập vào.
C) Một tương tác người dùng hoặc sự thay đổi trong hệ thống, ví dụ: nhấn nút chuột, bàn phím, hoặc thời gian trôi qua.
D) Một phương thức để vẽ đồ họa trong giao diện người dùng.
Câu 2: Thư viện PyQt6 sử dụng gì để xử lý thao tác các sự kiện tác động lên sự chuyển đổi Trạng thái (State) của các đối tượng thành phần trên trang giao diện?
A) Cơ chế Gắn kết (Binding Mechanism).
B) Cơ chế Xử lý (Handling Mechanism).
C) Cơ chế Tín hiệu và Chỗ giữ (Signal and Slot Mechanism).
D) Cơ chế Lập trình hướng đối tượng (Object-Oriented Programming Mechanism).
Câu 3: Cơ chế nào trong PyQt6 cho phép Tín hiệu (Signal) được phát ra thông qua các tương tác của người dùng với các thành phần widget trên trang giao diện?
A) Slot
B) Trạng thái (State)
C) Xử lý (Handling)
D) Gắn kết (Binding)
Câu 4: Trong PyQt6, Chỗ giữ (Slot) được sử dụng để làm gì?
A) Phát tín hiệu đến các widget khác.
B) Xác định trạng thái của các thành phần widget.
C) Xử lý các tín hiệu và thực hiện các chức năng hoặc hành động tương ứng.
D) Hiển thị thông tin debug trong ứng dụng.
Câu 5: Trong PyQt6, có thể lập trình bao nhiêu thao tác sự kiện trên cùng một widget?
A) Chỉ một thao tác sự kiện duy nhất.
B) Không giới hạn, có thể lập trình nhiều thao tác sự kiện trên cùng một widget.
C) Chỉ hai thao tác sự kiện.
D) Ba thao tác sự kiện là tối đa.
Câu 6: Trong PyQt6, khi một tín hiệu (Signal) được phát ra từ một widget, nó được kết nối với một hoặc nhiều chỗ giữ (Slot). Điều gì xảy ra khi tín hiệu này được gửi?
A) Tín hiệu được tự động xử lý bởi widget và không cần chỗ giữ.
B) Chỗ giữ không thể xử lý tín hiệu.
C) Tất cả chỗ giữ kết nối với tín hiệu đó sẽ được gọi và xử lý tín hiệu đó.
D) Chỗ giữ chỉ có thể kết nối với một tín hiệu duy nhất.
Tự luận (1 câu - 4.0 điểm)
Học viên thực hành lập trình xử lý sự kiện cho ứng dụng quản lý thành viên trên trang đăng nhập và đăng ký bao gồm các yêu cầu sau:
Tại trang Login:
Khi nhấn nút login:
Nếu chưa nhập email hoặc password sẽ hiển thị thông báo vui lòng nhập email hoặc số điện thoại.
Nếu email là “admin@gmail.com” và password là “admin123” thì chuyển giao diện sang trang mới (Học sinh có thể tạo giao diện cho trang mới hoặc để trang trắng).
Nếu email với password sai hãy hiển thị thông báo email hoặc password sai, vui lòng nhập lại
Khi nhấn “Register” chuyển sang trang đăng ký.
Tại trang Register:
Khi nhấn nút Register:
Nếu chưa nhập thông tin sẽ hiển thị vui lòng nhập đầy đủ thông tin.
Nếu nhập đầy đủ các thông tin sẽ chuyển sang trang mới.
Khi nhấn vào “Already have an account?” sẽ chuyển về trang đăng nhập.
Bài làm mẫu:');
INSERT INTO homework_assignments (id, course_code, course_name, session_number, title, source_file, problem_text) VALUES ('PTA-01', 'PTA', 'Coding - App Producer', 1, 'HW01', 'HW01.docx', 'Trắc nghiệm (8 câu - 8.0 điểm)
Câu 1: Các kiểu dữ liệu nào không tồn tại trong Python?
A. Kiểu số nguyên
B. Kiểu phân số
C. Kiểu số thực
D. Kiểu ký tự
Câu 2: Để nhập một số thực từ bàn phím vào biến num, ta sử dụng lệnh nào?
A. num = int(input(“Nhập vào một số thực:”))
B. num = input(“Nhập vào một số thực:”)
C. num = float(input(“Nhập vào một số thực:”))
D. num = integer(input(“Nhập vào một số thực:”))
Câu 3: Cấu trúc câu điều kiện bên dưới thuộc dạng gì?
if <điều kiện>:
<khối lệnh 1>
else:
<khối lệnh 2>
A. Dạng thiếu
B. Dạng đủ
C. Dạng rẽ nhánh
D. Dạng đa nhánh
Câu 4: Cú pháp đầy đủ của câu lệnh range() là:
A. range(start, end)
B. range(step, start, end)
C. range(start, end, step)
D. range(end)
Câu 5: Lệnh append() có chức năng để làm gì?
A. Thêm một phần tử vào danh sách
B. Xoá một phần tử trong danh sách
C. Kiểm tra phần tử đã có trong danh sách hay không
D. Lệnh không tồn tại trong Python.
Câu 6: Lệnh xác định vị trí của xâu con là?
A. split()
B. find()
C. replace()
D. index()
Câu 7: Giá trị trả về của hàm sẽ được đặt sau từ khoá gì?
A. def
B. function
C. return
D. import
Câu 8:  Chương trình sau khi được thực thi sẽ xuất ra màn hình kết quả gì?
def calculate(numbers):
total = sum(numbers)
average = total / len(numbers)
return average
data = [5, 10, 15, 20, 25]
result = int(calculate(data))
print(result)
A. result
B. [5, 10, 15, 20, 25]
C. 15
D. Chương trình lỗi
Tự luận (1 câu - 2.0 điểm)
GV: “Bạn Nam đang phát triển một ứng dụng đồng hồ tính thời gian cho một sự kiện quan trọng. Người dùng sẽ nhập vào giờ, phút và giây mà họ muốn đặt làm mốc. Bạn Nam cần viết một chương trình để kiểm tra xem giờ phút giây vừa nhập có hợp lệ hay không theo định dạng hh:mm:ss.
Được biết:
Giây: 0 ≤ s ≤ 59
Phút: 0 ≤ m ≤ 59
Giờ: 0 ≤ h ≤ 23
Gợi ý:
Sử dụng hàm split để tách input thành danh sách để kiểm soát giờ, phút và giây”.
Xây dựng hàm để kiểm tra giờ nhập vào có hợp lệ hay không, giá trị trả về có kiểu dữ liệu boolean.
INPUT
OUTPUT
02:30:35
Hợp lệ!
23:54:00
Hợp lệ!
24:00:00
Không hợp lệ!
00:00:00
Hợp lệ!
14:60:03
Không hợp lệ!
06:30:61
Không hợp lệ!');
INSERT INTO homework_assignments (id, course_code, course_name, session_number, title, source_file, problem_text) VALUES ('PTA-08', 'PTA', 'Coding - App Producer', 8, 'HW08', 'HW08.docx', 'Trắc nghiệm (4 câu - 4.0 điểm)
Câu 1: Loại bố cục nào trong PyQt6 được sử dụng để xếp các thành phần giao diện theo chiều ngang?
a) QHBoxLayout
b) QVBoxLayout
c) QGridLayout
d) QStackedLayout
Câu 2: Bố cục nào trong PyQt6 cho phép bạn xếp các thành phần giao diện theo chiều dọc?
a) QHBoxLayout
b) QVBoxLayout
c) QGridLayout
d) QStackedLayout
Câu 3: Bố cục nào trong PyQt6 được sử dụng để tạo giao diện thành phần dưới dạng lưới hàng và cột?
a) QHBoxLayout
b) QVBoxLayout
c) QGridLayout
d) QStackedLayout
Câu 4: Loại bố cục nào trong PyQt6 được sử dụng để quản lý các thành phần giao diện, chỉ hiển thị một thành phần tại một thời điểm và cho phép chuyển đổi giữa chúng?
a) QHBoxLayout
b) QVBoxLayout
c) QGridLayout
d) QStackedLayout
Tự luận (1 câu - 6.0 điểm)
Học viên thực hành xây dựng giao diện trang danh sách thành viên và thông tin chi tiết thành viên bằng cách thành phần giao diện đã học và có áp dụng bố cục.
Bài làm mẫu:');
INSERT INTO homework_assignments (id, course_code, course_name, session_number, title, source_file, problem_text) VALUES ('PTA-04', 'PTA', 'Coding - App Producer', 4, 'HW04', 'HW04.docx', 'Trắc nghiệm (7 câu - 7.0 điểm)
Câu 1: Ứng dụng của thư viện PyQt là gì?
A. Lập trình phân tích và xử lý dữ liệu.
B. Lập trình sản xuất ứng dụng phần mềm cho máy tính..
C. Lập trình thiết kế và sáng tạo giao diện người dùng đa nền tảng.
D. Lập trình trò chơi 2-D cho điện thoại di động.
Câu 2: Ứng dụng QT Designer được dùng để:
A. Lập trình giao diện bằng Python cùng với thư viện PyQt.
B. Thiết kế màn chơi cho trò chơi 2-D cho điện thoại di động.
C. Thiết kế các ấn phẩm đồ họa số.
D. Thiết kế giao diện bằng cách kéo thả từ các thành phần có sẵn.
Câu 3: Module nào sau đây được sử dụng để nhập các thành phần widget được dựng sẵn trong PyQt?
A. QtWidget.
B. PyQtWidget.
C. GUIWidget.
D. QtGUIWidget.
Câu 4: Đoạn mã nào dưới đây dùng để điều chỉnh tên tựa đề của cửa sổ giao diện?
A. wid.setTitle(''First GUI'').
B. wid.Title(''First GUI'').
C. wid.setWindowTitle(''First GUI'')
D. Không có lệnh nào đúng
Câu 5: Widget nào sau đây sử dụng để trình bày dòng văn bản hiển thị thông tin trên trang cho người dùng?
A. Label
B. Line Edit
C. Text Edit
D. Push Button
Câu 6: Đoạn mã nào sau đây dùng để kết nối Python với giao diện thiết kế trên Qt designer?
A. uic(“login.ui”, self)
B. loadUI.uic(“login.ui”, self).
C. loadUI(“login.ui”, self).
D. uic.loadUI(“login.ui”, self).
Câu 7: Các bước để biến giao diện thiết kế trên Qt Designer thành file Python để lập trình thao tác được là gì?
A. File -> Open -> “Login.py”
B. File -> Save As … “Login.py”
C. File -> Save As … “Login.ui” -> Tạo “main.py” kết nối với “Login.ui”
D. Tạo “main.py” kết nối với “Login.ui” -> File -> Open -> “Login.ui”
Tự luận (1 câu - 3.0 điểm)
Học viên thực hành thiết kế giao diện một form đăng nhập sử dụng Qt Designer và chuyển thành một file Python có thể thao tác được.
Các yêu cầu của đề bài như sau:
- Cửa sổ giao diện có tên là “Sign in” (hoặc “Đăng nhập”).
- Giao diện có chứa 2 dòng hiển thị “Username” và “Password”.
- Giao diện có chứa 2 box để nhập văn bản đăng nhập cho “Username” và “Password”.
- Giao diện có nút bấm “Đăng Nhập”.
- Giao diện được xuất ra file .ui và được kết nối với một file main.py để thao tác.
Yêu cầu nâng cao:
- Thêm dòng hiển thị thông tin nhắc nhở “Vui lòng đăng nhập”.
- Thêm dòng hiển thị “Chưa có tài khoản - đăng ký tại đây” với đoạn “tại đây” định dạng chữ khác thêm màu với gạch dưới underline.
- Trang trí giao diện sáng tạo, thân thiện với người dùng.');
INSERT INTO homework_assignments (id, course_code, course_name, session_number, title, source_file, problem_text) VALUES ('PTA-06', 'PTA', 'Coding - App Producer', 6, 'HW06', 'HW06.docx', 'Trắc nghiệm (7 câu - 7.0 điểm)
Câu 1: Khái niệm Widget trong thiết kế giao diện người dùng là gì?
A. Là các khối mẫu được thiết kế sẵn để lập trình viên hình dung giao diện cơ bản của ứng dụng.
B. Là một dạng ứng dụng tiện ích nhỏ để người dùng có thể thao tác được.
C. Là các khối thành phần chức năng được xây dựng sẵn cho tương tác người dùng của ứng dụng.
D. Là những ứng dụng được thiết kế từ bên thứ ba và được nhúng thêm vào ứng dụng.
Câu 2: Người dùng có thể thay đổi văn bản hiển thị bởi widget Label bằng cách nào sau đây?
A. Di chuột chọn văn bản muốn thay đổi và nhập văn bản hiển thị mới cho Label.
B. Tạo một Label mới thay thế hiển thị chồng lên Label cũ.
C. Truy cập vào mục cài đặt của ứng dụng và thực hiện thay đổi Label tại đó.
D. Người dùng chỉ có thể xem hiển thị chứ không thể thay đổi.
Câu 3: Widget nhập liệu văn bản thường được sử dụng trong các ứng dụng form đăng nhập?
A. Text Edit.
B. Line Edit.
C. Plain Text Edit.
D. Text Browser.
Câu 4: Lựa chọn echoMode nào sau đây không hiển thị thông tin người dùng nhập vào?
A. Normal và NoEcho.
B. Password và PasswordEchoOnEdit.
C. Password và NoEcho.
D. PawordEchoOnEdit và NoEcho.
Câu 5: Những Tín hiệu hành động nào dưới đây không phải là Tín hiệu tương tác hành động với widget QPushButton?
A. clicked
B. pressed
C. toggled
D. unpressed
Câu 6: Đoạn mã nào sau đây dùng để thay đổi kích thước và vị trí của thành phần widget trong PyQt?
A. button.setGeometry(left, top, width, height).
B. button.resize(width, height).
C. button.setGeometry(left, top).
D. Cả 2 đáp án B và C đều đúng.
Câu 7: Sử dụng Stylesheet trong Qt Designer, ta muốn thao tác đổi màu của một nút bấm sang màu đỏ thì lệnh nào dưới đây là chính xác?
A. color: rgb(255, 0, 0);
B. border-top-color: rgb(255, 0, 0);
C. background-color: rgb(255, 0, 0);
D. selection-background-color: rgb(255, 0, 0);
Tự luận (1 câu - 3.0 điểm)
Học viên thực hành thiết kế giao diện một form đăng nhập hoàn chỉnh của cho một ứng dụng quản lý thành viên sử dụng Qt Designer. Các yêu cầu của đề bài như sau:
- Cửa sổ giao diện có tên là “Sign in” (hoặc “Đăng nhập”).
- Giao diện có chứa 2 dòng hiển thị “Username” và “Password”.
- Giao diện có chứa 2 box để nhập văn bản đăng nhập cho “Username” và “Password”.
- Giao diện có nút bấm “Đăng Nhập”.
- Tạo 2 label có cursor khi di chuột tới là “Pointing Hand”.
- Tạo một checkbox có label “Ghi nhớ đăng nhập cho tài khoản này”.
- Giao diện form đăng nhập có chứa các hình ảnh, icon thể hiện mục đích của ứng dụng.
- Giao diện được sử dụng màu sắc trang trí phù hợp và ấn tượng.');
INSERT INTO homework_assignments (id, course_code, course_name, session_number, title, source_file, problem_text) VALUES ('PTI-06', 'PTI', 'Coding - App Producer', 6, '', '[PTI - Homework] Buổi 6.docx', 'HOMEWORK: BUỔI 6
Bộ môn: Coding
Năm môn: App Producer - Intensive
TRẮC NGHIỆM (5đ)
CÂU HỎI 1:
Trong Python, sử dụng hàm nào sau đây để chuyển đổi đối tượng Python thành dữ liệu chuỗi JSON?
A.
to_json()
B.
convert_json()
C.
json.dumps()
D.
object_to_json()
Đáp án đúng là: C
CÂU HỎI 2:
Đâu là lệnh để đọc dữ liệu từ file JSON?
A.
json.read_file()
B.
json.load()
C.
read_json_file()
D.
load_json()
Đáp án đúng là: B
CÂU HỎI 3:
Đoạn dữ liệu JSON sau có vấn đề gì?
[
{‘fruit’: ‘apple’, "color": "red"},
{‘vegetable’: ‘carrot’, "color": "orange"}
]
A.
Không có vấn đề.
B.
Tên key không thống nhất.
C.
Thiếu ký tự ngăn cách giữa các đối tượng.
D.
Một số string chưa được bọc bởi dấu nháy đôi.
Đáp án đúng là: A
CÂU HỎI 4:
Đoạn code sau có vấn đề gì?
import json
with open(''data.json'', ''r'') as f:
data = json.load(f)
del data[''city'']
with open(''data.json'', ''w'') as f:
f.write(json.dumps(data))
A.
Không sử dụng lệnh json.remove()
B.
File data.json cần được mở dưới dạng “append” trước khi xoá.
C.
key “city” có thể không tồn tại trong dữ liệu.
D.
Không có vấn đề.
Đáp án đúng là: C
CÂU HỎI 5:
Đoạn code sau có vấn đề gì?
import json
data = json.load(open(''data.json''))
print(data[''name''])
A.
Không sử dụng lệnh json.loads()
B.
File data.json có thể không tồn tại.
C.
Lệnh print bị sai.
D.
Không có vấn đề.
Đáp án đúng là: B
THỰC HÀNH (5đ)
ĐỀ BÀI:
Sau khi tiến hành đo cân nặng của các con vật trong sở thú, chú Sơn phát hiện có một số
Chú Sơn ở sở thú một lần nữa cần sự trợ giúp của bạn.
Chú cần gửi danh sách các thành viên tại sở thú cho các bác sĩ ở bệnh viện thú y.
Với danh sách các đối tượng Animal đã tạo từ bài trước, hãy:
Bổ sung thuộc tính cân nặng.
Sắp xếp danh sách đối tượng theo cân nặng.
Tạo file JSON tên chứa dữ liệu đã sắp xếp theo cân nặng.
(Mở rộng) Chỉ lưu dữ liệu về tên và cân nặng vào file JSON.
HƯỚNG DẪN:
import json
class Animal:
def __init__(self, name, species, sound, weight):
self.name = name
self.species = species
self.sound = sound
self.weight = weight
def make_sound(self):
print(f"{self.name} says {self.sound}")
def sort_zoo(animal_list, reverse):
animal_list = sorted(animal_list, key=lambda animal: animal.name, reverse=reverse)
return animal_list
def filter_zoo(animal_list:list, begin="a"):
animal_list = filter(lambda animal: animal.name.startswith(begin), animal_list)
return animal_list
zoo = [
Animal("Lion", "Mammal", "Roar", 190),
Animal("Elephant", "Mammal", "Trumpet", 4000),
Animal("Monkey", "Mammal", "Chatter", 15),
Animal("Parrot", "Bird", "Squawk", 0.3),
Animal("Snake", "Reptile", "Hiss", 30),
]
zoo = sort_zoo(zoo, reverse=False)
zoo = sorted(zoo, key=lambda animal: animal.weight)
data_zoo = [animal.__dict__ for animal in zoo]
with open("zoo.json", "w") as f:
json.dump(data_zoo, f, indent=4)
# Mo rong
data_zoo = [{"name": animal.name, "weight": animal.weight} for animal in zoo]
with open("zoo_reduced.json", "w") as f:
json.dump(data_zoo, f, indent=4)');
INSERT INTO homework_assignments (id, course_code, course_name, session_number, title, source_file, problem_text) VALUES ('PTI-08', 'PTI', 'Coding - App Producer', 8, '', '[PTI - Homework] Buổi 8.docx', 'HOMEWORK: BUỔI 8
Bộ môn: Coding
Năm môn: App Producer - Intensive
TRẮC NGHIỆM
CÂU HỎI 1:
Trong PyQt, mục đích chung của tín hiệu và chỗ giữ trong ứng dụng có giao diện là gì?
A.
Xử lý tín hiệu nhập vào từ bàn phím
B.
Giao tiếp giữa các bộ phận khác nhau trong ứng dụng
C.
Thêm và xóa phần tử
D.
Sửa phần tử
Đáp án đúng là: B
CÂU HỎI 2:
Khi nào thì nên sử dụng tín hiệu trong PyQt để quản lý các thao tác CRUD?
A.
Khi một nút được nhấn để cập nhật dữ liệu
B.
Khi dùng chuột hover vào một thành phần
C.
Khi nhập vào từ bàn phím để điền vào Line Edit
D.
Khi thay đổi kích thước của cửa sổ ứng dụng
Đáp án đúng là: A
CÂU HỎI 3:
Trong phạm vi tín hiệu và chỗ giữ của PyQt, mục đích của phương thức emit() là gì?
A.
Tắt ứng dụng
B.
Phát ra một tín hiệu sẽ khởi động chỗ giữ được kết nối tương ứng
C.
Hiển thị cửa sổ thông báo
D.
Tắt phần tử
Đáp án đúng là: B
CÂU HỎI 4:
Đoạn code sau có vấn đề gì?
import json
from PyQt6.QtWidgets import QListWidget, QListWidgetItem, QApplication
class MyWidget(QListWidget):
def __init__(self):
super().__init__()
with open(''data.json'', ''r'') as file:
data = json.load(file)
for item in data:
list_item = QListWidgetItem(item[''name''])
self.addItem(list_item)
app = QApplication([])
widget = MyWidget()
widget.show()
app.exec()
A.
Khi tạo QListWidgetItem, cần chỉ rõ cha là QListWidget
B.
File data.json có thể không tồn tại
C.
Phương thức cần dùng là json.loads() thay vì json.load()
D.
Không có vấn đề.
Đáp án đúng là: A
CÂU HỎI 5:
Đoạn code sau có vấn đề gì?
import json
from PyQt6.QtWidgets import QListWidget, QApplication
class MyListView(QListView):
def __init__(self):
super().__init__()
with open(''data.json'', ''r'') as file:
data = json.load(file)
self.ls = QListWidget()
self.ls.addItems([item[''name''] for item in data])
def delete_record(self, index):
# Delete record from QListView
self.ls.takeItem(index.row())
# Remove record from ''data.json''
with open(''data.json'', ''w'') as file:
json.dump(data, file)
app = QApplication([])
list_view = MyListView()
list_view.show()
app.exec()
A.
Phương thức json.dump() chưa thích hợp khi xoá dữ liệu trong file data.son
B.
Biến data chưa được khai báo trong phạm vi phương thức delete_record
C.
Phương thức cần dùng là json.dumps() thay vì json.dump()
D.
Không có vấn đề.
Đáp án đúng là: B
THỰC HÀNH
ĐỀ BÀI:
Từ giao diện bạn đã thiết kế cho ứng dụng quản lý vườn bách thú trước đó, hãy kết nối giao diện với các tính năng của ứng dụng để chú Sơn có thể bắt đầu sử dụng ứng dụng.
Tham khảo các chức năng sau:
Nhấn nút để chuyển từ trang màn hình chào đến trang quản lý
Hiển thị các con vật trong sở thú thành danh sách
Nhấn nút thêm để hiển thị hộp thoại thêm
Nhấn nút xác nhận để việc thêm con vật vào danh sách
Cập nhật file dữ liệu
Nhấn nút xóa với để hiển thị hộp thoại xác nhận xóa
Nhấn nút xác nhận để việc xóa con vật khỏi danh sách
Cập nhật file dữ liệu
HƯỚNG DẪN:
Tham khảo project mẫu cho các hàm thêm, xóa và cập nhật dữ liệu.');
INSERT INTO homework_assignments (id, course_code, course_name, session_number, title, source_file, problem_text) VALUES ('PTI-03', 'PTI', 'Coding - App Producer', 3, '', '[PTI - Homework] Buổi 3.docx', 'HOMEWORK: BUỔI 3
Bộ môn: Coding
Năm môn: App Producer - Intensive
TRẮC NGHIỆM (5đ)
CÂU HỎI 1:
Lệnh nào sau đây tạo một danh sách đối tượng trong Python?
A.
my_list  = [Object()]
B.
my_list  = [Object]*5
C.
my_list  = [Object() for _ in range(5)]
D.
my_list  = Object*[5]
Đáp án đúng là: C
CÂU HỎI 2:
Lệnh nào sau đây dùng để truy cập đến thuộc tính name của một đối tượng trong danh sách đối tượng my_objects trong Python?
A.
my_objects.name
B.
my_objects[0].name
C.
my_objects[0][‘name’]
D.
my_objects[0]->0
Đáp án đúng là: B
CÂU HỎI 3:
Mục đích chính khi sử dụng vòng lặp for để duyệt danh sách đối tượng trong Python?
A.
Để lọc danh sách
B.
Để chỉnh sửa các đối tượng trong danh sách
C.
Để thao tác với các đối tượng trong danh sách
D.
Để đảo ngược thứ tự danh sách
Đáp án đúng là: C
CÂU HỎI 4:
Cách duyệt danh sách nào sau đây cho quyền truy cập đến đối tượng và vị trí của đối tượng (index)?
A.
Sử dụng vòng lặp while
B.
Sử dụng vòng lặp for với range(len(my_list))
C.
Sử dụng enumerate(my_list)
D.
Tất cả các cách trên
Đáp án đúng là: D
CÂU HỎI 5:
Đoạn code sau có vấn đề gì?
class SimpleClass:
pass
simple_list = None
simple_object = SimpleClass()
simple_list.append(simple_object)
A.
Lớp SimpleClass thiếu tham số.
B.
Nên sử dụng simple_list=[simple_object] thay vì append
C.
Không được khởi tạo danh sách simple_list với giá trị None
D.
Không có vấn đề gì
Đáp án đúng là: C
THỰC HÀNH (5đ)
ĐỀ BÀI:
Chú Sơn quản lý tại vườn bách thú muốn tìm cách để lưu trữ thông tin của các “thành viên” tại sở thú.
Chú có thể phân biệt các “thành viên” bằng:
tên (name) - ví dụ: hổ mang, sư tử, …
giống (species) - ví dụ: bò sát, có vú, …
âm thanh (sound) - ví dụ: rít, gầm gừ, …
Mỗi “thành viên” đều có thể:
phát ra âm thanh đặc trưng (make sound)
ví dụ: “sư tử kêu gầm gừ”
Biết rằng các “thành viên này” đều là động vật,
Hãy viết lớp Animal và tạo danh sách đối tượng chứa một số thành viên để giúp chú Sơn.
HƯỚNG DẪN:
class Animal:
def __init__(self, name, species, sound):
self.name = name
self.species = species
self.sound = sound
def make_sound(self):
print(f"{self.name} says {self.sound}")
zoo = [
Animal("Lion", "Mammal", "Roar"),
Animal("Elephant", "Mammal", "Trumpet"),
Animal("Monkey", "Mammal", "Chatter"),
Animal("Parrot", "Bird", "Squawk"),
Animal("Snake", "Reptile", "Hiss"),
]
for animal in zoo:
print(f"{animal.name} - {animal.species}")
# Make each animal in the zoo make its sound
for animal in zoo:
animal.make_sound()');
INSERT INTO homework_assignments (id, course_code, course_name, session_number, title, source_file, problem_text) VALUES ('PTI-05', 'PTI', 'Coding - App Producer', 5, '', '[PTI - Homework] Buổi 5.docx', 'HOMEWORK: BUỔI 5
Bộ môn: Coding
Năm môn: App Producer - Intensive
TRẮC NGHIỆM
CÂU HỎI 1:
Kiểu dữ liệu nào cần thiết sử dụng JSON?
A.
Hình ảnh
B.
Văn bản
C.
Số
D.
Dữ liệu trao đổi
Đáp án đúng là: D
CÂU HỎI 2:
Ví dụ nào sau đây là đúng cấu trúc dữ liệu JSON?
A.
{name: "John", age: 25}
B.
{"name": "John", "age": 25}
C.
[name: "John", age: 25]
D.
("name": "John", "age": 25)
Đáp án đúng là: B
CÂU HỎI 3:
Ngôn ngữ lập trình nào thường sử dụng JSON để trao đổi dữ liệu?
A.
Chỉ JavaScript
B.
Chỉ Python
C.
Chỉ JavaScript và Python
D.
Nhiều ngôn ngữ lập trình khác nhau, không chỉ Python và JavaScript
Đáp án đúng là: D
CÂU HỎI 4:
Giá trị null biểu diễn dữ liệu gì trong JSON?
A.
Chuỗi rỗng
B.
Không có giá trị
C.
Giá trị 0
D.
Giá bị boolean True
Đáp án đúng là: B');
INSERT INTO homework_assignments (id, course_code, course_name, session_number, title, source_file, problem_text) VALUES ('PTI-07', 'PTI', 'Coding - App Producer', 7, '', '[PTI - Homework] Buổi 7.docx', 'HOMEWORK: BUỔI 7
Bộ môn: Coding
Năm môn: App Producer - Intensive
TRẮC NGHIỆM
CÂU HỎI 1:
Mục đích sử dụng của QListWidget là gì?
A.
Vẽ hình trên GUI
B.
Hiển thị danh sách các phần tử
C.
Hiển thị các file đa phương tiện
D.
Xử lý tín hiệu nhập vào từ bàn phím
Đáp án đúng là: B
CÂU HỎI 2:
Đâu là phương thức để thêm phần tử vào một QListWidget?
A.
addEntry()
B.
addItem()
C.
insertItem()
D.
appendItem()
Đáp án đúng là: B
CÂU HỎI 3:
Hàm nào sau đây được sử dụng để xoá hết tất cả các phần tử trong QListWidget?
A.
clearItems()
B.
removeAll()
C.
deleteAllItems()
D.
clear()
Đáp án đúng là: D
CÂU HỎI 4:
Đoạn code sau có vấn đề gì?
from PyQt6.QtWidgets import QListWidget, QApplication, QWidget, QVBoxLayout
class MyWidget(QWidget):
def __init__(self):
super().__init__()
self.list_widget = QListWidget()
self.setup_ui()
def setup_ui(self):
layout = QVBoxLayout()
layout.addWidget(self.list_widget)
self.setLayout(layout)
if __name__ == "__main__":
app = QApplication([])
window = MyWidget()
window.show()
app.exec()
A.
QListWidget không có phần tử.
B.
self.list_widget chưa được thêm vào layout.
C.
QApplication bị thừa.
D.
Không có vấn đề.
Đáp án đúng là: B
CÂU HỎI 5:
Đoạn code sau có vấn đề gì?
from PyQt6.QtWidgets import QApplication, QWidget, QLabel, QLineEdit, QPushButton, QVBoxLayout
class CRUDForm(QWidget):
def __init__(self):
super().__init__()
self.name_input = QLineEdit()
self.age_input = QLineEdit()
add_button = QPushButton(''Add Record'')
add_button.clicked.connect(self.add_record)
layout = QVBoxLayout()
layout.addWidget(QLabel(''Name:''))
layout.addWidget(self.name_input)
layout.addWidget(QLabel(''Age:''))
layout.addWidget(self.age_input)
layout.addWidget(add_button)
self.setLayout(layout)
def add_record(self):
name = self.name_input.text()
age = self.age_input.text()
# Code to add the record to the data source
if __name__ == ''__main__'':
app = QApplication([])
form = CRUDForm()
form.show()
app.exec()
A.
self.name_input và self.age_input cần được khai báo như thuộc tính lớp.
B.
Phương thức add_record không xử lý trường hợp input bị trống.
C.
Layout bị thiếu nhãn để cho người dùng dễ hiểu hơn.
D.
Không có vấn đề.
Đáp án đúng là: B
THỰC HÀNH
ĐỀ BÀI:
Vào cuối tuần, bạn có dịp đi chơi ở vườn bách thú và ghé thăm chú Sơn quản lý. Trong lúc thăm chú Sơn làm việc, bạn để ý rằng mỗi khi sở thú có thành viên mới, chú Sơn phải nhờ con trai biết lập trình để nhập thông tin vào chương trình quản lý.
Bạn muốn giúp chú Sơn vẫn có thể thêm/xóa thành viên mà không cần sự trợ giúp của con trai.
Hãy thiết kế giao diện sử dụng PyQt, tham khảo các phần tử sau:
Trang chào mừng đến với sở thú.
Trang quản lý các thành viên của sở thú:
Danh sách các con vật trong sở thú
Các nút để thêm và xóa con vật trong sở thú
Hộp thoại hiển thị khi nhập thông tin của các con vật
Hộp thoại xác nhận khi xóa con vật
HƯỚNG DẪN:
Giao diện tham khảo');
INSERT INTO homework_assignments (id, course_code, course_name, session_number, title, source_file, problem_text) VALUES ('PTI-04', 'PTI', 'Coding - App Producer', 4, '', '[PTI - Homework] Buổi 4.docx', 'HOMEWORK: BUỔI 4
Bộ môn: Coding
Năm môn: App Producer - Intensive
TRẮC NGHIỆM (5đ)
CÂU HỎI 1:
Trong danh sách đối tượng Python, phương thức nào sau đây được sử dụng để thay đổi giá trị của thuộc tính?
A.
modify()
B.
update()
C.
change()
D.
my_list[0].attribute = new_value
Đáp án đúng là: D
CÂU HỎI 2:
Cho đoạn code sau:
class Book:
def __init__(self, title, author, genre):
self.title = title
self.author = author
self.genre = genre
# Sample list of Book objects
bookstore = [
Book("Hà Nội Băm Sáu Phố Phường", "Thạch Lam", "Bút ký"),
Book("Chí Phèo", "Nam Cao", "Tiểu thuyết"),
Book("Truyền Kiều", "", "Truyện Nôm").
Book("Mắt Biếc", "Nguyễn Nhật Ánh", "Tiểu thuyết"),
]
Để cập nhật tên tác giả của sách tên ''Truyện Kiều'' trong danh sách đối tượng bookstore, ta sử dụng lệnh:
A.
bookstore[2].author = “Nguyễn Du”
B.
bookstore.update(2, {''author'': Nguyễn Du''})
C.
bookstore.update(book, author=''Nguyễn Du'')
D.
bookstore[2][''author''] = "Nguyễn Du"
Đáp án đúng là: A
CÂU HỎI 3:
Đoạn code sau có vấn đề gì?
nums = [1,2,3,4,5]
for i in range(len(nums)):
If nums[i] % 2 == 0:
nums.remove(nums[i])
A.
nums không phải danh sách đối tượng.
B.
Sử dụng pop thay vì remove để xoá phần tử.
C.
Không nên xóa phần tử khi ta đang duyệt danh sách theo độ dài.
D.
Không có vấn đề gì.
Đáp án đúng là: C
CÂU HỎI 4:
Để sắp xếp danh sách bookstore theo tên của sách, ta sử dụng lệnh:
A.
bookstore.sort(key=lambda b: b.title)
B.
bookstore.order_by(title)
C.
bookstore.sorted(title)
D.
bookstore.sort_by(title)
Đáp án đúng là: A
CÂU HỎI 5:
Phương thức nào sau đây cho phép thêm đối tượng vào cuối danh sách trong Python?
A.
append()
B.
add()
C.
insert()
D.
extend()
Đáp án đúng là: A
THỰC HÀNH (5đ)
ĐỀ BÀI:
Với lớp Animal và danh sách đối tượng đã tạo từ bài trước,
Hãy viết thêm các hàm sau:
Sắp xếp tên của các con vật theo thứ tự ngược lại của bảng chữ cái sort_zoo(animal_list)
In ra màn hình tên các con vật bắt đầu bằng chữ cái “L” filter_zoo(begin=”L”)
HƯỚNG DẪN:
class Animal:
def __init__(self, name, species, sound):
self.name = name
self.species = species
self.sound = sound
def make_sound(self):
print(f"{self.name} says {self.sound}")
def sort_zoo(animal_list):
animal_list = sorted(animal_list, key=lambda animal: animal.name, reverse=True)
return animal_list
def filter_zoo(animal_list:list, begin="a"):
animal_list = filter(lambda animal: animal.name.startswith(begin), animal_list)
return animal_list
zoo = [
Animal("Lion", "Mammal", "Roar"),
Animal("Elephant", "Mammal", "Trumpet"),
Animal("Monkey", "Mammal", "Chatter"),
Animal("Parrot", "Bird", "Squawk"),
Animal("Snake", "Reptile", "Hiss"),
]
zoo = sort_zoo(zoo)
for animal in zoo:
print(f"{animal.name} - {animal.species}")
for animal in filter_zoo(zoo, begin="L"):
print(f"{animal.name} - {animal.species}")');
INSERT INTO homework_assignments (id, course_code, course_name, session_number, title, source_file, problem_text) VALUES ('PTI-02', 'PTI', 'Coding - App Producer', 2, '', '[PTI - Homework] Buổi 2.docx', 'HOMEWORK: BUỔI 2
Bộ môn: Coding
Năm môn: App Producer - Intensive
TRẮC NGHIỆM (7đ)
CÂU HỎI 1:
_____ là đại diện cho thực thể trong thế giới thực có thuộc tính và hành vi.
A.
Lớp
B.
Đối tượng
C.
Phương thức
D.
Toán tử
Đáp án đúng là: B
CÂU HỎI 2:
Đâu là kết quả in ra màn hình của đoạn code Python sau:
A.
Chương trình bị lỗi vì hàm __init__ không được có giá trị mặc định
B.
Không có gì hiển thị trên màn hình.
C.
“Hello World” được hiện lên màn hình.
D.
Chương trình lỗi vì hàm display không có tham số truyền vào.
Đáp án đúng là: C
CÂU HỎI 3:
Đâu là kết quả in ra màn hình của đoạn code Python sau:
A.
Chương trình chạy được, không có gì hiển thị lên màn hình
B.
Hiển thị 0, là giá trị mặc định.
C.
Lỗi do cần một đối số khi khởi tạo đối tượng.
D.
Lỗi do hàm display cần đối số bổ sung,
Đáp án đúng là: C
CÂU HỎI 4:
Đâu là kết quả in ra màn hình đoạn code Python sau:
A.
Lỗi vì không thể gọi hàm Change bên trong hàm __init__
B.
‘New’ được in ra màn hình.
C.
‘Old’ được in ra màn hình.
D.
Không có gì in ra màn hình.
Đáp án đúng là: C
CÂU HỎI 5:
Để kích hoạt cửa sổ chính, ta sử dụng phương thức nào của class QMainWindow?
A.
activate()
B.
show()
C.
enable()
D.
open()
Đáp án đúng là: B
CÂU HỎI 6:
Để tạo một nút nhấn trong PyQt6, ta sử dụng class nào?
A.
QPushButton
B.
QButton
C.
QButton
D.
QWidget
Đáp án đúng là: A
CÂU HỎI 7:
Để đặt văn bản cho một nút nhấn, ta sử dụng thuộc tính nào?
A.
text()
B.
label()
C.
name()
D.
title()
Đáp án đúng là: A
THỰC HÀNH (3đ)
ĐỀ BÀI:
Hãy lập trình ứng dụng máy tính cầm tay sử dụng thư viện PyQt6 để tạo giao diện. Yêu cầu:
Máy tính thực hiện được các phép tính cơ bản bao gồm cộng, trừ, nhân, chia.
Xây dựng giao diện máy tính với bố cục hợp lý.
HƯỚNG DẪN:
Gợi ý giao diện:
Code mẫu (Giao diện có thể kéo thả):
import sys
from PyQt6.QtWidgets import QApplication, QWidget, QVBoxLayout, QGridLayout, QPushButton, QLineEdit
from PyQt6.QtGui import QFont
class CalculatorApp(QWidget):
def __init__(self):
super().__init__()
self.init_ui()
def init_ui(self):
self.result_line_edit = QLineEdit(self)
self.result_line_edit.setReadOnly(True)
layout = QVBoxLayout()
layout.addWidget(self.result_line_edit)
buttons = [
''7'', ''8'', ''9'', ''/'',
''4'', ''5'', ''6'', ''*'',
''1'', ''2'', ''3'', ''-'',
''0'', ''.'', ''='', ''+''
]
grid_layout = QGridLayout()
row, col = 0, 0
for button_text in buttons:
button = QPushButton(button_text, self)
button.clicked.connect(self.on_button_click)
grid_layout.addWidget(button, row, col)
col += 1
if col > 3:
col = 0
row += 1
layout.addLayout(grid_layout)
self.setLayout(layout)
self.setStyleSheet("""
QPushButton {
background-color: #4CAF50;
color: white;
border: 1px solid gray;
border-radius: 5px;
padding: 10px;
font-size: 18px;
}
QLineEdit {
background-color: #333;
color: white;
border: 1px solid gray;
border-radius: 5px;
padding: 10px;
font-size: 18px;
}
""")
self.setWindowTitle(''Calculator'')
self.setGeometry(100, 100, 300, 400)
def on_button_click(self):
sender = self.sender()
current_text = self.result_line_edit.text()
if sender.text() == ''='':
try:
result = str(eval(current_text))
self.result_line_edit.setText(result)
except Exception as e:
self.result_line_edit.setText(''Error'')
else:
self.result_line_edit.setText(current_text + sender.text())
def main():
app = QApplication(sys.argv)
calc_app = CalculatorApp()
calc_app.show()
sys.exit(app.exec())
if __name__ == ''__main__'':
main()');
INSERT INTO homework_assignments (id, course_code, course_name, session_number, title, source_file, problem_text) VALUES ('PTI-01', 'PTI', 'Coding - App Producer', 1, '', '[PTI - Homework] Buổi 1.docx', 'HOMEWORK: BUỔI 1
Bộ môn: Coding
Năm môn: App Producer - Intensive
TRẮC NGHIỆM (5đ)
CÂU HỎI 1:
Phần mềm desktop viết bởi Python và thư viện PyQt cần có các yếu tố nào sau đây?
A.
Chức năng
B.
Nội dung
C.
Giao diện và màu sắc
D.
Cả 3 yếu tố trên
Đáp án đúng là: D
CÂU HỎI 2:
Mô hình thác nước gồm bao nhiêu bước?
A.
4
B.
5
C.
6
D.
7
Đáp án đúng là: B
CÂU HỎI 3:
Ở bước “Thiết kế” trong mô hình thác nước, ta cần làm gì?
A.
Xác định đối tượng và mục tiêu của phần mềm
B.
Lên kế hoạch xây dựng chức năng và giao diện cụ thể
C.
Bắt tay vào thiết kế giao diện và lập trình chức năng
D.
Chia sẻ cho bạn bè
Đáp án đúng là: B
CÂU HỎI 4:
Bước nào sau đây KHÔNG có trong kế hoạch phát triển phần mềm?
A.
Mục tiêu dự án
B.
Yêu cầu dự án
C.
Xác định nền tảng của dự án
D.
Thông tin liên lạc của thành viên dự án
Đáp án đúng là: D
CÂU HỎI 5:
Trong mô hình thác nước, ở thời điểm nào thì cần tiến hành kiểm thử và sửa lỗi (testing & bug fixing)?
A.
Sau khi code
B.
Trước khi code
C.
Xuyên suốt quá trình phát triển
D.
Ở cuối dự án
Đáp án đúng là: D
THỰC HÀNH (5đ)
ĐỀ BÀI:
Bạn An và các bạn tại lớp học Python muốn cùng nhau phát triển một ứng dụng quản lý sách và tài liệu tham khảo.
Là quản lý của nhóm, bạn xây dựng kế hoạch phát triển phần mềm cho nhóm của An.
HƯỚNG DẪN:
Sử dụng mô hình thác nước để lên kế hoạch.');
INSERT INTO homework_assignments (id, course_code, course_name, session_number, title, source_file, problem_text) VALUES ('JSB-06', 'JSB', 'Coding Web Developer', 6, '', '[JSB - Homework] Buổi 6.docx', 'BÀI TẬP VỀ NHÀ: BUỔI 6
Bộ môn: Coding
Năm môn: Web Developer - Basic
Độ tuổi học viên: 13 - 17 Tuổi
Thời lượng: 120 phút
TRẮC NGHIỆM
CÂU HỎI 1:
Bootstrap là gì?
A.
Một ngôn ngữ lập trình mới
B.
Một framework front-end phổ biến
C.
Một loại cơ sở dữ liệu
D.
Một hệ điều hành
Đáp án đúng là:
CÂU HỎI 2:
Bootstrap bắt đầu như một dự án nội bộ của công ty nào?
A.
Facebook
B.
Google
C.
Twitter
D.
Microsoft
Đáp án đúng là:
CÂU HỎI 3:
Bootstrap chủ yếu bao gồm những gì?
A.
HTML và CSS
B.
JavaScript và Ruby
C.
Python và C++
D.
CSS và JavaScript
Đáp án đúng là:
CÂU HỎI 4:
Để sử dụng Bootstrap, bạn cần sao chép và dán stylesheet vào thẻ nào?
A.
<footer>
B.
<body>
C.
<head>
D.
<title>
Đáp án đúng là:
CÂU HỎI 5:
Bootstrap giúp phát triển web nhanh chóng và hỗ trợ trong việc tạo ra các trang web nào?
A.
Chỉ có trang web tĩnh
B.
Chỉ có trang web động
C.
Các trang web đáp ứng và thân thiện với di động
D.
Các trang web chỉ dành cho desktop
Đáp án đúng là:
CÂU HỎI 6:
Nguyên tắc cơ bản nào trong thiết kế web liên quan đến việc phân phối các yếu tố thiết kế trên trang?
A.
Cân đối
B.
Đối xứng
C.
Nhấn mạnh
D.
Tương phản
Đáp án đúng là:
CÂU HỎI 7:
Bánh xe màu là gì?
A.
Một loại bánh ngọt
B.
Một công cụ thiết kế web
C.
Một công cụ hữu ích để hình dung mối quan hệ giữa các màu sắc
D.
Một đoạn mã HTML
Đáp án đúng là:
CÂU HỎI 8:
Sự phối hợp màu sắc liên quan đến việc gì?
A.
Chọn màu sắc phù hợp với thương hiệu
B.
Sắp xếp các màu sắc theo cách hài hòa và thẩm mỹ
C.
Tạo ra điểm nhấn trong thiết kế
D.
Tất cả các phương án trên
Đáp án đúng là:
CÂU HỎI 9:
Công cụ nào sau đây không phải là một công cụ thiết kế web phổ biến?
A.
Photoshop.
B.
Figma.
C.
Adobe XD.
D.
Bootstrap.
Đáp án đúng là:
CÂU HỎI 10:
Phương pháp nào không phải là cách áp dụng lý thuyết màu sắc trong lập trình web?
A.
Chọn màu sắc phù hợp với thương hiệu.
B.
Sử dụng màu sắc để cải thiện khả năng đọc.
C.
Tạo ra điểm nhấn bằng cách sử dụng màu sắc tương phản mạnh.
D.
Tăng cường hiệu ứng animation bằng màu sắc.
Đáp án đúng là:
THỰC HÀNH
ĐỀ BÀI 1:
Xây dựng một trang landing page hoàn chỉnh với bootstrap
HƯỚNG DẪN:
Sử dụng những phần tử như navbar, carousel, v.v. của bootstrap');
INSERT INTO homework_assignments (id, course_code, course_name, session_number, title, source_file, problem_text) VALUES ('JSB-03', 'JSB', 'Coding Web Developer', 3, '', '[JSB - Homework] Buổi 3.docx', 'BÀI TẬP VỀ NHÀ: BUỔI 3
Bộ môn: Coding
Năm môn: Web Developer - Basic
Độ tuổi học viên: 13 - 17 Tuổi
Thời lượng: 120 phút
TRẮC NGHIỆM
CÂU HỎI 1:
CSS là viết tắt của gì?
A.
Cascading Style Sheets
B.
Creative Style Sheets
C.
Computer Style Sheets
D.
Colorful Style Sheets
Đáp án đúng là:
CÂU HỎI 2:
Thuộc tính CSS nào được sử dụng để thay đổi màu sắc của văn bản?
A.
font-size
B.
color
C.
padding
D.
margin
Đáp án đúng là:
CÂU HỎI 3:
Cách nào sau đây không phải là cách để liên kết tệp CSS vào trang web?
A.
Sử dụng thẻ <link>
B.
Sử dụng thuộc tính style
C.
Sử dụng thẻ <style>
D.
Sử dụng thuộc tính src
Đáp án đúng là:
CÂU HỎI 4:
DevTools trong trình duyệt web được sử dụng cho mục đích nào sau đây?
A.
Gỡ lỗi
B.
Thêm hiệu ứng chuyển động
C.
Kiểm tra thời gian tải trang
D.
Chỉnh sửa nội dung của trang web
Đáp án đúng là:
CÂU HỎI 5:
Trong CSS, thuộc tính nào được sử dụng để xác định kích thước của font chữ?
A.
font-family
B.
font-size
C.
color
D.
text-align
Đáp án đúng là:
CÂU HỎI 6:
Box Model trong CSS bao gồm các thành phần nào sau đây?
A.
Content, Padding, Margin
B.
Padding, Border, Margin
C.
Content, Border, Margin
D.
Content, Padding, Border, Margin
Đáp án đúng là:
CÂU HỎI 7:
Thuộc tính CSS nào giúp đơn giản hóa việc tính toán kích thước của phần tử?
A.
box-modeling
B.
box-content
C.
box-sizing
D.
box-layout
Đáp án đúng là:
CÂU HỎI 8:
Để kiểm tra những phần tử của của trang web, chúng ta sử dụng chức năng nào trong DevTools?
A.
Elements
B.
Network
C.
Sources
D.
Performance
Đáp án đúng là:
CÂU HỎI 9:
Để tạo khoảng cách giữa nội dung và viền của một phần tử, chúng ta sử dụng thuộc tính CSS nào?
A.
padding
B.
margin
C.
border
D.
content-spacing
Đáp án đúng là:
CÂU HỎI 10:
Cách nào sau đây là cách tốt nhất để áp dụng CSS vào trang web?
A.
Sử dụng thuộc tính style trong các thẻ HTML
B.
Sử dụng thẻ <style> để viết mã CSS trong trang HTML
C.
Sử dụng thẻ <link> để liên kết một tệp CSS ngoài
D.
Sử dụng JavaScript để thêm CSS vào trang web
Đáp án đúng là:
THỰC HÀNH
ĐỀ BÀI 1:
Thêm style cho trang portfolio bằng css
HƯỚNG DẪN:
Thay đổi màu sắc chữ, thay đổi khoảng cách giữa các phần tử trong trang portfolio đã tạo ở buổi 2
ĐỀ BÀI 2:
Xây dựng trang navbar ngang với những phần tử đơn giản
HƯỚNG DẪN:
Thanh menu ngang gồm:
1 hình ảnh Logo
Vài link dẫn đến những trang khác nhau
Gợi ý:
Dùng thuộc tính: display: inline cho những phần tử con để đưa chúng về cùng 1 hàng');
INSERT INTO homework_assignments (id, course_code, course_name, session_number, title, source_file, problem_text) VALUES ('JSB-07', 'JSB', 'Coding Web Developer', 7, '', '[JSB - Homework] Buổi 7.docx', 'BÀI TẬP VỀ NHÀ: BUỔI 7
Bộ môn: Coding
Năm môn: Web Developer - Basic
Độ tuổi học viên: 13 - 17 Tuổi
Thời lượng: 120 phút
TRẮC NGHIỆM
CÂU HỎI 1:
Khi chọn font chữ cho trang web, yếu tố nào cần được xem xét đầu tiên?
A.
Tính tương thích với trình duyệt
B.
Phù hợp với màu sắc tổng thể của trang web
C.
Mục đích của trang web
D.
Sự dễ đọc trên mọi thiết bị
Đáp án đúng là:
CÂU HỎI 2:
Font chữ nào thường được sử dụng trong các trang web chuyên nghiệp như sách, báo?
A.
Sans-serif
B.
Display
C.
Handwritten
D.
Serif
Đáp án đúng là:
CÂU HỎI 3:
Khi sử dụng font chữ cho trang web dành cho trẻ em, yếu tố nào quan trọng nhất cần xem xét?
A.
Đối tượng mục tiêu
B.
Tính tương thích
C.
Mục đích của trang web
D.
Tính dễ đọc
Đáp án đúng là:
CÂU HỎI 4:
Font chữ nào thường được sử dụng trong các tiêu đề, biển hiệu, và poster lớn?
A.
Serif
B.
Sans-serif
C.
Display
D.
Handwritten
Đáp án đúng là:
CÂU HỎI 5:
Để tạo sự cân đối và hài hòa trong văn bản, ta có thể sử dụng các phương pháp nào sau đây?
A.
Leading, kerning, tracking
B.
Tăng kích thước chữ
C.
Thay đổi màu sắc chữ
D.
Giảm khoảng cách giữa các dòng
Đáp án đúng là:
CÂU HỎI 6:
Thành phần nào không thuộc vào bố cục website?
A.
Header
B.
Content
C.
Footer
D.
Sidebar
Đáp án đúng là:
CÂU HỎI 7:
Quy tắc ba trong thiết kế web nhằm vào mục đích gì?
A.
Tạo sự hấp dẫn và cân đối
B.
Tạo sự tương tác dễ dàng
C.
Tạo sự nhấn mạnh
D.
Tạo sự thống nhất
Đáp án đúng là:
CÂU HỎI 8:
Không gian trống trong thiết kế web giúp làm gì?
A.
Tạo sự chật chội cho trang web
B.
Tạo sự rối mắt cho người dùng
C.
Tạo sự tập trung và cấu trúc
D.
Tạo sự phức tạp cho giao diện
Đáp án đúng là:
CÂU HỎI 9:
Hệ thống lưới được sử dụng để làm gì trong thiết kế web?
A.
Tăng tính đồng nhất
B.
Tạo sự phức tạp
C.
Tạo sự không gian trống
D.
Tạo sự hấp dẫn
Đáp án đúng là:
CÂU HỎI 10:
Mục đích chính của việc quản lý "ATTENTION" trong thiết kế giao diện người dùng là gì?
A.
Tạo sự chú ý từ người dùng
B.
Tạo sự phức tạp cho trang web
C.
Tạo sự nhấn mạnh các phần quan trọng
D.
Tạo sự không đồng nhất
Đáp án đúng là:
THỰC HÀNH
ĐỀ BÀI 1:
Xây dựng trang landing page hoàn chỉnh
HƯỚNG DẪN:
Yêu cầu đầy đủ các phần
Header
Navbar
Title
Features
Testimonials
Pricing
Call to Action
Footer');
INSERT INTO homework_assignments (id, course_code, course_name, session_number, title, source_file, problem_text) VALUES ('JSB-08', 'JSB', 'Coding Web Developer', 8, '', '[JSB - Homework] Buổi 8.docx', 'BÀI TẬP VỀ NHÀ: BUỔI 8
Bộ môn: Coding
Năm môn: Web Developer - Basic
Độ tuổi học viên: 13 - 17 Tuổi
Thời lượng: 120 phút
TRẮC NGHIỆM
CÂU HỎI 1:
Thẻ nào được sử dụng để tạo một biểu mẫu trên trang web?
A.
<table>
B.
<form>
C.
<input>
D.
<div>
Đáp án đúng là:
CÂU HỎI 2:
Thuộc tính nào của thẻ <form> chỉ định đường dẫn URL đến trang nhận dữ liệu từ biểu mẫu khi nó được gửi?
A.
action
B.
method
C.
enctype
D.
target
Đáp án đúng là:
CÂU HỎI 3:
Phương thức nào được sử dụng để gửi dữ liệu từ biểu mẫu mà không hiển thị trên URL?
A.
GET
B.
POST
C.
PUT
D.
PATCH
Đáp án đúng là:
CÂU HỎI 4:
Thuộc tính nào của thẻ <input> được sử dụng để tạo một trường nhập liệu yêu cầu người dùng nhập mật khẩu?
A.
type="text"
B.
type="password"
C.
type="email"
D.
type="submit"
Đáp án đúng là:
CÂU HỎI 5:
Loại <input> nào cho phép người dùng chọn một hoặc nhiều tệp từ máy tính của họ?
A.
type="text"
B.
type="file"
C.
type="checkbox"
D.
type="radio"
Đáp án đúng là:
CÂU HỎI 6:
Form đăng nhập/đăng ký thường thu thập thông tin gì từ người dùng?
A.
Tên, địa chỉ, số điện thoại
B.
Mật khẩu, email, tên đăng nhập
C.
Nội dung tin nhắn, email
D.
Tên, số thẻ tín dụng, ngày hết hạn
Đáp án đúng là:
CÂU HỎI 7:
Để tạo một trường nhập liệu yêu cầu người dùng nhập email, thuộc tính nào của thẻ <input> được sử dụng?
A.
type="text"
B.
type="email"
C.
type="password"
D.
type="submit"
Đáp án đúng là:
CÂU HỎI 8:
Định dạng dữ liệu nào được khuyến nghị cho thuộc tính enctype khi người dùng sẽ tải lên một tệp qua biểu mẫu?
A.
application/x-www-form-urlencoded
B.
multipart/form-data
C.
text/plain
D.
application/json
Đáp án đúng là:
CÂU HỎI 9:
Khi dữ liệu từ biểu mẫu được gửi đến máy chủ, nó được xử lý bằng cách nào?
A.
JavaScript
B.
AJAX
C.
PHP
D.
HTML
Đáp án đúng là:
CÂU HỎI 10:
Mục đích chính của việc sử dụng thẻ <label> trong biểu mẫu là gì?
A.
Mã hóa dữ liệu người dùng
B.
Tạo mô tả cho trường nhập liệu
C.
Xác định phương thức gửi dữ liệu
D.
Chỉ định đường dẫn URL cho biểu mẫu
Đáp án đúng là:
THỰC HÀNH
ĐỀ BÀI 1:
Xây dựng form register, login
HƯỚNG DẪN:
Form register yêu cầu:
Username
Email
Password
Confirm password
Form login yêu cầu:
Username
Password
ĐỀ BÀI 2:
(Nâng cao) Validation cho form vừa tạo
HƯỚNG DẪN:
Form register yêu cầu:
Username >=6 và <=18 kí tự
Email đúng định dạng
Mật khẩu >=6 và <=18 kí tự
Xác nhận mật khẩu giống nhau
Form login yêu cầu:
Username >=6 và <=18 kí tự
Mật khẩu >=6 và <=18 kí tự');
INSERT INTO homework_assignments (id, course_code, course_name, session_number, title, source_file, problem_text) VALUES ('JSB-04', 'JSB', 'Coding Web Developer', 4, '', '[JSB - Homework] Buổi 4.docx', 'BÀI TẬP VỀ NHÀ: BUỔI 4
Bộ môn: Coding
Năm môn: Web Developer - Basic
Độ tuổi học viên: 13 - 17 Tuổi
Thời lượng: 120 phút
TRẮC NGHIỆM
CÂU HỎI 1:
Đâu là thứ tự ưu tiên của CSS từ cao đến thấp?
A.
External CSS, Inline CSS, Internal CSS
B.
Internal CSS, External CSS, Inline CSS
C.
Inline CSS, Internal CSS, External CSS
D.
Inline CSS, External CSS, Internal CSS
Đáp án đúng là:
CÂU HỎI 2:
Selector nào có mức độ ưu tiên cao nhất trong CSS?
A.
Class selector
B.
Tag selector
C.
ID selector
D.
Universal selector
Đáp án đúng là:
CÂU HỎI 3:
Thuộc tính nào trong CSS sẽ xác định vị trí tương đối của một phần tử?
A.
position: static
B.
position: relative
C.
position: absolute
D.
position: fixed
Đáp án đúng là:
CÂU HỎI 4:
Selector nào trong CSS được sử dụng để chọn phần tử HTML dựa trên ID của nó?
A.
.class
B.
#id
C.
tagname
D.
*
Đáp án đúng là:
CÂU HỎI 5:
Selector nào trong CSS có thứ tự ưu tiên cao nhất khi áp dụng kiểu dáng?
A.
Selector tag
B.
Selector class
C.
Selector ID
D.
Selector attribute
Đáp án đúng là:
CÂU HỎI 6:
Trong CSS, absolute positioning dựa vào điểm tham chiếu nào để xác định vị trí của phần tử?
A.
Vị trí tương đối so với viewport
B.
Vị trí tương đối so với gốc nearest positioned ancestor
C.
Vị trí mặc định của phần tử
D.
Vị trí tương đối so với phần tử cha của nó
Đáp án đúng là:
CÂU HỎI 7:
Thuộc tính nào của CSS được sử dụng để di chuyển một phần tử với relative positioning?
A.
move-top, move-bottom, move-left, move-right
B.
top, bottom, left, right
C.
up, down, left, right
D.
relative-top, relative-bottom, relative-left, relative-right
Đáp án đúng là:
CÂU HỎI 8:
Thứ tự ưu tiên của các selector từ cao đến thấp là gì?
A.
ID, Class, Tag
B.
Tag, Class, ID
C.
ID, Tag, Class
D.
Class, ID, Tag
Đáp án đúng là:
CÂU HỎI 9:
Selector nào có mức độ ưu tiên thấp nhất trong CSS?
A.
Universal selector
B.
Tag selector
C.
Class selector
D.
ID selector
Đáp án đúng là:
CÂU HỎI 10:
CSS Positioning cho phép làm gì?
A.
Xác định vị trí của các phần tử dựa trên thứ tự xuất hiện trong tài liệu HTML
B.
Tạo các hiệu ứng di chuyển cho các phần tử
C.
Đặt các phần tử chồng lên nhau một cách dễ dàng
D.
Xác định vị trí của các phần tử dựa trên vị trí của phần tử cha
Đáp án đúng là:
THỰC HÀNH
ĐỀ BÀI 1:
Tạo một trang bán hàng với các card sản phẩm và có button “Mua ngay” ở trên hình ảnh sản phẩm
HƯỚNG DẪN:
Sử dụng thuộc tính position relative và absolute để căn chỉnh vị trí phần tử
ĐỀ BÀI 2:
Cố định trang navbar / sidebar vào phía trên của trang web
HƯỚNG DẪN:
Sử dụng position fixed hoặc position sticky');
INSERT INTO homework_assignments (id, course_code, course_name, session_number, title, source_file, problem_text) VALUES ('JSB-02', 'JSB', 'Coding Web Developer', 2, '', '[JSB - Homework] Buổi 2.docx', 'BÀI TẬP VỀ NHÀ: BUỔI 2
Bộ môn: Coding
Năm môn: Web Developer - Basic
Độ tuổi học viên: 13 - 17 Tuổi
Thời lượng: 120 phút
TRẮC NGHIỆM
CÂU HỎI 1:
Trong HTML, để tạo một danh sách không có thứ tự, chúng ta sử dụng thẻ nào sau đây?
A.
<ul>
B.
<ol>
C.
<li>
D.
<dl>
Đáp án đúng là:
CÂU HỎI 2:
Thẻ HTML nào được sử dụng để tạo liên kết đến một trang web khác?
A.
<link>
B.
<a>
C.
<href>
D.
<url>
Đáp án đúng là:
CÂU HỎI 3:
Thuộc tính nào của thẻ <img> được sử dụng để cung cấp văn bản thay thế cho hình ảnh?
A.
title
B.
alt
C.
src
D.
href
Đáp án đúng là:
CÂU HỎI 4:
Khái niệm nào sau đây mô tả đúng về thẻ <pre> trong HTML?
A.
Được sử dụng để tạo liên kết đến một vị trí khác trên cùng trang web
B.
Được sử dụng để hiển thị một hình ảnh trên website
C.
Được sử dụng để định dạng văn bản có định dạng cố định
D.
Được sử dụng để tạo danh sách không có thứ tự.
Đáp án đúng là:
CÂU HỎI 5:
Trong HTML, để tạo một trang web riêng lẻ trong một website, chúng ta sử dụng khái niệm nào sau đây?
A.
Page
B.
Section
C.
Block
D.
Webpage
Đáp án đúng là:
CÂU HỎI 6:
Để tạo một liên kết mở trong một tab mới, chúng ta sử dụng thuộc tính nào của thẻ <a>?
A.
target="_blank"
B.
target="_self”
C.
target="_parent"
D.
target="_top"
Đáp án đúng là:
CÂU HỎI 7:
Thuộc tính nào của thẻ <a> được sử dụng để chỉ định URL của trang mà liên kết sẽ dẫn đến?
A.
link
B.
url
C.
src
D.
href
Đáp án đúng là:
CÂU HỎI 8:
Thẻ nào trong HTML được sử dụng để tạo một danh sách có thứ tự?
A.
<ol>
B.
<ul>
C.
<li>
D.
<dl>
Đáp án đúng là:
CÂU HỎI 9:
Thẻ HTML nào được sử dụng để tạo cấu trúc phức tạp bằng cách đặt các thẻ HTML bên trong nhau?
A.
<block>
B.
<group>
C.
<div>
D.
<nested>
Đáp án đúng là:
CÂU HỎI 10:
Trong HTML, để tạo một đoạn trích dẫn được định dạng, chúng ta sử dụng thẻ nào sau đây?
A.
<quote>
B.
<blockquote>
C.
<cite>
D.
<excerpt>
Đáp án đúng là:
THỰC HÀNH
ĐỀ BÀI 1:
Xây dựng trang web Portfolio
HƯỚNG DẪN:
Gợi ý xây dựng sản phẩm: Hãy tạo một trang web đơn giản để giới thiệu bản thân. Trang web cần chứa các phần như tiêu đề, nội dung và chân trang.
Gợi ý cách thực hiện:
Tạo một file html mới với những cấu trúc html, head, body cơ bản
Phân chia các phần trong trang bằng thẻ <section>, <div>
Sử dụng những thẻ <p>, <ul>, <a> để hiển thị thông tin cá nhân như giới thiệu, tên, link dự án, link mạng xã hội, v.v.');
INSERT INTO homework_assignments (id, course_code, course_name, session_number, title, source_file, problem_text) VALUES ('JSB-01', 'JSB', 'Coding Web Developer', 1, '', '[JSB - Homework] Buổi 1.docx', 'BÀI TẬP VỀ NHÀ: BUỔI 1
Bộ môn: Coding
Năm môn: Web Developer - Basic
Độ tuổi học viên: 13 - 17 Tuổi
Thời lượng: 120 phút
TRẮC NGHIỆM
CÂU HỎI 1:
Tiêu chuẩn nào quy định các quy tắc và hướng dẫn cho việc phát triển website?
A.
W3C
B.
URL
C.
HTTPS
D.
HTML5
Đáp án đúng là:
CÂU HỎI 2:
Khái niệm nào dùng để chỉ địa chỉ trang web trên internet?
A.
W3C
B.
URL
C.
HTTPS
D.
HTML5
Đáp án đúng là:
CÂU HỎI 3:
Giao thức nào được sử dụng để bảo mật dữ liệu trên internet?
A.
W3C
B.
URL
C.
HTTPS
D.
HTML5
Đáp án đúng là:
CÂU HỎI 4:
HTML5 là phiên bản nào của ngôn ngữ đánh dấu siêu văn bản?
A.
1.0
B.
2.0
C.
3.0
D.
5.0
Đáp án đúng là:
CÂU HỎI 5:
Cú pháp của HTML5 được viết bằng ngôn ngữ nào?
A.
Python
B.
JavaScript
C.
CSS
D.
HTML
Đáp án đúng là:
CÂU HỎI 6:
IDE nào được giới thiệu và áp dụng trong buổi học?
A.
Visual Studio Code
B.
Sublime Text
C.
Notepad++
D.
Atom
Đáp án đúng là:
CÂU HỎI 7:
Để tạo và hiển thị một trang web đơn giản, chúng ta cần sử dụng ngôn ngữ nào?
A.
Python
B.
Javascript
C.
CSS
D.
HTML
Đáp án đúng là:
CÂU HỎI 8:
Thẻ nào dùng để tạo văn bản trong HTML?
A.
<div>
B.
<p>
C.
<span>
D.
<h1>
Đáp án đúng là:
CÂU HỎI 9:
Thư mục lập trình chứa các file và thư mục khác được gọi là gì?
A.
Folder
B.
File
C.
URL
D.
IDE
Đáp án đúng là:
CÂU HỎI 10:
Một trang web được xây dựng bằng HTML và CSS nhưng không chứa bất kỳ mã JavaScript nào được gọi là gì?
A.
Trang web tĩnh
B.
Trang web động
C.
Trang web tương tác
D.
Trang web đa phương tiện
Đáp án đúng là:
THỰC HÀNH
ĐỀ BÀI 1:
Xây dựng trang web hiển thị nội dung đơn giản
HƯỚNG DẪN:
Gợi ý xây dựng sản phẩm: Hãy tạo một trang web đơn giản để giới thiệu bản thân. Trang web cần chứa các phần như tiêu đề, nội dung và chân trang.
Gợi ý cách thực hiện:
Sử dụng Visual Studio Code để tạo một file HTML mới.
Sử dụng các thẻ HTML cơ bản như <html>, <head>, <title>, và <body> để xây dựng cấu trúc trang web.
Trong phần <body>, sử dụng các thẻ như <h1>, <p>, và các thẻ khác để giới thiệu thông tin về bản thân.
Kiểm tra kết quả bằng cách mở file HTML trong trình duyệt web.
ĐỀ BÀI 2:
Xây dựng trang web với cấu trúc dạng profile
HƯỚNG DẪN:
Gợi ý xây dựng sản phẩm: Hãy tạo một trang web dạng profile với các phần tử như tiêu đề, nội dung và danh sách thông tin.
Gợi ý cách thực hiện:
Tiếp tục sử dụng Visual Studio Code để tạo một file HTML mới.
Sử dụng các thẻ HTML cơ bản như <html>, <head>, <title>, và <body> để xây dựng cấu trúc trang web.
Trong phần <body>, sử dụng các thẻ như <header>, <h1>, <p>, và các thẻ khác để hiển thị thông tin trong profile.
Sử dụng thẻ <ul> và <li> để tạo danh sách thông tin về bản thân.
Kiểm tra kết quả bằng cách mở file HTML trong trình duyệt web.');
INSERT INTO homework_assignments (id, course_code, course_name, session_number, title, source_file, problem_text) VALUES ('JSB-05', 'JSB', 'Coding Web Developer', 5, '', '[JSB - Homework] Buổi 5.docx', 'BÀI TẬP VỀ NHÀ: BUỔI 5
Bộ môn: Coding
Năm môn: Web Developer - Basic
Độ tuổi học viên: 13 - 17 Tuổi
Thời lượng: 120 phút
TRẮC NGHIỆM
CÂU HỎI 1:
Thuộc tính nào trong CSS dùng để xác định kiểu hiển thị của một phần tử trên trang web?
A.
Flexbox
B.
Media Queries
C.
Display
D.
Grid
Đáp án đúng là:
CÂU HỎI 2:
Giá trị nào của thuộc tính display sẽ khiến một phần tử hiển thị như một khối và chiếm toàn bộ chiều rộng của container?
A.
inline
B.
inline-block
C.
block
D.
none
Đáp án đúng là:
CÂU HỎI 3:
Responsive Web Design (RWD) là gì?
A.
Một phương pháp thiết kế web chỉ dành cho máy tính để bàn.
B.
Một phương pháp thiết kế web chỉ dành cho điện thoại di động.
C.
Một phương pháp thiết kế web giúp trang web hiển thị tốt trên mọi thiết bị.
D.
Một phương pháp thiết kế web không cần quan tâm đến kích thước màn hình.
Đáp án đúng là:
CÂU HỎI 4:
Media Queries được sử dụng để làm gì trong CSS?
A.
Định dạng nội dung của trang web.
B.
Xác định kiểu hiển thị của phần tử.
C.
Áp dụng các style khác nhau dựa trên các đặc điểm của thiết bị truy cập.
D.
Tạo bố cục dạng lưới cho trang web.
Đáp án đúng là:
CÂU HỎI 5:
Thuộc tính nào trong Flexbox xác định cách sắp xếp các phần tử con theo chiều dọc trong container Flexbox?
A.
align-items
B.
justify-content
C.
flex-direction
D.
align-content
Đáp án đúng là:
CÂU HỎI 6:
Breakpoint là gì trong Responsive Web Design?
A.
Điểm giới hạn mà tại đó trang web sẽ tự động điều chỉnh bố cục để phù hợp với kích thước màn hình mới.
B.
Điểm giới hạn mà tại đó trang web sẽ không hiển thị nội dung.
C.
Điểm giới hạn mà tại đó trang web sẽ bắt đầu cuộn trang.
D.
Điểm giới hạn mà tại đó trang web sẽ tự động chuyển đổi giữa chế độ light và dark mode.
Đáp án đúng là:
CÂU HỎI 7:
Flex-grow là thuộc tính trong Flexbox để làm gì?
A.
Xác định mức độ co lại của phần tử con.
B.
Xác định mức độ co giãn của phần tử con.
C.
Xác định kích thước ban đầu của phần tử con.
D.
Xác định thứ tự sắp xếp của phần tử con.
Đáp án đúng là:
CÂU HỎI 8:
Đặc điểm nào dưới đây không phải là ưu điểm của mô hình layout Flexbox?
A.
Linh hoạt trong sắp xếp các phần tử con.
B.
Dễ sử dụng và hỗ trợ đa trình duyệt.
C.
Không cần thiết lập breakpoint cho Responsive Web Design.
D.
Tạo bố cục responsive cho mọi kích thước màn hình.
Đáp án đúng là:
CÂU HỎI 9:
Flex-direction trong Flexbox có bao nhiêu giá trị để xác định hướng sắp xếp của các phần tử con?
A.
2
B.
3
C.
4
D.
5
Đáp án đúng là:
CÂU HỎI 10:
Phát biểu nào sau đây không đúng về Responsive Web Design?
A.
RWD giúp trang web hiển thị và hoạt động tốt trên mọi thiết bị.
B.
RWD cải thiện trải nghiệm người dùng trên mọi thiết bị.
C.
RWD chỉ cần sử dụng một breakpoint duy nhất cho mọi trang web.
D.
RWD tăng cường SEO cho trang ư
Đáp án đúng là:
THỰC HÀNH
ĐỀ BÀI 1:
Xây dựng trang web bán hàng với những card sản phẩm được căn chỉnh bằng flexbox
HƯỚNG DẪN:
Sử dụng flexbox kết hợp với thuộc tính flex wrap để xây dựng grid sản phẩm
ĐỀ BÀI 2:
Xây dựng navbar hoàn chỉnh, căn lề tối ưu với flexbox
HƯỚNG DẪN:
Sử dụng các thuộc tính justify-content, align-items');
INSERT INTO homework_assignments (id, course_code, course_name, session_number, title, source_file, problem_text) VALUES ('JSA-04', 'JSA', 'Coding Web Developer', 4, '', '[JSA - Homework] Buổi 4.docx', 'BÀI TẬP VỀ NHÀ: BUỔI 4
Bộ môn: Coding
Năm môn: Web Developer - Advance
Độ tuổi học viên: 13 - 17 Tuổi
Thời lượng: 120 phút
TRẮC NGHIỆM
CÂU HỎI 1:
Cách để tạo một mảng trong JavaScript là gì?
A.
let arr = (1, 2, 3);
B.
let arr = [1, 2, 3];
C.
let arr = {1, 2, 3};
D.
let arr = array(1, 2, 3);
Đáp án đúng là:
CÂU HỎI 2:
Làm thế nào để thêm một field mới vào object hiện có trong JavaScript?
A.
object.property = value;
B.
object->property = value;
C.
object[property] = value;
D.
object.property(value);
Đáp án đúng là:
CÂU HỎI 3:
Phương thức nào có thể được sử dụng để tìm vị trí của một phần tử cụ thể trong một mảng?
A.
array.find()
B.
array.search()
C.
array.locate()
D.
array.indexOf()
Đáp án đúng là:
CÂU HỎI 4:
Đầu ra của đoạn mã dưới đây là gì?
A.
[1 2 3 4 5]
B.
...[1 2 3 4 5]
C.
1 2 3 4 5
D.
...1 2 3 4 5
Đáp án đúng là:
CÂU HỎI 5:
Mục đích của phương thức querySelector trong DOM là gì?
A.
Để chọn nhiều phần tử bằng tên lớp
B.
Để tìm một phần tử bằng ID của nó
C.
Để trả về phần tử đầu tiên khớp với CSS
D.
Để thêm một phần tử mới vào DOM
Đáp án đúng là: C
CÂU HỎI 6:
Phương thức “pop()” thực hiện điều nào sau đây:
A.
Hiển thị phần tử đầu tiên
B.
Giảm độ dài mảng đi 1
C.
Tăng chiều dài mảng thêm 1
D.
Không có đáp án nào chính xác
Đáp án đúng là:
CÂU HỎI 7:
Đâu KHÔNG phải cách để kiểm tra một giá trị có phải một mảng không?
A.
Array.isArray(value);
B.
value.constructor === Array
C.
typeof value === ''array''
D.
Object.prototype.toString.call(value) === ''[object Array]''
Đáp án đúng là:
CÂU HỎI 8:
Câu lệnh nào dưới đây KHÔNG thêm một phần tử mới vào cuối mảng "arr"? (chọn đáp án đúng nhất)
A.
arr.push(element);
B.
arr[arr.length] = element;
C.
arr.unshift(element);
D.
arr.concat([element]);
Đáp án đúng là:
CÂU HỎI 9:
Biểu thức nào dưới đây có thể được sử dụng để chọn phần tử có thuộc tính HTML id="first"?
A.
document.getElementById(''first'');
B.
document.querySelector(''first'');
C.
Cả 2 ý trên đều đúng
D.
Cả 2 ý trên đều không chính xác
Đáp án đúng là:
CÂU HỎI 10:
Tìm lỗi sai trong đoạn code sau:
A.
‘book’ chưa được định nghĩa
B.
‘title’ không phải là một hàm
C.
‘book.title’ nên được sử dụng để lấy giá trị của field
D.
‘book’ không phải là một đối tượng
Đáp án đúng là:
THỰC HÀNH
ĐỀ BÀI 1:
Tạo một chương trình JavaScript chứa các thao tác với mảng, đối tượng, và DOM.
YÊU CẦU
Mảng:
Tạo một mảng các user objects, mỗi objects có thuộc tính id và tên.
Thêm một object mới vào mảng.
Cập nhật tên của một user dựa trên id của họ.
Xóa một user khỏi mảng dựa trên id của họ.
Console Log mảng mới.
Object:
Tạo một đối tượng đại diện cho một người với các thuộc tính tên, tuổi và thành phố.
Thêm thuộc tính email vào object.
Xóa thuộc tính tuổi khỏi object.
Thông báo Object đã được cập nhật ra màn hình console.
ĐỀ BÀI 2:
Thiết kế một ứng dụng theo dõi tasks cho phép người dùng thêm, sửa đổi và xóa các tasks.
YÊU CẦU:
Sử dụng mảng để lưu trữ các công việc dưới dạng đối tượng với các thuộc tính như id, tiêu đề và trạng thái hoàn thành.
Thực hiện các chức năng CRUD (Create, Read, Update, Delete).
Sử dụng DOM manipulation để hiển thị các công việc và cập nhật trạng thái của chúng một cách động.
HƯỚNG DẪN
Gợi ý cách làm:
Sử dụng một mảng để lưu trữ các công việc. Mỗi công việc sẽ được biểu diễn bằng một đối tượng có các field như title, id, isCompleted.
Sử dụng các sự kiện như click để kích hoạt các chức năng CRUD khi người dùng tương tác với giao diện.
Sử dụng DOM manipulation để thêm, cập nhật và xóa các phần tử HTML của công việc khi có sự thay đổi trong mảng.
Cập nhật giao diện người dùng tự động khi có thay đổi trong danh sách công việc. Ví dụ, thay đổi màu sắc hoặc kiểu chữ của công việc dựa trên trạng thái hoàn thành.');
INSERT INTO homework_assignments (id, course_code, course_name, session_number, title, source_file, problem_text) VALUES ('JSA-03', 'JSA', 'Coding Web Developer', 3, '', '[JSA - Homework] Buổi 3.docx', 'BÀI TẬP VỀ NHÀ: BUỔI 3
Bộ môn: Coding
Năm môn: Web Developer - Advance
Độ tuổi học viên: 13 - 17 Tuổi
Thời lượng: 120 phút
TRẮC NGHIỆM
CÂU HỎI 1:
Output của đoạn code sau là gì?
A.
Greater than 5
B.
5 or less
C.
undefined
D.
null
Đáp án đúng là:
CÂU HỎI 2:
Output của đoạn code sau là gì?
A.
0 1 2
B.
0 1 2 3
C.
1 2 3
D.
0 1 2 3 4
Đáp án đúng là:
CÂU HỎI 3:
Câu lệnh nào sau đây sẽ kiểm tra xem biến num có phải là số chẵn không?
A.
if (num % 2 == 0)
B.
if (num / 2 == 0)
C.
if (num % 2 != 0)
D.
if (num == 2)
Đáp án đúng là:
CÂU HỎI 4:
Output của đoạn code sau là gì?
A.
7 6 5 4 3 2 1 0
B.
7 6 5
C.
7 6
D.
0 1 2 3 4 5
Đáp án đúng là:
CÂU HỎI 5:
Đoạn code sau có công dụng gì?
A.
In ra các số từ 1 đến 5
B.
Tính tổng các số từ 1 đến 5 và in ra kết quả
C.
In ra số 5
D.
Tính tổng các số từ 1 đến 10 và in ra kết quả
Đáp án đúng là:
CÂU HỎI 6:
Output của đoạn code sau là gì?
A.
Yes
B.
No
C.
undefined
D.
null
Đáp án đúng là:
CÂU HỎI 7:
Đâu KHÔNG phải một cách đúng để viết câu điều kiện?
A.
B.
C.
D.
Đáp án đúng là:
CÂU HỎI 8:
Đâu KHÔNG phải một từ khoá vòng lặp trong Javascript?
A.
for
B.
while
C.
do-while
D.
loop
Đáp án đúng là:
CÂU HỎI 9:
Tìm và sửa lỗi trong đoạn code sau:
A.
Thay if ( i % 2 = 0 ) bằng if ( i % 2 == 0 )
B.
Thay if ( i % 2 = 0 ) bằng if ( i % 2 != 0 )
C.
Thay let i = 0 bằng let i == 0
D.
Không cần thay đổi
Đáp án đúng là:
CÂU HỎI 10:
Tìm và sửa lỗi trong đoạn code sau:
A.
Thêm i - - trong vòng lặp
B.
Khai báo i trước vòng lặp: let i = 0
C.
Thay while ( i < 5 ) bằng while ( total < 5 )
D.
Không cần thay đổi
Đáp án đúng là:
THỰC HÀNH
ĐỀ BÀI 1:
Sử dụng vòng lặp để giải bài toán tổng hợp số học: Viết chương trình cho phép người dùng nhập một số nguyên dương n và tính:
Yêu cầu:
Kiểm tra số nguyên dương, nếu chưa đúng yêu cầu người dùng nhập lại.
Tổng của tất cả các số chẵn từ 1 đến n.
Tổng của tất cả các số lẻ từ 1 đến n.
In kết quả ra console.
HƯỚNG DẪN:
Gợi ý cách làm:
Sử dụng vòng lặp for để lặp qua các số từ 1 đến n.
Kiểm tra số chẵn/lẻ bằng cách sử dụng toán tử %.
Tạo hai biến để lưu trữ tổng số chẵn và tổng số lẻ, sau đó hiển thị kết quả cuối cùng.
In kết quả ra console.
ĐỀ BÀI 2:
Sử dụng kiến thức về vòng lặp hoàn thành các yêu cầu dưới đây
HƯỚNG DẪN:
Tạo ra một hình tam giác từ các số: Viết một chương trình tạo ra một tam giác số với số dòng do người dùng nhập vào.
Tạo ra một chuỗi đối xứng: Viết một chương trình tạo ra một chuỗi đối xứng từ một chuỗi do người dùng nhập vào.
Gợi ý cách làm:
Sử dụng vòng lặp và câu lệnh điều kiện để tạo các hình mẫu.
Sử dụng console.log() để hiển thị kết quả.
Output:
Hình tam giác số:
Input: 5
Output:
Chuỗi đối xứng:
Input: abc
Output:');
INSERT INTO homework_assignments (id, course_code, course_name, session_number, title, source_file, problem_text) VALUES ('JSA-01', 'JSA', 'Coding Web Developer', 1, '', '[JSA - Homework] Buổi 1.docx', 'BÀI TẬP VỀ NHÀ: BUỔI 1
Bộ môn: Coding
Năm môn: Web Developer - Advanced
Độ tuổi học viên: 13 - 17 Tuổi
Thời lượng: 120 phút
TRẮC NGHIỆM
CÂU HỎI 1:
Câu lệnh nào được dùng để gọi một grid container?
A.
‘display: flex;’
B.
‘display: grid;’
C.
‘display: block;’
D.
‘display: inline-grid;’
Đáp án đúng là:
CÂU HỎI 2:
Cách để khởi tạo số cột cho grid layout trong CSS?
A.
‘grid-template-rows: auto auto;’
B.
‘grid-template-columns: repeat(4, 1fr);’
C.
‘grid-columns: 3;’
D.
‘column-count: 3;’
Đáp án đúng là:
CÂU HỎI 3:
Ta có thể sử dụng câu lệnh nào để điều chỉnh kích thước của grid items?
A.
‘grid-gap’
B.
‘grid-template’
C.
‘grid-area’
D.
‘grid-auto-flow’
Đáp án đúng là:
CÂU HỎI 4:
Cách tạo khoảng cách giữa các grid items?
A.
‘gap: 10px;’
B.
‘grid-spacing: 10px’
C.
‘grid-gap: 10px’
D.
‘spacing; 10px’
Đáp án đúng là:
CÂU HỎI 5:
Câu lệnh ‘grid-column: 1 / span 2;’ trong grid layout đùng để làm gì?
A.
Đặt vị trí của một phần tử từ cột 1 và kéo dài qua 2 cột
B.
Đặt vị trí của một phần tử ở cột 1 và chuyển sang hàng tiếp theo
C.
Đặt chiều dài của một phần tử là 2 hàng bắt đầu từ hàng 1
D.
Kéo dài một phần tử từ hàng 1 đến hàng 2
Đáp án đúng là:
CÂU HỎI 6:
Đơn vị fr trong CSS Grid có nghĩa là gì?
A.
Fraction
B.
Frame
C.
Free
D.
Flex
Đáp án đúng là:
CÂU HỎI 7:
Giá trị nào của thuộc tính grid-template-columns KHÔNG tạo ra 3 cột có kích thước bằng nhau?
A.
1fr 1fr 1fr
B.
100px 100px 100px
C.
auto auto auto
D.
repeat(3, 1fr)
Đáp án đúng là:
CÂU HỎI 8:
Thuộc tính nào sau đây KHÔNG có ảnh hưởng đến CSS Grid
A.
''column-gap''
B.
‘grid-auto-flow
C.
‘grid-template’
D.
‘row-span''
Đáp án đúng là:
CÂU HỎI 9:
Sửa sai cho đoạn code sau:
A.
repeat function chỉ được truyền vào 2 tham số: ‘grid-template-columns: repeat(3, 1fr);’
B.
sửa lại repeat function: ‘grid-template-columns: repeat(2, 1fr, 2fr);’
C.
repeat function bị sai; sửa lại: ‘grid-template-columns: 1fr 1fr 1fr 2fr;’
D.
Không có lỗi
Đáp án đúng là:
CÂU HỎI 10:
Tìm và sửa lỗi trong đoạn code về Mondrian-style grid:
Kết quả sau khi run:
A.
Đổi ‘.item1’ thành ‘grid-column: 1 / 2; grid-row: 1 / 3’
B.
Đổi ‘.item2’ thành ‘grid-column: 3 / 4; grid-row: 1 / 2’
C.
Thêm một cột vào ‘.mondrian-grid’ : ‘grid-template-columns: repeat(4, 1fr);’
D.
Không có lỗi
Đáp án đúng là:
THỰC HÀNH
ĐỀ BÀI 1:
Tạo grid layout đáp ứng các yêu cầu giống ảnh sau:
HƯỚNG DẪN:
Gợi ý xây dựng sản phẩm:
Grid container:
Sử dụng display: grid để style cho container
Tạo bố cục 3 cột với các cột có chiều rộng bằng nhau.
Thêm khoảng cách 20px giữa các grid items.
Grid items:
Đặt item đầu tiên trải rộng qua hai cột đầu tiên.
Đặt item thứ hai vào cột thứ ba.
Đặt item thứ ba trải rộng qua cả ba cột ở hàng thứ hai.
Gợi ý cách thực hiện:
Sử dụng Visual Studio Code để tạo một file HTML mới, thêm cấu trúc HTML cơ bản bao gồm một container chứa các grid items.
Sử dụng grid-template-columns để tạo ba cột với chiều rộng bằng nhau.
Thêm khoảng cách giữ các grid items bằng ‘gap’.
Sử dụng ‘grid-column’ để set và phân bổ cách grid items.
ĐỀ BÀI 2:
Xây dựng trang shopping web với giao diện giống như sau:
HƯỚNG DẪN:
Thiết kế một bố cục trang web mua sắm đáp ứng sử dụng CSS Grid. Trang web sẽ trưng bày nhiều sản phẩm với một bố cục hấp dẫn và linh hoạt.
Gợi ý cách thực hiện:
Bắt đầu bằng cách vẽ các bố cục lưới hoặc wireframe khác nhau để hình dung trang web mua sắm.
Ảnh làm mẫu có thể lấy từ fakestoreapi.com
Định nghĩa các lớp CSS cho từng sản phẩm để tạo nền, kích thước và kiểu chữ thích hợp.
Sử dụng grid-template-columns để xác định số lượng cột và kích thước của mỗi cột.');
INSERT INTO homework_assignments (id, course_code, course_name, session_number, title, source_file, problem_text) VALUES ('JSA-06', 'JSA', 'Coding Web Developer', 6, '', '[JSA - Homework] Buổi 6.docx', 'BÀI TẬP VỀ NHÀ: BUỔI 6
Bộ môn: Coding
Năm môn: Web Developer - Advance
Độ tuổi học viên: 13 - 17 Tuổi
Thời lượng: 120 phút
TRẮC NGHIỆM
CÂU HỎI 1:
Lệnh Git nào được sử dụng để tải nội dung từ local repository lên remote repository?
A.
git commit
B.
git push
C.
git clone
D.
git pull
Đáp án đúng là:
CÂU HỎI 2:
Làm thế nào để khởi tạo một Git repository mới trong thư mục dự án?
A.
git init
B.
git start
C.
git new
D.
git create
Đáp án đúng là:
CÂU HỎI 3:
Git cũng giống với github?
A.
Đúng
B.
Sai
C.
Git là hệ thống quản lý phiên bản phân tán, còn GitHub là nền tảng lưu trữ mã nguồn trực tuyến sử dụng Git.
D.
Không có đáp án nào đúng
Đáp án đúng là:
CÂU HỎI 4:
Làm thế nào để làm cho một GitHub repository công khai?
A.
Đi tới cài đặt kho lưu trữ và chọn "Public"
B.
Chạy git make-public trong terminal
C.
Đi tới cài đặt kho lưu trữ và chọn "Private"
D.
Sử dụng lệnh git public
Đáp án đúng là:
CÂU HỎI 5:
Câu nào sau đây KHÔNG đúng về việc deploy một dự án bằng GitHub Pages?
A.
GitHub Pages chỉ deploy được những web cơ bản HTML CSS Javascript và kèm những assets như ảnh
B.
Bạn cần chọn một nhánh cụ thể để deploy lên Github Page.
C.
GitHub Pages yêu cầu một tài khoản GitHub có phí.
D.
Bạn có thể triển khai dự án của mình trực tiếp từ nhánh main hoặc gh-pages.
Đáp án đúng là:
CÂU HỎI 6:
Lệnh nào được dùng để thêm các thay đổi vào "staging area"?
A.
git commit
B.
git stage
C.
git add
D.
git push
Đáp án đúng là:
CÂU HỎI 7:
Lệnh nào để tải về các thay đổi mới nhất từ remote repository?
A.
git pull
B.
git fetch
C.
git update
D.
git merge
Đáp án đúng là:
CÂU HỎI 8:
Lệnh nào được sử dụng để sao chép một repository từ GitHub về máy tính của bạn?
A.
git fork
B.
git clone
C.
git download
D.
git pull
Đáp án đúng là:
CÂU HỎI 9:
Có gì sai với đoạn code chạy github trong terminal sau?
A.
Sửa commit thành com
B.
Sửa message thành -m
C.
Sửa ''initial commit'' bỏ dấu nháy đơn
D.
Sửa message thành m
Đáp án đúng là:
CÂU HỎI 10:
Lệnh để hiển thị được phiên bản Git đã cài đặt là gì?
A.
gitVersion
B.
getGitVersion
C.
git --version
D.
git help version
Đáp án đúng là:
THỰC HÀNH
ĐỀ BÀI 1:
Xây dựng form đăng ký đăng nhập cho dự án MindX Cinema với giao diện giống Netflix như sau
YÊU CẦU:
Yêu cầu:
Tạo một form đăng ký với các trường: Username và Password.
Tạo một form đăng nhập với các trường: Username và Password.
ĐỀ BÀI 2:
Thêm chức năng submit form và hiển thị error khi đăng nhập với giao diện tại đề bài 1 như sau:
YÊU CẦU:
Hiển thị lỗi input người dùng với những yêu cầu sau:
username từ 6 đến 18 ký tự
email đúng định dạng
password từ 8 đến 20 ký tự
verifyPassword phải trùng với password
Chú ý :Lưu kết quả đăng ký được user vào biến users trong localStorage, khi đăng nhập thì đối chiếu thông tin với những users đã có trong localStorage và báo cáo lại kết quả');
INSERT INTO homework_assignments (id, course_code, course_name, session_number, title, source_file, problem_text) VALUES ('JSA-07', 'JSA', 'Coding Web Developer', 7, '', '[JSA - Homework] Buổi 7.docx', 'BÀI TẬP VỀ NHÀ: BUỔI 7
Bộ môn: Coding
Năm môn: Web Developer - Advance
Độ tuổi học viên: 13 - 17 Tuổi
Thời lượng: 120 phút
TRẮC NGHIỆM
CÂU HỎI 1:
API là viết tắt của cụm từ nào?
A.
Application Programming Interface
B.
Application Program Integration
C.
Application Process Interface
D.
Application Process Integration
Đáp án đúng là:
CÂU HỎI 2:
Khi gọi Fetch API, phương thức HTTP mặc định là gì?
A.
POST
B.
GET
C.
PUT
D.
DELETE
Đáp án đúng là:
CÂU HỎI 3:
Trong Fetch API, phương thức json() của đối tượng Response trả về gì?
A.
Mỗi chuỗi JSON
B.
Một object
C.
Một mảng các chuỗi
D.
Một hàm javascript
Đáp án đúng là:
CÂU HỎI 4:
Mục đích của phương thức json() trong Fetch API là gì?
A.
Kiểm tra xem nội dung phản hồi có ở định dạng JSON hay không.
B.
Gửi một yêu cầu JSON đến máy chủ.
C.
Đặt tiêu đề phản hồi để biểu thị phản hồi JSON.
D.
Chuyển đổi nội dung phản hồi thành đối tượng JSON.
Đáp án đúng là:
CÂU HỎI 5:
Để gửi yêu cầu HTTP có chứa thông tin xác thực, bạn cần thiết lập thuộc tính nào trong tùy chọn Fetch API?
A.
credentials
B.
headers
C.
mode
D.
method
Đáp án đúng là:
CÂU HỎI 6:
Trong môi trường sản xuất, phương pháp nào được áp dụng để tăng cường bảo mật API khi truyền dữ liệu nhạy cảm của người dùng qua mạng?
A.
Sử dụng HTTP thường để tăng hiệu suất
B.
Lưu trữ mật khẩu trong local storage
C.
Sử dụng HTTPS (SSL/TLS)
D.
Tiết lộ khóa API trong mã nguồn phía client
Đáp án đúng là:
CÂU HỎI 7:
Làm thế nào để giải quyết vấn đề CORS (Cross-Origin Resource Sharing) khi lấy dữ liệu từ một API bên ngoài trong ứng dụng web?
A.
Thêm tham số "cors": false vào yêu cầu API.
B.
Sử dụng iframe để lấy dữ liệu từ API bên ngoài.
C.
Cấu hình lại máy chủ API để cho phép các nguồn khác nhau truy cập.
D.
Tắt trình duyệt kiểm tra CORS bằng cách thay đổi cài đặt bảo mật.
Đáp án đúng là:
CÂU HỎI 8:
Fetch API có được hỗ trợ trên tất cả các trình duyệt không?
A.
Tất cả trình duyện hiện tại đều được hỗ trợ
B.
Tất cả trình duyện hiện tại đều được hỗ trợ trừ “Internet Explorer”
C.
fetch là cú pháp sai, không lấy được API phản hồi
D.
Không có đáp án đúng
Đáp án đúng là:
CÂU HỎI 9:
Đoạn code sau đây chứa lỗi liên quan đến xử lý lỗi khi lấy dữ liệu từ API:
A.
B.
C.
D.
Tất cả đều đúng
Đáp án đúng là:
CÂU HỎI 10:
Fetch API xử lý các trạng thái lỗi như thế nào?
A.
Nó tự động chuyển hướng người dùng đến trang lỗi khi xảy ra sự cố.
B.
Nó chỉ trả về mã lỗi mà không có thông báo chi tiết.
C.
Nó không xử lý lỗi, yêu cầu phải có các phương thức xử lý lỗi riêng biệt.
D.
Nó trả về một đối tượng lỗi và cho phép sử dụng phương thức catch() để xử lý lỗi.
Đáp án đúng là:
THỰC HÀNH
ĐỀ BÀI 1:
Lưu dữ liệu người dùng vào LocalStorage
YÊU CẦU:
Yêu cầu:
Hoàn thiện chức năng xác thực người dùng của dự án Mindx Cinema.
Hiển thị danh sách các phim từ API
Add event để khi click thì sẽ hiện chi tiết thông tin của phim
Lập trình các Page quan trọng khác và thực hiện chuyển page
HƯỚNG DẪN:
Gợi ý cách làm:
Sử dụng LocalStorage để hỗ trợ user authentication khi đăng nhập
Lấy dữ liệu phim ra dưới dạng một mảng rồi map mảng để render các phim ra.
Trong phần map, truyền parameter film vào, tạo một hàm để show dữ liệu khi click vào phim.
Chú ý: Đảm bảo xử lý logic và đường dẫn chính xác khi chuyển giao giữa các page.
ĐỀ BÀI 2:
Thêm các chức năng cho dự án mindX Cinema
YÊU CẦU:
Thêm mục chỉnh sửa profile cho người dùng, sau khi thay đổi sẽ cập nhật trong LocalStorage.
Thêm page chỉnh sửa thông tin các phim cho user có thể thêm, xóa, update các film mới.
Tương tự với phần thể loại phim.
HƯỚNG DẪN:
Sử dụng các câu lệnh để thay đổi dữ liệu tại current user trong localStorage.
Thêm document genre film trong LocalStorage để có thể thao tác với các thể loại phim.
Áp dụng chức năng chỉnh sửa đã học cho các phim,');
INSERT INTO homework_assignments (id, course_code, course_name, session_number, title, source_file, problem_text) VALUES ('JSA-02', 'JSA', 'Coding Web Developer', 2, '', '[JSA - Homework] Buổi 2.docx', 'BÀI TẬP VỀ NHÀ: BUỔI 2
Bộ môn: Coding
Năm môn: Web Developer - Advanced
Độ tuổi học viên: 13 - 17 Tuổi
Thời lượng: 120 phút
TRẮC NGHIỆM
CÂU HỎI 1:
Cách khai báo biến nào sau đây là đúng trong JavaScript?
A.
‘var myVariable;’
B.
‘let myVariable;’
C.
‘const myVariable;’
D.
Tất cả các câu trên
Đáp án đúng là:
CÂU HỎI 2:
Kết quả đầu ra của đoạn mã dưới đây là gì?
A.
NaN
B.
number
C.
null
D.
undefined
Đáp án đúng là:
CÂU HỎI 3:
Đâu là một kiểu dữ liệu nguyên thuỷ (Primitive Types) của Javascript?
A.
‘Object’
B.
‘Array’
C.
‘Function’
D.
‘Number’
Đáp án đúng là:
CÂU HỎI 4:
Kết quả của đoạn code sau?
A.
bananaa
B.
baaa
C.
banana
D.
ananas
Đáp án đúng là:
CÂU HỎI 5:
Tên biến nào sau đây KHÔNG hợp lệ trong Javascript?
A.
_myVariable
B.
$myVariable
C.
2myVariable
D.
myVariable2
Đáp án đúng là:
CÂU HỎI 6:
Mục đích của từ khóa ‘let’ trong JavaScript là gì?
A.
Để khai tử một biến số không sử dụng trong chương trình
B.
Để khai báo biến số
C.
Để khai báo hằng số
D.
Không có đáp án đúng
Đáp án đúng là:
CÂU HỎI 7:
Đoạn code dưới đây có kết quả là gì?
A.
string
B.
number
C.
1
D.
true
Đáp án đúng là:
CÂU HỎI 8:
Đâu KHÔNG phải một cách khai báo hợp lệ trong Javascript?
A.
let length = 16;
B.
let color = "red";
C.
let lastName;
D.
let 10cars = "Mercedes";
Đáp án đúng là:
CÂU HỎI 9:
Đoạn code sau có lỗi gì, cách để sửa?
A.
Thiếu dấu nháy đóng; sửa: let greeting = ‘Hello’;
B.
Câu lệnh console không đúng; sửa: console.log(‘greeting’);
C.
Khai báo biến không đúng; sửa: const greeting = ‘Hello’;
D.
Không có lỗi
Đáp án đúng là:
CÂU HỎI 10:
Tìm và sửa lỗi trong đoạn code sau:
A.
Từ khóa const nên thay bằng từ khóa let, sửa: ‘let number’
B.
Từ khóa const nên thay bằng từ khóa var, sửa: ‘var number’
C.
Biến const phải được khởi tạo khi khai báo, sửa: ‘const number = 5;’
D.
Number nên là chuỗi, sửa: ‘const number = ‘5’;’
Đáp án đúng là:
THỰC HÀNH
ĐỀ BÀI 1:
Tạo một chương trình JavaScript về các khái niệm cơ bản trong JavaScript, bao gồm khai báo biến, kiểu dữ liệu, phạm vi.
YÊU CẦU
Yêu cầu khai báo bằng những keyword khác nhau như let, var, const, và khai báo đầy đủ những kiểu dữ liệu khác nhau đã học. Khai báo những chuỗi đã được xử lí bằng những method xử lí chuỗi.
HƯỚNG DẪN:
Gợi ý bài làm:
Khai báo biến city bằng từ khóa var với giá trị là chuỗi "Hà Nội".
Khai báo biến age bằng từ khóa let với giá trị là số 25.
Khai báo biến PI bằng từ khóa const với giá trị là số 3.14.
Khai báo các biến temperature, greeting, isJavaScriptFun, nothing, notDefined, uniqueID, numbers, và person với các giá trị thích hợp.
Khai báo biến greetingUppercase và greetingReplaced với giá trị greeting được in hoa và thay thế "Hello" bằng "Good afternoon"
ĐỀ BÀI 2:
Áp dụng kiến thức về biến, kiểu dữ liệu để hoàn thành yêu cầu dưới đây.
YÊU CẦU
Khai báo một biến String và thực hiện các thao tác như nối chuỗi, cắt chuỗi (substring), và tìm độ dài của chuỗi.
Nhập vào một chuỗi từ người dùng, sau đó in ra chuỗi đó đã được in hoa.
Khai báo một biến chứa tên người dùng (String) và tuổi (Number), sau đó in ra thông báo dạng: "Tên bạn là X và bạn Y tuổi."
Tạo một chương trình nhận vào một câu từ người dùng, đếm số ký tự trong câu và in ra độ dài của câu đó.
HƯỚNG DẪN:
Sử dụng hàm prompt("…”); cho phép người dùng nhập dữ liệu từ bàn phím.');
INSERT INTO homework_assignments (id, course_code, course_name, session_number, title, source_file, problem_text) VALUES ('JSA-05', 'JSA', 'Coding Web Developer', 5, '', '[JSA - Homework] Buổi 5.docx', 'BÀI TẬP VỀ NHÀ: BUỔI 5
Bộ môn: Coding
Năm môn: Web Developer - Advance
Độ tuổi học viên: 13 - 17 Tuổi
Thời lượng: 120 phút
TRẮC NGHIỆM
CÂU HỎI 1:
Làm thế nào để định nghĩa một hàm trong Javascript?
A.
function myFunction() {}
B.
let myFunction () {}
C.
myFunction() {}
D.
Tất cả đáp án đều sai
Đáp án đúng là:
CÂU HỎI 2:
Điều gì xảy ra nếu một hàm trong JavaScript không có từ khóa return
A.
Hàm sẽ trả về giá trị null
B.
Hàm sẽ trả về giá trị undefined
C.
Hàm sẽ trả về 0
D.
Hàm sẽ gây ra lỗi
Đáp án đúng là:
CÂU HỎI 3:
Hàm ẩn danh trong JavaScript là gì?
A.
Hàm không có tên
B.
Hàm không có tham số
C.
Hàm không có giá trị trả về
D.
Hàm chỉ được sử dụng một lần
Đáp án đúng là:
CÂU HỎI 4:
Thuộc tính nào của thẻ <form> xác định URL mà dữ liệu form sẽ được gửi đến?
A.
method
B.
target
C.
enctype
D.
action
Đáp án đúng là:
CÂU HỎI 5:
Phương pháp nào để lưu trữ dữ liệu trong trình duyệt mà vẫn tồn tại ngay cả khi cửa sổ trình duyệt bị đóng?
A.
sessionStorage.setItem(key, value)
B.
localStorage.setItem(key, value)
C.
document.cookie = "key=value"
D.
window.storage.setItem(key, value)
Đáp án đúng là:
CÂU HỎI 6:
Thuộc tính nào được dùng để xác định một thẻ <input> bắt buộc phải điền?
A.
required
B.
readonly
C.
placeholder
D.
disabled
Đáp án đúng là:
CÂU HỎI 7:
Làm cách nào để gọi một hàm JavaScript có tên myFunction?
A.
call myFunction();
B.
run myFunction();
C.
myFunction();
D.
execute myFunction();
Đáp án đúng là:
CÂU HỎI 8:
Thuộc tính novalidate của thẻ <form> có chức năng gì?
A.
Tắt chức năng kiểm tra lỗi của form
B.
Tự động kiểm tra lỗi của form
C.
Yêu cầu kiểm tra lỗi của form trước khi gửi
D.
Chuyển hướng người dùng đến trang khác sau khi gửi form
Đáp án đúng là:
CÂU HỎI 9:
Làm cách nào để có thể gọi ngay một hàm ẩn danh trong JavaScript?
A.
function() { }();
B.
function { } ();
C.
function () { } ;
D.
(function() { })();
Đáp án đúng là:
CÂU HỎI 10:
Sửa lỗi trong mã JavaScript sau để lấy và hiển thị giá trị từ localStorage:
A.
let storedValue = localStorage.get(''userInput'');
B.
let storedValue = localStorage.retrieveItem(''userInput'');
C.
let storedValue = localStorage.getItem(''userInput'');
D.
let storedValue = localStorage.fetchItem(''userInput'');
Đáp án đúng là:
THỰC HÀNH
ĐỀ BÀI 1:
Tạo một ứng dụng web đơn giản để thu thập thông tin người dùng thông qua một biểu mẫu HTML và lưu trữ nó bằng API localStorage.
YÊU CẦU:
Một form để thu thập tên và địa chỉ email của người dùng.
Một input cho tên và một input cho địa chỉ email sử dụng các thẻ HTML phù hợp.
Một nút gửi để kích hoạt việc gửi form.
Thu thập input của người dùng khi form được gửi.
Lưu trữ dữ liệu vào localStorage.
Thêm event listener vào nút gửi để xử lý việc gửi form bằng JavaScript.
Lấy dữ liệu đã lưu trữ từ localStorage và hiển thị nó trên trang web sau khi gửi biểu mẫu
ĐỀ BÀI 2:
Tạo một web cho phép người dùng tạo ra hồ sơ cá nhân trực tuyến và lưu trữ thông tin này trong trình duyệt.
YÊU CẦU:
Bao gồm các input cho tên, email, số điện thoại, địa chỉ, và một ảnh đại diện (sử dụng URL).
Sử dụng các thẻ HTML phù hợp để tạo các input field.
Khi người dùng gửi form, lưu trữ tất cả thông tin vào localStorage.
Hiển thị thông tin đã lưu trữ mỗi khi người dùng mở lại web.
Tạo giao diện để hiển thị hồ sơ cá nhân của người dùng với tất cả các thông tin đã thu thập và ảnh đại diện.
Cho phép người dùng cập nhật thông tin của họ và lưu các thay đổi vào localStorage.
Thêm các sự kiện cho nút gửi và nút cập nhật để xử lý dữ liệu biểu mẫu và cập nhật hồ sơ cá nhân.
Tạo hiệu ứng động khi hiển thị và cập nhật thông tin người dùng.
Cho phép người dùng chọn màu nền cho hồ sơ cá nhân của họ.');
INSERT INTO homework_assignments (id, course_code, course_name, session_number, title, source_file, problem_text) VALUES ('JSA-08', 'JSA', 'Coding Web Developer', 8, '', '[JSA - Homework] Buổi 8.docx', 'BÀI TẬP VỀ NHÀ: BUỔI 8
Bộ môn: Coding
Năm môn: Web Developer - Advance
Độ tuổi học viên: 13 - 17 Tuổi
Thời lượng: 120 phút
TRẮC NGHIỆM
CÂU HỎI 1:
Botchat AI là gì?
A.
Một loại phần mềm độc hại
B.
Một công cụ tạo website
C.
Một hệ thống trả lời tự động dựa trên trí tuệ nhân tạo
D.
Một loại cơ sở dữ liệu đám mây
Đáp án đúng là:
CÂU HỎI 2:
Botchat AI thường được tích hợp vào nền tảng nào sau đây để giao tiếp với người dùng?
A.
Excel
B.
Social media platforms
C.
PowerPoint
D.
Photoshop
Đáp án đúng là:
CÂU HỎI 3:
Vì sao bot chat AI ngày càng được sử dụng phổ biến trong lĩnh vực thương mại điện tử?
A.
Vì bot chat AI có khả năng hiểu và giải quyết tất cả các vấn đề phức tạp của khách hàng.
B.
Vì bot chat AI giúp trả lời nhanh các câu hỏi của khách hàng, đề xuất sản phẩm và hỗ trợ trong quá trình mua hàng.
C.
Vì bot chat AI chỉ cần được thiết lập một lần và không cần bảo trì hay nâng cấp.
D.
Vì bot chat AI thay thế hoàn toàn các hệ thống chăm sóc khách hàng hiện tại của doanh nghiệp.
Đáp án đúng là:
CÂU HỎI 4:
Mục đích chính của Botchat AI trong dịch vụ khách hàng là gì?
A.
Giảm tải công việc cho nhân viên hỗ trợ khách hàng
B.
Tăng số lượng nhân viên
C.
Tăng chi phí vận hành
D.
Đẩy mạnh hoạt động marketing
Đáp án đúng là:
CÂU HỎI 5:
Một ưu điểm của Botchat AI so với con người là gì?
A.
Khả năng tương tác 24/7
B.
Có cảm xúc như con người
C.
Tự động học mọi kỹ năng mới mà không cần đào tạo
D.
Có thể hiểu tất cả ngôn ngữ trên thế giới
Đáp án đúng là:
CÂU HỎI 6:
Câu lệnh @media print and (max-width: 768px) có ý nghĩa gì?
A.
Áp dụng CSS cho màn hình có độ rộng tối đa là 768px
B.
Áp dụng CSS cho máy in có độ rộng tối thiểu là 768px
C.
Áp dụng CSS cho màn hình có độ rộng tối thiểu là 768px
D.
Áp dụng CSS cho máy in có độ rộng tối đa là 768px
Đáp án đúng là:
CÂU HỎI 7:
Khi muốn bố trí các phần tử thành một cột dọc trên màn hình nhỏ, thuộc tính nào trong Flexbox hữu ích nhất?
A.
flex-direction: column
B.
justify-content: space-between
C.
align-items: center
D.
flex-wrap: wrap
Đáp án đúng là:
CÂU HỎI 8:
Điều gì xảy ra nếu không sử dụng viewport meta tag trong HTML?
A.
Trang web sẽ hiển thị không đúng trên các trình duyệt cũ
B.
Trang web sẽ không hoạt động trên thiết bị di động
C.
Trang web sẽ không điều chỉnh đúng kích thước trên các thiết bị khác nhau
D.
Trang web sẽ không tải được
Đáp án đúng là:
CÂU HỎI 9:
Xác định lỗi trong đoạn code form validation sau:
A.
Hàm validateForm nên trả về false chỉ khi email không hợp lệ.
B.
Điều kiện if nên sử dụng email.indexOf("@") === -1.
C.
Thuộc tính onsubmit nên là onsubmit="validateForm()".
D.
Không có lỗi trong đoạn code.
Đáp án đúng là:
CÂU HỎI 10:
Xác định lỗi trong đoạn code CSS sau cho responsive design:
A.
Từ khóa screen nên được loại bỏ.
B.
max-width nên là 600px hoặc ít hơn.
C.
Lớp .container không nên nằm trong CSS.
D.
Không có lỗi trong đoạn mã.
Đáp án đúng là:
THỰC HÀNH
ĐỀ BÀI 1:
Tạo chức năng form validation
YÊU CẦU:
Tạo một form, bao gồm các field: username, email, password, phone number.
Người dùng không được submit khi có một trong các field bị bỏ trống.
Email và phone number phải theo đúng định dạng, password phải chứa chữ viết hoa, viết thường, số, kí tự đặc biệt, và có trên 8 kí tự.
Khi có lỗi, hiện một dòng đỏ phía dưới input, ghi là invalid + field đang bị sai.
HƯỚNG DẪN
Tìm hiểu về regex cho email, password và phone number.
Tạo một hàm để check validality của các field trên, bao gồm regex.
Mỗi khi submit, check xem các field đã validated chưa trước lưu trữ.
ĐỀ BÀI 2:
Một trang web cho nhà hàng.
YÊU CẦU:
Sử dụng responsive design trước để thiết kế bố cục.
Triển khai một responsive menu thu gọn thành menu hamburger trên màn hình nhỏ hơn.
Đảm bảo tất cả văn bản, hình ảnh và các phần tử được điều chỉnh phù hợp trên các kích thước màn hình khác nhau bằng cách sử dụng CSS media queries và các đơn vị, ví dụ: vw, em, rem.
Tạo responsive grid layout để hiển thị các thời gian đặt chỗ có sẵn.
Tạo chức năng đặt bàn cho user, yêu cầu xác thực email, phone number, time và date (chỉ cho phép ở trong tương lai), và số người (số người lớn hơn 0)
Triển khai một boostrap modal xác nhận tóm tắt các chi tiết đặt chỗ trước khi gửi, cho phép người dùng xem lại và chỉnh sửa thông tin của họ.
HƯỚNG DẪN:
Bắt đầu với bố cục và menu điều hướng, đảm bảo chúng điều chỉnh trên các kích thước màn hình khác nhau.
Sử dụng các media queries để áp dụng các kiểu khác nhau cho các breakpoint khác nhau (ví dụ: di động, máy tính bảng, máy tính để bàn).
Xây dựng form đặt bàn với các field nói trên.
Tìm hiểu và implement bootstrap form trên trang https://getbootstrap.com/docs/4.0/components/modal/.');
INSERT INTO homework_assignments (id, course_code, course_name, session_number, title, source_file, problem_text) VALUES ('JSI-02', 'JSI', 'Coding Web Developer', 2, '', '[JSI - Homework] Buổi 2.docx', 'BÀI TẬP VỀ NHÀ: BUỔI 2
Bộ môn: Coding
Năm môn: Web Developer - Intensive
Độ tuổi học viên: 13 - 17 Tuổi
Thời lượng: 120 phút
TRẮC NGHIỆM
CÂU HỎI 1:
Từ khóa nào trong ES6 cho phép khai báo biến mà chỉ tồn tại trong phạm vi của khối lệnh (block scope)?
A.
var
B.
let
C.
const
D.
static
Đáp án đúng là:
CÂU HỎI 2:
Chọn câu sai về tính năng của từ khóa const trong ES6
A.
Biến khai báo bằng const không thể thay đổi giá trị.
B.
const chỉ cho phép khai báo trong phạm vi hàm.
C.
const yêu cầu giá trị được khởi tạo ngay lập tức khi khai báo.
D.
Đối tượng khai báo bằng const có thể thay đổi thuộc tính bên trong.
Đáp án đúng là:
CÂU HỎI 3:
Đoạn mã dưới đây bị lỗi. Hãy xác định lỗi trong mã:
A.
Lỗi cú pháp do thiếu dấu chấm phẩy.
B.
Không thể thay đổi giá trị của biến const.
C.
Cần sử dụng let thay cho const.
D.
Không có lỗi trong đoạn mã.
Đáp án đúng là:
CÂU HỎI 4:
Phương thức nào sau đây trả về một mảng mới chứa tất cả các phần tử của mảng ban đầu mà thỏa mãn điều kiện truyền vào
A.
map
B.
filter
C.
find
D.
forEach
Đáp án đúng là:
CÂU HỎI 5:
Đoạn mã sau đây có lỗi. Hãy xác định lỗi trong mã:
A.
map không thể dùng với mảng số nguyên.
B.
Thiếu từ khóa return trong hàm mũi tên (arrow function).
C.
num không phải là tham số hợp lệ của map.
D.
Đoạn mã không có lỗi, chạy bình thường.
Đáp án đúng là:
CÂU HỎI 6:
Phương thức nào sẽ trả về phần tử đầu tiên của mảng thỏa mãn điều kiện trong hàm kiểm tra (callback function)?
A.
find
B.
filter
C.
map
D.
forEach
Đáp án đúng là:
CÂU HỎI 7:
Chọn câu sai về phương thức map trong JavaScript:
A.
map trả về một mảng mới mà không làm thay đổi mảng ban đầu.
B.
map áp dụng hàm truyền vào cho từng phần tử của mảng và trả về kết quả.
C.
map có thể làm thay đổi mảng gốc nếu không khai báo biến mới.
D.
map chỉ được áp dụng cho các phần tử của mảng mà không thêm bớt phần tử.
Đáp án đúng là:
CÂU HỎI 8:
Trong ES6, cú pháp nào sau đây dùng để truy cập đến một thuộc tính của đối tượng person có tên là age?
A.
person[age]
B.
person->age
C.
person.age
D.
person::age
Đáp án đúng là:
CÂU HỎI 9:
Đoạn mã sau đây có lỗi. Hãy xác định lỗi trong mã:
A.
const không cho phép gán lại giá trị của person.
B.
Thiếu dấu phẩy sau "Alice".
C.
age không phải là thuộc tính hợp lệ.
D.
Đoạn mã không có lỗi, chạy bình thường.
Đáp án đúng là:
CÂU HỎI 10:
Trong ES6, để sao chép tất cả các thuộc tính của đối tượng source vào đối tượng target, cú pháp nào là đúng nhất?
A.
Object.assign(target, source)
B.
target = source.copy()
C.
Object.clone(target, source)
D.
target.assign(source)
Đáp án đúng là:
THỰC HÀNH
ĐỀ BÀI 1:
Cho mảng cargHold gồm các phần tử như trong ảnh. Thực hành các yêu cầu dưới đây
YÊU CẦU
Thay ''slinky'' bằng ''space tether'' và in mảng.
Xóa phần tử cuối dùng pop, in phần tử bị xóa và mảng mới.
Xóa phần tử đầu dùng shift, in phần tử bị xóa và mảng mới.
Thêm 1138 vào đầu và ''20 meters'' vào cuối, in mảng mới.
In mảng cuối cùng kèm chiều dài bằng template literal.
ĐỀ BÀI 2:
Phòng Nhân sự VS CNTT
Bạn được cung cấp một mảng các đối tượng đại diện cho một tập hợp nhân viên.
YÊU CẦU
Nhiệm vụ của bạn là sử dụng map(), filter() và reduce() để tính mức lương trung bình cho từng bộ phận.
Kết quả trả về một mảng đối tượng chỉ chứa các phòng ban có mức lương trung bình trên 65000.
HƯỚNG DẪN:
Dùng reduce để tạo một đối tượng nhóm nhân viên theo phòng ban. Mỗi phòng sẽ chứa một mảng nhân viên. Sau đó, map duyệt qua các phòng ban để tính tổng lương và lương trung bình của từng phòng. Cuối cùng, filter chọn các phòng có mức lương trung bình trên 65,000.');
INSERT INTO homework_assignments (id, course_code, course_name, session_number, title, source_file, problem_text) VALUES ('JSI-04', 'JSI', 'Coding Web Developer', 4, '', '[JSI - Homework] Buổi 4.docx', 'BÀI TẬP VỀ NHÀ: BUỔI 4
Bộ môn: Coding
Năm môn: Web Developer - Intensive
Độ tuổi học viên: 13 - 17 Tuổi
Thời lượng: 120 phút
TRẮC NGHIỆM
CÂU HỎI 1:
Firebase Authentication cho phép xác thực người dùng qua các phương thức như ____, Facebook, Google, và số điện thoại
A.
Email và mật khẩu
B.
API token
C.
File upload
D.
Cookie
Đáp án đúng là:
CÂU HỎI 2:
Chọn câu sai liên quan đến Firebase Authentication
A.
Firebase Authentication hỗ trợ đăng nhập ẩn danh.
B.
Firebase Authentication yêu cầu sử dụng HTTPS để bảo mật.
C.
Firebase Authentication tự động lưu dữ liệu user vào Firestore.
D.
Firebase Authentication hỗ trợ xác thực bằng Google OAuth 2.0.
Đáp án đúng là:
CÂU HỎI 3:
Sau khi người dùng đăng nhập thành công với Firebase Authentication, thông tin nào thường được trả về?
A.
Thời gian sử dụng còn lại của ứng dụng.
B.
Một đối tượng user chứa thông tin như uid, email, và token.
C.
Một chuỗi JSON chứa toàn bộ cơ sở dữ liệu của ứng dụng.
D.
Danh sách tất cả user đã đăng ký.
Đáp án đúng là:
CÂU HỎI 4:
Để đăng xuất một người dùng khỏi ứng dụng Firebase, chúng ta sử dụng phương thức ____.
A.
auth.signOut()
B.
auth.logout()
C.
auth.clear()
D.
auth.disconnect()
Đáp án đúng là:
CÂU HỎI 5:
Trong Firebase, để phân quyền user, thông tin quyền thường được lưu trữ ở đâu?
A.
Trong localStorage của trình duyệt.
B.
Trong Firestore hoặc Realtime Database.
C.
Trong biến môi trường của server.
D.
Trong token HTTP request header.
Đáp án đúng là:
CÂU HỎI 6:
Chọn câu sai về cách phân quyền người dùng trong Firebase:
A.
Phân quyền bằng cách gán vai trò (role) trong cơ sở dữ liệu.
B.
Tất cả người dùng đều có quyền truy cập dữ liệu trong Firebase mặc định.
C.
Sử dụng Custom Claims để thêm quyền vào token xác thực.
D.
Sử dụng Cloud Functions để kiểm tra quyền trước khi thực hiện thao tác.
Đáp án đúng là:
CÂU HỎI 7:
Đoạn mã sau có lỗi. Hãy xác định lỗi:
A.
role không phải là thuộc tính có sẵn trong đối tượng currentUser.
B.
Hàm getAuth không tồn tại.
C.
Đoạn mã không kiểm tra xem user có tồn tại hay không trước khi truy cập thuộc tính.
D.
Lỗi cú pháp ở dòng if.
Đáp án đúng là:
CÂU HỎI 8:
Chọn câu sai về cơ chế xác thực qua email và mật khẩu trong Firebase Authentication
A.
Firebase tự động gửi email xác thực khi user đăng ký mới.
B.
Firebase lưu trữ mật khẩu của user ở định dạng plain text.
C.
User phải xác thực email để truy cập vào ứng dụng nếu tính năng này được bật.
D.
Firebase hỗ trợ đặt lại mật khẩu qua email.
Đáp án đúng là:
CÂU HỎI 9:
Đoạn mã sau có lỗi. Hãy xác định
A.
createUserWithEmailAndPassword không phải là hàm hợp lệ trong Firebase Authentication.
B.
Cần cấu hình Firebase trước khi sử dụng getAuth().
C.
Không thể truyền trực tiếp email và mật khẩu vào hàm createUserWithEmailAndPassword.
D.
Firebase không hỗ trợ tạo tài khoản qua email và mật khẩu.
Đáp án đúng là:
CÂU HỎI 10:
Khi sử dụng phương thức xác thực qua Google trong Firebase, điều kiện nào sau đây bắt buộc?
A.
Bật Google Sign-In trong phần Authentication của Firebase Console.
B.
Thêm Firebase SDK cho Google Cloud vào ứng dụng.
C.
Sử dụng HTTPS để truyền dữ liệu token.
D.
Cả A và C.
Đáp án đúng là:
THỰC HÀNH
ĐỀ BÀI 1:
Tích hợp hệ thống đăng nhập với Firebase Authentication cho dự án Quiz
YÊU CẦU
Cài đặt Firebase Authentication trong dự án.
Tạo giao diện đăng nhập và đăng ký người dùng.
Thêm chức năng đăng ký tài khoản mới (email & password).
Thêm chức năng đăng nhập và đăng xuất.
ĐỀ BÀI 2:
Tích hợp chức năng lưu điểm số theo từng tài khoản người dùng cho dự án Quiz.
YÊU CẦU:
Khi người dùng hoàn thành quiz, yêu cầu họ đăng nhập nếu chưa có tài khoản.
Sau khi đăng nhập, lưu điểm số của họ vào Firebase Firestore với cấu trúc:
Tên người dùng
Điểm số
Thời gian hoàn thành
Hiển thị thông báo "Lưu điểm thành công" hoặc lỗi (nếu có).
Bảo mật dữ liệu điểm số bằng cách chỉ cho phép người dùng đã đăng nhập lưu điểm.');
INSERT INTO homework_assignments (id, course_code, course_name, session_number, title, source_file, problem_text) VALUES ('JSI-03', 'JSI', 'Coding Web Developer', 3, '', '[JSI - Homework] Buổi 3.docx', 'BÀI TẬP VỀ NHÀ: BUỔI 3
Bộ môn: Coding
Năm môn: Web Developer - Intensive
Độ tuổi học viên: 13 - 17 Tuổi
Thời lượng: 120 phút
TRẮC NGHIỆM
CÂU HỎI 1:
1. Hệ thống web hoạt động dựa trên mô hình ____ gồm hai thành phần chính: Client và Server.
A.
HTTP/HTTPS
B.
Client-Server
C.
Frontend-Backend
D.
RESTful API
Đáp án đúng là:
CÂU HỎI 2:
Chức năng chính của Client trong mô hình Client-Server là gì?
A.
Xử lý và lưu trữ dữ liệu.
B.
Gửi yêu cầu (request) đến Server và hiển thị kết quả nhận được từ Server.
C.
Cung cấp API để các hệ thống khác sử dụng.
D.
Quản lý và phân phối tài nguyên.
Đáp án đúng là:
CÂU HỎI 3:
Chọn câu sai về vai trò của Server trong hệ thống Client-Server:
A.
Server nhận yêu cầu từ Client và trả về phản hồi.
B.
Server lưu trữ dữ liệu và thực hiện logic nghiệp vụ.
C.
Server không cần kết nối mạng để hoạt động.
D.
Server có thể được triển khai trên máy chủ vật lý hoặc đám mây.
Đáp án đúng là:
CÂU HỎI 4:
Hãy xác định lỗi trong mô tả:
"Trong Client-Server, Client gửi dữ liệu trực tiếp đến CSDL mà không thông qua Server"
A.
Lỗi: Client không gửi dữ liệu trực tiếp đến cơ sở dữ liệu, mà thông qua Server.
B.
Lỗi: Cơ sở dữ liệu luôn nằm trên Client.
C.
Lỗi: Server không xử lý yêu cầu từ Client.
D.
Không có lỗi trong mô tả.
Đáp án đúng là:
CÂU HỎI 5:
Trong giao tiếp Client-Server, giao thức nào thường được sử dụng để trao đổi dữ liệu? (chọn câu đúng nhất)
A.
FTP
B.
SMTP
C.
HTTP/HTTPS
D.
SSH
Đáp án đúng là:
CÂU HỎI 6:
Firebase là gì? (chọn đáp án chính xác nhất)
A.
Một framework để xây dựng giao diện người dùng (UI).
B.
Một nền tảng dịch vụ đám mây hỗ trợ phát triển ứng dụng web và di động.
C.
Một trình biên dịch mã nguồn mở.
D.
Một cơ sở dữ liệu truyền thống như MySQL.
Đáp án đúng là:
CÂU HỎI 7:
Firebase cung cấp dịch vụ cơ sở dữ liệu thời gian thực qua công cụ ____.
A.
Firestore
B.
Firebase Auth
C.
Firebase Storage
D.
Firebase Functions
Đáp án đúng là:
CÂU HỎI 8:
Đoạn mã sau có lỗi. Hãy xác định lỗi:
A.
Thiếu trường projectId trong cấu hình Firebase.
B.
Phương thức auth() không tồn tại trong Firebase.
C.
Dữ liệu cấu hình không hợp lệ.
D.
Không có lỗi trong đoạn mã.
Đáp án đúng là:
CÂU HỎI 9:
Chọn câu sai về Firebase:
A.
Firebase hỗ trợ xác thực người dùng thông qua Google, Facebook, và Email.
B.
Firebase chỉ hỗ trợ lưu trữ dữ liệu văn bản.
C.
Firebase có thể được sử dụng để triển khai serverless với Cloud Functions.
D.
Firebase cung cấp các công cụ phân tích (Analytics) tích hợp sẵn.
Đáp án đúng là:
CÂU HỎI 10:
Để lưu trữ tệp (hình ảnh, video) trên Firebase, dịch vụ nào được sử dụng?
A.
Firestore
B.
Firebase Realtime Database
C.
Firebase Storage
D.
Firebase Functions
Đáp án đúng là:
THỰC HÀNH
ĐỀ BÀI 1:
Cài đặt Firebase và tích hợp vào dự án QUIZ (trải nghiệm dự án tại đường dẫn).
YÊU CẦU
Tạo một dự án Firebase mới trên Firebase Console.
Thiết lập dự án (Firebase SDK) trong ứng dụng web (HTML, CSS, JS).
Kết nối ứng dụng với Firebase bằng tệp cấu hình (firebaseConfig).
Kiểm tra kết nối thành công (in thông báo trên console).
ĐỀ BÀI 2:
Xây dựng giao diện cơ bản cho ứng dụng Quiz
YÊU CẦU
Tạo giao diện trang chủ với các nút bắt đầu quiz và xem bảng xếp hạng.
Tạo một template cho trang Quiz, bao gồm: hiển thị câu hỏi, 4 nút trả lời, và hiển thị điểm.
Thêm nút "Lưu điểm" và hộp thoại nhập tên người dùng sau khi hoàn thành quiz.
Tạo file cấu trúc thư mục dự án (HTML, CSS, JS).');
INSERT INTO homework_assignments (id, course_code, course_name, session_number, title, source_file, problem_text) VALUES ('JSI-05', 'JSI', 'Coding Web Developer', 5, '', '[JSI - Homework] Buổi 5.docx', 'BÀI TẬP VỀ NHÀ: BUỔI 5
Bộ môn: Coding
Năm môn: Web Developer - Intensive
Độ tuổi học viên: 13 - 17 Tuổi
Thời lượng: 120 phút
TRẮC NGHIỆM
CÂU HỎI 1:
Firebase Firestore lưu dữ liệu theo cấu trúc ____ và ____, giúp dễ dàng quản lý và mở rộng cơ sở dữ liệu.
A.
Bảng, Hàng
B.
Bộ sưu tập (Collections), Tài liệu (Documents)
C.
Hàng, Cột
D.
Cây, Nút
Đáp án đúng là:
CÂU HỎI 2:
Chọn câu sai khi nói về Firebase Firestore
A.
Firestore hỗ trợ truy vấn theo điều kiện.
B.
Firestore lưu dữ liệu dạng NoSQL.
C.
Firestore không hỗ trợ các thao tác thời gian thực (real-time).
D.
Firestore có thể được tích hợp với các dịch vụ khác của Firebase.
Đáp án đúng là:
CÂU HỎI 3:
Đoạn mã sau có lỗi, hãy xác định:
A.
Không có lỗi trong đoạn code trên.
B.
Hàm add không tồn tại trong Firestore API.
C.
Cần khởi tạo Firebase trước khi gọi getFirestore().
D.
Hàm collection không đúng, cần sử dụng doc.
Đáp án đúng là:
CÂU HỎI 4:
Để truy vấn tất cả các tài liệu trong bộ sưu tập posts có trường likes lớn hơn 100, bạn cần sử dụng:
A.
db.collection(''posts'').where(''likes'', ''>'', 100)
B.
db.collection(''posts'').filter(''likes > 100'')
C.
db.doc(''posts'').get(''likes'', ''>'', 100)
D.
db.collection(''posts'').find(''likes > 100'')
Đáp án đúng là:
CÂU HỎI 5:
Firestore cung cấp các phương thức sau, ngoại trừ:
A.
add()
B.
set()
C.
update()
D.
insert()
Đáp án đúng là:
CÂU HỎI 6:
Firebase Storage lưu trữ dữ liệu dưới dạng ____, giúp quản lý tệp hiệu quả.
A.
Object
B.
JSON
C.
File
D.
Blob
Đáp án đúng là:
CÂU HỎI 7:
Đoạn mã sau có lỗi, hãy xác định:
A.
firebase.storage() không phải là phương thức hợp lệ.
B.
Hàm put không tồn tại trong Storage API.
C.
Cần truyền tham số metadata khi sử dụng put.
D.
Cần khởi tạo Firebase trước khi gọi firebase.storage().
Đáp án đúng là:
CÂU HỎI 8:
Firebase Storage có thể được sử dụng cho:
A.
Lưu trữ tệp hình ảnh và video.
B.
Lưu trữ dữ liệu dạng NoSQL.
C.
Lưu trữ các bản ghi dạng SQL.
D.
Truy vấn dữ liệu thời gian thực.
Đáp án đúng là:
CÂU HỎI 9:
Firebase Storage hỗ trợ các phương thức sau, ngoại trừ:
A.
put()
B.
getDownloadURL()
C.
delete()
D.
query()
Đáp án đúng là:
CÂU HỎI 10:
Để lấy URL tải xuống của một tệp trong Firebase Storage, bạn sử dụng phương thức ____.
A.
downloadURL()
B.
getDownloadURL()
C.
getURL()
D.
fetchDownloadURL()
Đáp án đúng là:
THỰC HÀNH
ĐỀ BÀI 1:
Xây dựng bảng xếp hạng điểm cao với Firebase Firestore
YÊU CẦU:
Lấy danh sách điểm số cao từ Firestore và sắp xếp theo thứ tự giảm dần.
Hiển thị top 10 người dùng có điểm cao nhất trên giao diện bảng xếp hạng.
Thêm chức năng tìm kiếm điểm số của người dùng qua tên tài khoản.
Cập nhật bảng xếp hạng khi có người dùng mới lưu điểm.
ĐỀ BÀI 2:
Tải và lưu trữ câu hỏi Quiz từ Firebase Firestore
YÊU CẦU:
Thiết lập collection trên Firestore để lưu danh sách câu hỏi với cấu trúc:
Nội dung câu hỏi
Các lựa chọn trả lời
Đáp án đúng
Độ khó
Lấy ngẫu nhiên 10 câu hỏi từ Firestore theo độ khó người dùng chọn.
Hiển thị câu hỏi trên giao diện Quiz từ dữ liệu Firestore.
Cập nhật hệ thống chấm điểm dựa trên câu trả lời từ người dùng.');
INSERT INTO homework_assignments (id, course_code, course_name, session_number, title, source_file, problem_text) VALUES ('JSI-01', 'JSI', 'Coding Web Developer', 1, '', '[JSI - Homework] Buổi 1.docx', 'BÀI TẬP VỀ NHÀ: BUỔI 1
Bộ môn: Coding
Năm môn: Web Developer - Intensive
Độ tuổi học viên: 13 - 17 Tuổi
Thời lượng: 120 phút
TRẮC NGHIỆM
CÂU HỎI 1:
Chọn câu sai về thẻ <img> trong HTML
A.
Thẻ <img> không cần thẻ đóng.
B.
Thuộc tính alt giúp mô tả hình ảnh nếu hình ảnh không tải được.
C.
Thẻ <img> bắt buộc phải có thuộc tính src.
D.
Thẻ <img> có thể chứa văn bản bên trong như <p>Text</p>.
Đáp án đúng là:
CÂU HỎI 2:
Xác định lỗi trong đoạn mã CSS sau:
A.
Thiếu dấu chấm phẩy sau color: blue
B.
Thiếu dấu chấm phẩy sau font-size
C.
Thiếu dấu hai chấm : trong font-size 20px
D.
Không có lỗi
Đáp án đúng là:
CÂU HỎI 3:
Để căn giữa một khối div bên trong thẻ cha theo chiều ngang, thuộc tính CSS nào sau đây là đúng nhất?
A.
align-items: center;
B.
margin: auto;
C.
text-align: center;
D.
float: center;
Đáp án đúng là:
CÂU HỎI 4:
Thuộc tính CSS nào được sử dụng để điều chỉnh khoảng cách bên trong của một phần tử từ viền ngoài vào trong?
A.
margin
B.
padding
C.
border
D.
space
Đáp án đúng là:
CÂU HỎI 5:
Đoạn mã JavaScript nào sau đây bị lỗi cú pháp?
A.
Thiếu dấu chấm phẩy sau let number = 5
B.
Sai dấu = trong if (number = 5)
C.
Thiếu dấu ngoặc {}
D.
Không có lỗi
Đáp án đúng là:
CÂU HỎI 6:
Trong JavaScript, phương thức nào sau đây được dùng để chuyển đổi một chuỗi string thành một số nguyên?
A.
parseInt()
B.
parseFloat()
C.
Number.parseInteger()
D.
Math.integer()
Đáp án đúng là:
CÂU HỎI 7:
Kết quả của biểu thức typeof null trong JavaScript là gì?
A.
null
B.
undefined
C.
object
D.
boolean
Đáp án đúng là:
CÂU HỎI 8:
Chọn câu sai về API trong lập trình web
A.
API có thể cung cấp dữ liệu dưới định dạng JSON hoặc XML.
B.
API thường sử dụng giao thức HTTP hoặc HTTPS để giao tiếp.
C.
API chỉ được sử dụng để giao tiếp giữa các trình duyệt và máy chủ.
D.
API có thể yêu cầu xác thực (authentication) để sử dụng.
Đáp án đúng là:
CÂU HỎI 9:
Đoạn mã CSS nào dưới đây sẽ gây lỗi và không hoạt động như mong đợi?
A.
display: flex không phù hợp với .container
B.
align-items: center không thể dùng với flex-direction
C.
flex-direction: column wrap không hợp lệ
D.
justify-content: space-between không thể dùng với flex
Đáp án đúng là:
CÂU HỎI 10:
Thuộc tính CSS nào dưới đây có thể dùng để tạo hiệu ứng chuyển động giữa các trạng thái của phần tử?
A.
animation-duration
B.
transform
C.
transition
D.
display
Đáp án đúng là:
THỰC HÀNH
ĐỀ BÀI 1:
Đề bài 1: Tạo hàm trả về số lượng giá trị "true" có trong một mảng.
YÊU CẦU
countTrue([true, false, false, true, false]) ➞ 2
countTrue([false, false, false, false]) ➞ 0
countTrue([]) ➞ 0
ĐỀ BÀI 2:
Để thực hành tìm nạp dữ liệu, hãy tạo một tệp có tên là Fetch_planets.html
Thêm HTML sơ bộ này vào tài liệu Fetch_planets của bạn:
YÊU CẦU:
URL nơi chứa dữ liệu hành tinh của chúng tôi: https://handlers.education.launchcode.org/static/planets.json.
Sử dụng phương thức .json() để in dữ liệu phản hồi
Kết quả: Sau mỗi lần click chuột dữ liệu về các hành tinh sẽ được thay đổi về: tên và hình ảnh hiển thị.');
