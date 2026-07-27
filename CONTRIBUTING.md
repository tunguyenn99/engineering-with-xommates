# 🤝 Hướng Dẫn Đóng Góp (Contributing Guidelines)

Chào mừng bạn đến với repo **Engineering With Xommates**! Tài liệu này hướng dẫn chi tiết về quy chuẩn viết tài liệu (Docs Guidelines) và quy trình đóng góp thông qua Pull Request (PR Workflow).

---

## 📝 Hướng Dẫn Triển Khai Viết Documentation (Docs Guidelines)

Để đảm bảo kho lưu trữ tri thức luôn nhất quán, rõ ràng và dễ tra cứu, tất cả các thành viên khi đóng góp tài liệu cần tuân thủ các quy chuẩn sau:

### 1. Cấu Trúc Thư Mục & File
* Tất cả tài nguyên đều phải nằm trong đúng **8 thư mục chuyên môn chính** tại thư mục gốc (`root`):
  - 🤖 `ai-agent/`
  - 💡 `ai-engineering/`
  - 🧠 `ml-engineering/`
  - ⚙️ `ml-ops/`
  - 🛠️ `data-engineering/`
  - 🔄 `data-ops/`
  - 🏛️ `data-architecture/`
  - 🌟 `experts-to-follow/`
* Mỗi thư mục chuyên môn chứa duy nhất file `README.md` lưu trữ bảng dữ liệu các tài nguyên thuộc lĩnh vực đó.
* Không tạo thêm các file văn bản lẻ rời rạc bên ngoài thư mục chuyên môn.

### 2. Định Dạng Bảng Biểu (Markdown Table Standards)
Mỗi file `README.md` trong thư mục chuyên môn bắt buộc phải trình bày tài liệu dưới dạng **Markdown Table** chuẩn 5 cột với cấu trúc như sau:

| STT | Tên Tài Nguyên / Liên Kết | Nguồn / Tác Giả | Nội Dung & Chủ Đề Chính | Giá Trị Học Tập / Ghi Chú |
| :---: | :--- | :--- | :--- | :--- |
| **1** | [Tên bài viết / link](https://example.com) | Tác giả / Nguồn | • Ý chính 1<br>• Ý chính 2 | Lý do chọn tài liệu & bài học đúc kết |

**Quy chuẩn chi tiết từng cột:**
* **`STT`**: Đánh số thứ tự tăng dần và in đậm (ví dụ: `**1**`, `**2**`,...). Căn giữa (`:---:`).
* **`Tên Tài Nguyên / Liên Kết`**: Tên hiển thị rõ ràng của tài liệu, gắn hyperlink dẫn trực tiếp đến URL gốc (`[Tên tài liệu](URL)`).
* **`Nguồn / Tác Giả`**: Tên đơn vị xuất bản, doanh nghiệp hoặc tên chuyên gia (ví dụ: *Microsoft Learn*, *Uber Engineering*, *Matt Pocock*).
* **`Nội Dung & Chủ Đề Chính`**: Liệt kê từ 2-4 ý chính bằng dấu gạch đầu dòng (`•`), các ý phân cách bằng thẻ xuống dòng `<br>`.
* **`Giá Trị Học Tập / Ghi Chú`**: Đánh giá ngắn gọn lý do nên đọc tài liệu và ứng dụng thực tiễn trong công việc.

### 3. Nguyên Tắc Độc Nhất & Truy Cập Đọc Nội Dung (Uniqueness & Context Rule)
* **Truy cập nội dung trước khi viết**: Phải truy cập trang web để đọc hiểu và tổng hợp đúng bản chất nội dung trước khi thêm vào docs.
* **Không lặp lại liên kết (No Duplicate Links)**: Mỗi liên kết URL chỉ xuất hiện duy nhất ở **1 thư mục chuyên môn**.

---

## 🚀 Quy Trình Đóng Góp & Tạo Pull Request (PR Workflow)

Mọi thay đổi hoặc bổ sung tài liệu mới bắt buộc phải trải qua quy trình Git Feature Branch & Pull Request theo các bước sau:

### Bước 1: Khởi Tạo Môi Trường Làm Việc (Environment Setup)
Trước khi bắt đầu đóng góp, hãy chạy kịch bản khởi tạo môi trường phù hợp với Hệ điều hành của bạn:

* **Đối với Linux / macOS (Bash Shell)**:
  ```bash
  chmod +x scripts/setup_bash.sh
  ./scripts/setup_bash.sh
  # Hoặc lệnh nhanh: ./setup.sh
  ```

* **Đối với Windows (PowerShell)**:
  ```powershell
  .\scripts\setup_powershell.ps1
  ```

### Bước 2: Tạo Feature Branch Mới Từ `main`
Luôn cập nhật branch `main` mới nhất trước khi rẽ nhánh. Đặt tên branch theo cấu trúc `feature/meeting-YYYYMMDD-XX` (trong đó `XX` là số thứ tự `01`, `02`, `03`... nếu có nhiều PR trong cùng một ngày):

```bash
git checkout main
git pull origin main
git checkout -b feature/meeting-YYYYMMDD-01
# Ví dụ PR 1 trong ngày: git checkout -b feature/meeting-20260728-01
# Ví dụ PR 2 trong ngày: git checkout -b feature/meeting-20260728-02
```

### Bước 3: Thực Hiện Thay Đổi & Cập Nhật Tài Liệu
* Bổ sung / chỉnh sửa thông tin tài liệu vào file `README.md` của thư mục chuyên môn tương ứng.

### Bước 4: Kiểm Tra Tính Hợp Lệ & Không Trùng Lặp
Chạy script kiểm tra tự động xem có đường dẫn URL nào bị trùng lặp giữa các thư mục chuyên môn hay không:

```bash
python3 scripts/validate.py
```

### Bước 5: Commit Theo Chuẩn Conventional Commits
Đóng gói các thay đổi với commit message rõ ràng:

```bash
git add .
git commit -m "docs: add new AI engineering resources"
```

### Bước 6: Push Branch & Tạo Pull Request (PR)
Push branch lên GitHub/GitLab và mở Pull Request để review:

```bash
git push origin feature/meeting-20260728-01
```

* **Tên Pull Request**: `[Docs] <Tóm tắt thay đổi>` (Ví dụ: `[Docs] Update documentation guidelines & meeting notes 2026-07-28`)
* **Mô tả PR**: Liệt kê ngắn gọn các tài liệu được thêm mới / chỉnh sửa và lý do phân loại.
* Chờ ít nhất 1 thành viên review và approve trước khi merge vào nhánh `main`.
