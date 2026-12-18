# Giảm tổn thất sau thu hoạch, sơ chế và bảo quản kho lạnh nông sản

> **Nhóm chuyên môn:** Nông nghiệp, OCOP, HTX & ESG Xanh | **Kho độc lập:** `vbc-official/agr-postharvest-loss-coldstorage` | **Giấy phép:** MIT

Hướng dẫn thiết lập quy trình thu hoạch đúng độ chín, làm mát nhanh (pre-cooling), phân loại sơ chế, xử lý chống nấm bệnh và vận hành kho lạnh bảo quản theo dải nhiệt độ - độ ẩm tối ưu cho từng nhóm rau quả.

---

## 1. Chức năng cốt lõi của Skill

Skill này giúp AI Agent và người dùng thực hiện trọn vẹn nghiệp vụ **Giảm tổn thất sau thu hoạch, sơ chế và bảo quản kho lạnh nông sản** theo quy trình chuẩn hóa:
1. **Kiểm tra & thu thập đủ đầu vào bắt buộc:** Tự động rà soát 4 trường dữ liệu đầu vào trước khi xử lý.
2. **Thực thi theo quy trình 5 bước chuẩn:** Dẫn dắt từng bước từ phân tích điều kiện, áp dụng căn cứ pháp lý đến hoàn thiện hồ sơ/kết quả đầu ra.
3. **Kiểm soát rủi ro & nghiệm thu:** Áp dụng các quy tắc kiểm soát bắt buộc, cảnh báo lỗi thường gặp và xuất checklist nghiệm thu 4 điểm.

## 2. Khi nào kích hoạt & Câu lệnh gọi mẫu

- Hợp tác xã, trang trại hoặc vựa thu mua nông sản gặp tỷ lệ hư hỏng, thối nhũn hoặc héo sụt trọng lượng sau thu hoạch trên 15-25%.
- Cần tư vấn thiết kế quy trình sơ chế và thông số vận hành kho lạnh (nhiệt độ, độ ẩm, thông gió) cho trái cây, rau ăn lá hoặc hoa tươi.
- Chuẩn bị kéo dài thời gian bảo quản (shelf-life) để vận chuyển đường biển xuất khẩu hoặc trữ hàng điều tiết giá thị trường.

**Ví dụ câu lệnh gọi AI Agent (Prompt mẫu):**
- *"Áp dụng skill `agr-postharvest-loss-coldstorage` để thực hiện: Giảm tổn thất sau thu hoạch, sơ chế và bảo quản kho lạnh nông sản."*
- *"Kiểm tra dữ liệu đầu vào và lập checklist nghiệm thu cho nghiệp vụ Giảm tổn thất sau thu hoạch, sơ chế và bảo quản kho lạnh nông sản."*
- *"Hướng dẫn chi tiết từng bước và cảnh báo lỗi thường gặp khi làm Giảm tổn thất sau thu hoạch, sơ chế và bảo quản kho lạnh nông sản."*

## 3. Căn cứ pháp lý & Chuẩn nghiệp vụ

- Các tiêu chuẩn quốc gia về bảo quản nông sản (TCVN cho kho lạnh bảo quản rau quả tươi, bao bì đóng gói thông thoáng).
- Nguyên tắc sinh lý sau thu hoạch (Postharvest Biology): kiểm soát hô hấp, sản sinh khí Ethylene và tổn thương lạnh (Chilling Injury).
- Quy chuẩn kỹ thuật quốc gia về an toàn thực phẩm trong sơ chế, đóng gói nông sản tươi.

## 4. Dữ liệu đầu vào cần chuẩn bị

| Trường dữ liệu | Mô tả & Yêu cầu cụ thể |
| :--- | :--- |
| **Loại nông sản & đặc tính** | Tên sản phẩm (hô hấp đột biến như xoài/chuối/bơ hay không đột biến như cam/nho/rau lá), độ chín khi thu hoạch. |
| **Sản lượng & thời gian lưu kho** | Khối lượng thu hoạch mỗi ngày (tấn/ngày), thời gian bảo quản mục tiêu (vài ngày đi siêu thị hay vài tuần đi tàu biển). |
| **Hiện trạng thiết bị sơ chế** | Có hệ thống làm mát nhanh (hydro-cooling, forced-air cooling), bồn rửa, máy sấy hay kho lạnh hiện hữu chưa. |
| **Điểm gây hao hụt hiện tại** | Tỷ lệ dập nát khi vận chuyển từ vườn, tỷ lệ thối cuống, mất nước hay cháy lạnh đang ghi nhận. |

**Mẫu JSON đầu vào (`input.json`):**
```json
{
  "Loại nông sản & đặc tính": "<Tên sản phẩm (hô hấp đột biến như xoài/chuối/bơ >",
  "Sản lượng & thời gian lưu kho": "<Khối lượng thu hoạch mỗi ngày (tấn/ngày), thời g>",
  "Hiện trạng thiết bị sơ chế": "<Có hệ thống làm mát nhanh (hydro-cooling, forced>",
  "Điểm gây hao hụt hiện tại": "<Tỷ lệ dập nát khi vận chuyển từ vườn, tỷ lệ thối>"
}
```

## 5. Quy trình thực hiện chi tiết từng bước

### Bước 1: Chuẩn hóa thời điểm và kỹ thuật thu hoạch tại vườn
  - Thu hoạch vào lúc sáng sớm hoặc chiều mát khi nhiệt độ đồng ruộng thấp; tránh thu hoạch ngay sau mưa lớn để hạn chế nấm bệnh xâm nhập.
  - Sử dụng kéo cắt cuống chuyên dụng, sọt nhựa có lót xốp/bọt biển, tuyệt đối không đổ đống trực tiếp xuống đất hoặc chất quá cao gây dập cơ học.

### Bước 2: Thực hiện làm mát nhanh (Pre-cooling) để hạ nhiệt đồng ruộng
  - Đưa nông sản vào khu vực râm mát và làm mát nhanh trong vòng 2-4 giờ sau thu hoạch bằng không khí cưỡng bức (Forced-air cooling) hoặc nước lạnh (Hydro-cooling với rau/quả chịu nước).
  - Không đưa trực tiếp nông sản đang nóng vào kho lạnh bảo quản lâu dài vì sẽ gây ngưng tụ ẩm trên bề mặt quả và làm quá tải máy nén kho.

### Bước 3: Sơ chế, làm sạch và xử lý bảo quản an toàn
  - Loại bỏ ngay các quả bị trầy xước, dập nát, sâu bệnh để tránh lây nhiễm chéo bào tử nấm và kích thích sinh khí Ethylene.
  - Rửa sạch bằng nước đạt chuẩn sinh hoạt có bổ sung chất khử trùng được phép dùng trong thực phẩm (như Clo nồng độ kiểm soát hoặc Ozone/Peracetic acid), sau đó làm khô ráo hoàn toàn bề mặt trước khi đóng gói.

### Bước 4: Cài đặt thông số kho lạnh theo ngưỡng tương thích nhóm sản phẩm
  - Phân nhóm kho lạnh theo dải nhiệt độ: Nhóm chịu lạnh (0-2 độ C, độ ẩm 90-95% cho bắp cải, cà rốt, táo) và Nhóm nhiệt đới nhạy cảm lạnh (10-13 độ C, độ ẩm 85-90% cho xoài, chuối, thanh long, bơ).
  - Không lưu trữ chung sản phẩm sinh nhiều Ethylene (chuối, xoài, táo, cà chua chín) với sản phẩm nhạy cảm Ethylene (xà lách, dưa chuột, bông cải xanh, hoa).

### Bước 5: Thiết kế bao bì thông thoáng và giám sát chuỗi lạnh
  - Sử dụng thùng carton hoặc sọt có lỗ thoáng khí sắp xếp thẳng hàng theo luồng gió của dàn lạnh, chừa khoảng trống cách tường và sàn pallet tối thiểu 10-15 cm.
  - Đặt nhiệt kế tự ghi (Data Logger) trong kho và trong container vận chuyển để theo dõi liên tục biến động nhiệt độ - độ ẩm.

## 6. Công thức, Định mức & Quy tắc kiểm soát

- Quy tắc Q10 trong sinh lý sau thu hoạch: Cứ giảm 10 độ C nhiệt độ bảo quản, tốc độ hô hấp và hư hỏng của nông sản giảm từ 2 đến 3 lần.
- Ngưỡng tổn thương lạnh (Chilling Injury): Trái cây nhiệt đới (chuối, xoài, dứa, chanh leo) nếu bảo quản dưới 7-10 độ C sẽ bị thâm vỏ, sượng ruột và không chín được.
- Tỷ lệ thông thoáng thùng carton đóng gói kho lạnh: Diện tích lỗ thoáng nên chiếm khoảng 5-8% diện tích bề mặt vách thùng và phải thẳng hàng với hướng gió.

## 7. Lỗi thường gặp & Checklist nghiệm thu

### Lỗi thực tế cần tránh
- [!] Đưa cả container nông sản nhiệt độ 32 độ C trực tiếp vào kho lạnh thiết kế chỉ để duy trì nhiệt độ (holding room), làm hàng ở giữa đống bị hấp hơi thối nhũn.
- [!] Cài chung một nhiệt độ 4 độ C cho tất cả các loại trái cây nhiệt đới khiến xoài, chuối, thanh long bị cháy lạnh thâm đen vỏ.
- [!] Xếp hàng kín khít từ sàn lên sát trần và áp sát tường khiến luồng khí lạnh không tuần hoàn được, tạo điểm nóng cục bộ.

### Checklist đầu ra bắt buộc
- [ ] Bảng tra cứu thông số Nhiệt độ - Độ ẩm - Thời gian bảo quản tối ưu theo nhóm nông sản
- [ ] Quy trình vận hành chuẩn (SOP) thu hoạch, làm mát nhanh và sơ chế giảm hao hụt
- [ ] Ma trận phân nhóm tương thích (tránh để chung hàng sinh Ethylene và hàng nhạy Ethylene)
- [ ] Checklist kiểm tra thiết kế kho lạnh, xếp pallet và giám sát Data Logger

## 8. Hướng dẫn Cài đặt & Cấu trúc Kho

### Cài đặt trực tiếp vào dự án / công cụ AI
```bash
git clone https://github.com/vbc-official/agr-postharvest-loss-coldstorage.git
```

- **Antigravity Plugin:** chép thư mục này vào `%USERPROFILE%\.gemini\config\plugins\agr-postharvest-loss-coldstorage` (Windows) hoặc `~/.gemini/config/plugins/agr-postharvest-loss-coldstorage` (macOS/Linux).
- **Standalone Skill (Antigravity / Claude Code / Codex / Cursor / Gemini CLI):** chép `skills/agr-postharvest-loss-coldstorage/` vào `.agents/skills/agr-postharvest-loss-coldstorage` hoặc `.claude/skills/agr-postharvest-loss-coldstorage`.

### Cấu trúc tệp trong Repository
```text
agr-postharvest-loss-coldstorage/
├── SKILL.md                              # Hướng dẫn chuẩn cho AI Agent (YAML + 6 mục)
├── skills/agr-postharvest-loss-coldstorage/SKILL.md         # Bản tương thích Plugin/Agents
├── plugin.json                           # Metadata Antigravity Plugin
├── README.md                             # Tài liệu hướng dẫn đầy đủ
└── assets/icon.svg
```

## Giấy phép

MIT License - Copyright (c) 2026 Vietnam Enterprise Community Development Co., Ltd. (VBC).
