<p align="center">
  <img src="docs/assets/banner.svg" alt="new-interview — Obsidian Copper Banner" width="100%" />
</p>

# new-interview

> **Duplicate Variant Notice:** This repository (`rohith45637/new-interview`, `3` commits on `2026-09-03` by `santhosh kumar`) is a teammate-contributed snapshot of the AI 1-to-1 Interview platform featuring Windows `.bat` convenience launchers (`install_dependencies.bat`, `start_server.bat`).
>
> For the active, canonical codebase (18 commits through `2026-09-08`, without nested duplicate subtrees), see **[`rohith45637/ai-1-to-1-interview`](https://github.com/rohith45637/ai-1-to-1-interview)**.

---

## Overview & Problem Statement

`new-interview` packages the FastAPI + React + Gemini AI 1-to-1 Interview platform with one-click Windows batch scripts (`install_dependencies.bat` and `start_server.bat`) to simplify local setup across `http://127.0.0.1:8000` and `http://localhost:5173`.

---

## Key Features

- **Windows Convenience Launchers:**
  - `install_dependencies.bat`: Verifies Python/Node, copies `backend/.env.example` to `backend/.env` if missing, installs `backend/requirements.txt`, and runs `npm install` in `frontend/`.
  - `start_server.bat`: Starts FastAPI (`uvicorn app.main:app --port 8000`) and Vite (`npm run dev`) in separate command windows and opens `http://localhost:5173`.
- **Core AI Interview Platform:** Dual resume/role entry modes, ATS scoring, Web Speech API interaction, webcam feed, and 6-dimension STAR evaluation (`backend/app/`, `frontend/src/`).

---

## Tech Stack

<p align="center">
  <img src="docs/assets/tech-card.svg" alt="new-interview — Verified Stack & Hygiene Fixes" width="100%" />
</p>

---

## Verified Architecture & Structural Note

<p align="center">
  <img src="docs/assets/architecture.svg" alt="new-interview — Architecture & Duplication Map" width="100%" />
</p>

> **Structural Note:** `api/` and `backend/` also contain an extra nested duplicate folder (`ai-interview-main/ai-1-to-1-interview-vercel-ready/ai-1-to-1-interview-main/...`). Application entrypoints run from the top-level `backend/app/main.py`, `api/index.py`, and `frontend/`.

---

## Verification & Hygiene Evidence

| Check | Scope | Observed Result |
| :--- | :--- | :--- |
| **Python Syntax** | Byte-level `ast.parse` across all `65` `.py` files | **0 syntax errors** (`16` model/parser files contain a leading UTF-8 BOM `\ufeff`) |
| **Bytecode Hygiene** | `git rm --cached` on tracked `*.pyc` files | **Untracked `64` committed `.pyc` files** across `api/` and `backend/` on `redesign/obsidian-copper` |
| **`.gitignore` Hygiene** | Removed leading UTF-8 BOM (`\ufeff`) | Replaced with clean UTF-8 `.gitignore` covering `**/__pycache__/`, `*.py[cod]`, `.env*`, `*.db`, `node_modules/` |
| **Backend Tests** | `backend/tests/test_interview_system.py` | Not executed locally without virtualenv; global Python collection failed on missing `pypdf` |

---

## Development Timeline (`git log`)

| Date | Commit | Author | Summary |
| :--- | :--- | :--- | :--- |
| `2026-09-03` | `8d9c3ee` | `santhosh kumar` | Initial commit |
| `2026-09-03` | `e04ee43` | `santhosh kumar` | Organize directory structure and add `.gitignore` |
| `2026-09-03` | `ef30582` | `santhosh kumar` | Add `install_dependencies.bat` and `start_server.bat` launchers |

---

## Installation & Usage

### Windows Batch Launchers
```bat
install_dependencies.bat
start_server.bat
```

### Manual Setup (Cross-Platform)
```bash
# Backend
cd backend
python -m venv .venv
# Windows PowerShell: .\.venv\Scripts\Activate.ps1
pip install -r requirements.txt
cp .env.example .env
python -m uvicorn app.main:app --reload --port 8000

# Frontend (new terminal)
cd frontend
npm ci
npm run dev
```

---

## Troubleshooting & Consolidation Recommendation

- **Previously tracked `.pyc` files & BOM `.gitignore`:** Older commits tracked `cpython-312` `.pyc` files because `.gitignore` started with a UTF-8 BOM (`\ufeffnode_modules/`) and only listed shallow `__pycache__/` patterns. Both are fixed on `redesign/obsidian-copper`.
- **Consolidation:** Keep `new-interview` unpinned and archive/consolidate with [`rohith45637/ai-1-to-1-interview`](https://github.com/rohith45637/ai-1-to-1-interview) once approved, preserving attribution to `santhosh kumar`.

---

## Security Considerations

- See [SECURITY.md](SECURITY.md) for reporting vulnerabilities (`rohiithsaravanakumar@gmail.com`).
- Ensure `backend/.env` remains untracked and `GEMINI_API_KEY` is never committed.
- CI and Dependabot are configured in [`.github/workflows/ci.yml`](.github/workflows/ci.yml) and [`.github/dependabot.yml`](.github/dependabot.yml).

---

## Attribution

- Teammate & commit author: **santhosh kumar** (`sant20062006@gmail.com`) — attribution preserved in full.
- Repository owner: **Rohith S.** (`rohith45637`).
