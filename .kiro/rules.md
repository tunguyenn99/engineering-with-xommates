# Kiro Assistant Rules & Project Specifications

## Repository Structure
Maintain the 8 core domain folders at the root:
- `ai-agent/`
- `ai-engineering/`
- `ml-engineering/`
- `ml-ops/`
- `data-engineering/`
- `data-ops/`
- `data-architecture/`
- `experts-to-follow/`

## Content & Format Rules
- Format all resources into a single 5-column Markdown table per domain `README.md`.
- Never duplicate URLs across domain folders. Validate using `python3 scripts/validate.py`.
- Keep root `README.md` clean and concise.
- Use Git Feature Branches with sequence suffix: `feature/meeting-YYYYMMDD-XX` (e.g. `feature/meeting-20260728-01`, `feature/meeting-20260728-02`).
