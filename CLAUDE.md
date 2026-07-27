# Project Instructions for Claude Code / Claude AI

## Repository Purpose & Structure
This repository organizes technical documentation into 8 root domain directories (`ai-agent/`, `ai-engineering/`, `ml-engineering/`, `ml-ops/`, `data-engineering/`, `data-ops/`, `data-architecture/`, `experts-to-follow/`).

## Guidelines for Claude
- **Root `README.md`**: Stores ONLY the directory structure map linking to domain `README.md` files.
- **`CONTRIBUTING.md`**: Stores documentation guidelines, table formatting rules, and Git PR workflows.
- **Subfolder `README.md`**: Stores resources in 5-column Markdown tables (`STT`, `Tên Tài Nguyên / Liên Kết`, `Nguồn / Tác Giả`, `Nội Dung & Chủ Đề Chính`, `Giá Trị Học Tập / Ghi Chú`).
- **No Duplicate URLs**: Ensure each URL is included in only one domain folder. Run `python3 scripts/validate.py` to verify.
- **Git Branch Naming**: Use format `feature/meeting-YYYYMMDD-XX` (e.g. `feature/meeting-20260728-01`, `feature/meeting-20260728-02`).
