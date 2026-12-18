# Phân tích thông điệp đối thủ và tìm khoảng trống định vị

> **Nhóm chuyên môn:** SEO, Nội dung, Social & Thương hiệu | **Kho độc lập:** `vbc-official/mkt-competitor-messaging-teardown` | **Giấy phép:** MIT

Thực hiện giải phẫu (Teardown) toàn diện thông điệp truyền thông, lời hứa giá trị, cấu trúc chào hàng và đánh giá khách hàng của 3-5 đối thủ cạnh tranh để tìm ra khoảng trống định vị (Positioning Gap) mà thương hiệu có thể chiếm lĩnh.

---

## 1. Chức năng cốt lõi của Skill

Skill này giúp AI Agent và người dùng thực hiện trọn vẹn nghiệp vụ **Phân tích thông điệp đối thủ và tìm khoảng trống định vị** theo quy trình chuẩn hóa:
1. **Kiểm tra & thu thập đủ đầu vào bắt buộc:** Tự động rà soát 4 trường dữ liệu đầu vào trước khi xử lý.
2. **Thực thi theo quy trình 5 bước chuẩn:** Dẫn dắt từng bước từ phân tích điều kiện, áp dụng căn cứ pháp lý đến hoàn thiện hồ sơ/kết quả đầu ra.
3. **Kiểm soát rủi ro & nghiệm thu:** Áp dụng các quy tắc kiểm soát bắt buộc, cảnh báo lỗi thường gặp và xuất checklist nghiệm thu 4 điểm.

## 2. Khi nào kích hoạt & Câu lệnh gọi mẫu

- Thương hiệu chuẩn bị gia nhập thị trường, tái định vị hoặc thấy tỷ lệ chuyển đổi giảm do đối thủ cạnh tranh gay gắt.
- Các bài quảng cáo và landing page của doanh nghiệp đang nói giống hệt đối thủ, dẫn đến cuộc chiến giảm giá.
- Cần dữ liệu khách quan để thuyết phục ban lãnh đạo chọn hướng đi thông điệp khác biệt.

**Ví dụ câu lệnh gọi AI Agent (Prompt mẫu):**
- *"Áp dụng skill `mkt-competitor-messaging-teardown` để thực hiện: Phân tích thông điệp đối thủ và tìm khoảng trống định vị."*
- *"Kiểm tra dữ liệu đầu vào và lập checklist nghiệm thu cho nghiệp vụ Phân tích thông điệp đối thủ và tìm khoảng trống định vị."*
- *"Hướng dẫn chi tiết từng bước và cảnh báo lỗi thường gặp khi làm Phân tích thông điệp đối thủ và tìm khoảng trống định vị."*

## 3. Căn cứ pháp lý & Chuẩn nghiệp vụ

- Luật Cạnh tranh 2018 và Luật Quảng cáo (nghiêm cấm hành vi cạnh tranh không lành mạnh, bôi nhọ hoặc so sánh trực tiếp gây thiệt hại cho đối thủ).
- Phân tích cạnh tranh dựa trên dữ liệu công khai (OSINT: Website, Meta Ad Library, TikTok Creative Center, Review công khai trên sàn TMĐT/Google Maps).
- Khung phân tích định vị April Dunford (Obviously Awesome) và Ma trận Value Proposition.

## 4. Dữ liệu đầu vào cần chuẩn bị

| Trường dữ liệu | Mô tả & Yêu cầu cụ thể |
| :--- | :--- |
| **Thông tin doanh nghiệp mình** | Sản phẩm, mức giá, thông điệp hiện tại và điểm mạnh thực chất. |
| **Danh sách 3-5 đối thủ chính** | Tên thương hiệu và link Website/Fanpage/Sàn TMĐT của đối thủ trực tiếp hoặc gián tiếp. |
| **Dữ liệu quan sát được (nếu có)** | Các mẫu quảng cáo đối thủ đang chạy, tiêu đề trang chủ hoặc phản hồi khách hàng về đối thủ. |
| **Mục tiêu sử dụng kết quả** | Viết lại thông điệp Landing Page, tìm góc chạy Ads mới hay tái định vị toàn thương hiệu. |

**Mẫu JSON đầu vào (`input.json`):**
```json
{
  "Thông tin doanh nghiệp mình": "<Sản phẩm, mức giá, thông điệp hiện tại và điểm m>",
  "Danh sách 3-5 đối thủ chính": "<Tên thương hiệu và link Website/Fanpage/Sàn TMĐT>",
  "Dữ liệu quan sát được (nếu có)": "<Các mẫu quảng cáo đối thủ đang chạy, tiêu đề tra>",
  "Mục tiêu sử dụng kết quả": "<Viết lại thông điệp Landing Page, tìm góc chạy A>"
}
```

## 5. Quy trình thực hiện chi tiết từng bước

### Bước 1: Thu thập Thông điệp bề mặt tại các điểm chạm công khai
  - Ghi lại nguyên văn câu Headline trên Trang chủ, Mô tả Bio mạng xã hội và 3-5 mẫu quảng cáo chạy lâu nhất của từng đối thủ (trên Meta Ad Library).
  - Ghi nhận cấu trúc chào hàng (Offer): mức giá, gói combo, chính sách bảo hành/dùng thử và CTA chính.

### Bước 2: Giải phẫu Lời hứa giá trị và Giọng điệu (Messaging Matrix)
  - Lập bảng so sánh đối chiếu các đối thủ theo trục: Khách hàng họ nhắm tới | Nỗi đau họ đánh vào | Lời hứa chính | Bằng chứng họ đưa ra | Giọng văn.
  - Nhận diện những câu sáo rỗng mà mọi đối thủ đều đang lặp lại (ví dụ: ai cũng nói 'giá rẻ nhất', 'uy tín 10 năm').

### Bước 3: Khai thác Điểm yếu từ Đánh giá 1-3 sao của khách hàng đối thủ
  - Tổng hợp các phàn nàn lặp đi lặp lại trong phần đánh giá công khai (Google Maps, Shopee, TikTok, hội nhóm) về đối thủ (ví dụ: giao hàng chậm, tư vấn hời hợt, khó bảo hành, hướng dẫn khó hiểu).
  - Đối chiếu xem doanh nghiệp của mình có giải quyết triệt để được những điểm yếu đó không.

### Bước 4: Xác định Khoảng trống Định vị (White Space) và Đề xuất Thông điệp mới
  - Tìm giao điểm giữa: [Điều khách hàng rất cần nhưng đối thủ đang bỏ quên] + [Năng lực thật sự của doanh nghiệp mình].
  - Đề xuất 2-3 góc độ thông điệp mới (New Messaging Angles) và viết lại câu Headline trang chủ mẫu để tạo sự khác biệt rõ rệt.

### Bước 5: Thiết lập Ranh giới Pháp lý và Lịch theo dõi định kỳ
  - Đảm bảo mọi thông điệp mới chỉ tập trung khẳng định giá trị của mình, tuyệt đối không nêu tên hay công kích hạ bệ đối thủ vi phạm Luật Cạnh tranh.
  - Cập nhật bảng Teardown mỗi quý một lần để nắm bắt sự chuyển dịch của thị trường.

## 6. Công thức, Định mức & Quy tắc kiểm soát

- Quy tắc Tìm White Space: Đừng cố nói 'tốt hơn' trên cùng một tiêu chí đối thủ đang dẫn đầu; hãy định nghĩa lại cuộc chơi bằng một tiêu chí mới có lợi cho mình.
- Quy tắc So sánh An toàn: Chỉ so sánh với 'giải pháp thông thường/truyền thống trên thị trường', không chỉ đích danh tên nhãn hiệu đối thủ trong quảng cáo.
- Tín hiệu Quảng cáo Thắng: Mẫu quảng cáo nào của đối thủ xuất hiện trên Ad Library liên tục > 60 ngày thường là mẫu đang mang lại hiệu quả kinh doanh tốt.

## 7. Lỗi thường gặp & Checklist nghiệm thu

### Lỗi thực tế cần tránh
- [!] Sao chép y nguyên thông điệp và giao diện của đối thủ dẫn đầu, tự biến mình thành 'bản sao mờ nhạt'.
- [!] Chỉ nhìn vào giá bán của đối thủ mà bỏ qua chính sách hậu mãi, trải nghiệm dịch vụ và nỗi đau ẩn sau đánh giá 2-3 sao.
- [!] Đưa thông tin công kích, dìm hàng đối thủ vào bài viết bán hàng gây rủi ro kiện tụng theo Luật Cạnh tranh.

### Checklist đầu ra bắt buộc
- [ ] Bảng Ma trận Giải phẫu Thông điệp (Messaging Teardown Matrix) của 3-5 đối thủ.
- [ ] Tổng hợp các Điểm nghẽn/Phàn nàn phổ biến của khách hàng trên thị trường.
- [ ] Bản đồ Khoảng trống Định vị (White Space) và 3 góc độ thông điệp khác biệt đề xuất.
- [ ] Mẫu viết lại Headline trang chủ + 3 ý tưởng nội dung Ads đánh vào khoảng trống thị trường.

## 8. Hướng dẫn Cài đặt & Cấu trúc Kho

### Cài đặt trực tiếp vào dự án / công cụ AI
```bash
git clone https://github.com/vbc-official/mkt-competitor-messaging-teardown.git
```

- **Antigravity Plugin:** chép thư mục này vào `%USERPROFILE%\.gemini\config\plugins\mkt-competitor-messaging-teardown` (Windows) hoặc `~/.gemini/config/plugins/mkt-competitor-messaging-teardown` (macOS/Linux).
- **Standalone Skill (Antigravity / Claude Code / Codex / Cursor / Gemini CLI):** chép `skills/mkt-competitor-messaging-teardown/` vào `.agents/skills/mkt-competitor-messaging-teardown` hoặc `.claude/skills/mkt-competitor-messaging-teardown`.

### Cấu trúc tệp trong Repository
```text
mkt-competitor-messaging-teardown/
├── SKILL.md                              # Hướng dẫn chuẩn cho AI Agent (YAML + 6 mục)
├── skills/mkt-competitor-messaging-teardown/SKILL.md         # Bản tương thích Plugin/Agents
├── plugin.json                           # Metadata Antigravity Plugin
├── README.md                             # Tài liệu hướng dẫn đầy đủ
└── assets/icon.svg
```

## Giấy phép

MIT License - Copyright (c) 2026 Vietnam Enterprise Community Development Co., Ltd. (VBC).
