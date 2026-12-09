<div align="center">

# 💬 Guestbook – AI Review Summarizer

*A full-stack AI-powered guest feedback management and response platform for hospitality businesses.*

[![Live Demo](https://img.shields.io/badge/Live%20Demo-Vercel-000000?style=for-the-badge)](https://review-summarizer-h7kb.vercel.app/)
[![GitHub Portfolio](https://img.shields.io/badge/Portfolio-AI--Projects--Portfolio-181717?style=for-the-badge&logo=github)](https://github.com/dhanashreehingnekar28/AI-Projects-Portfolio)

![React](https://img.shields.io/badge/React-20232A?style=flat-square&logo=react&logoColor=61DAFB)
![FastAPI](https://img.shields.io/badge/FastAPI-009688?style=flat-square&logo=fastapi&logoColor=white)
![Google Gemini](https://img.shields.io/badge/Google%20Gemini-8E75B2?style=flat-square&logo=googlegemini&logoColor=white)
![SQLite](https://img.shields.io/badge/SQLite-003B57?style=flat-square&logo=sqlite&logoColor=white)

</div>

---

## 🌐 Live Deployment
- **Live App:** https://review-summarizer-h7kb.vercel.app/

## 🎥 Demonstration Video

https://github.com/dhanashreehingnekar28/AI-Projects-Portfolio/raw/main/Review_Summarizer/Guestbook-Demo.mp4

---

## 🎯 Portfolio Evaluation & Requirements

### 1. Problem & Approach
- **Problem:** Hospitality businesses (hotels & restaurants) receive hundreds of guest reviews across channels and spend hours manually reading feedback, grouping recurring complaints/praise into themes, and drafting polite, on-brand replies.
- **Approach:** Built **Guestbook**, a full-stack **React + Vite + Tailwind CSS + Recharts + FastAPI + SQLite** platform with dedicated backend services (`upload_service.py`, `sentiment_service.py`, `theme_service.py`, `summary_service.py`, `response_service.py`, `approval_service.py`). It ingests CSV/Excel review batches, runs **Google Gemini** (`google-genai`) sentiment & theme analysis, produces executive summaries, and drafts tailored guest responses.

### 2. What Failed & How It Was Measured
- **What Failed:** External LLM APIs can hit rate limits, quota errors, or return malformed JSON, which would break sentiment/theme charts and response drafting. Additionally, unvalidated CSV uploads with missing columns or mixed encodings caused ingestion failures.
- **How It Was Measured:** Implemented a clearly labelled deterministic **Fallback Mode** when `GEMINI_API_KEY` is unavailable or fails, enforced strict **Pydantic** response schemas, and validated ingestion/analysis end-to-end against real and synthetic hospitality datasets.

### 3. Evidence of Checking
- **100-Review Dataset & Evaluation Suite:** Tested on 100 sample hospitality reviews ([`backend/data/sample_reviews_100.csv`](./backend/data/sample_reviews_100.csv)) and benchmarked against [`backend/data/evaluation_dataset.json`](./backend/data/evaluation_dataset.json) via the `/api/evaluation` router.
- **End-to-End Verification Scripts:** Verified full workflows (auth, business creation, CSV upload, sentiment/theme analysis, summary generation, and approval) using [`verify_e2e.py`](./backend/verify_e2e.py), [`verify_guestbook.py`](./backend/verify_guestbook.py), and [`verify_synthetic.py`](./backend/verify_synthetic.py).

### 4. Responsible Use
- **Human-in-the-Loop Approval Centre:** No AI-drafted guest response is ever published automatically—every draft enters the **Approval Centre** (`ApprovalCentre.jsx`) where a human reviewer must inspect, edit, and approve or reject it.
- **Multi-Business Isolation & Auth:** Enforces strict multi-business data isolation, role-based access control, and JWT authentication with `bcrypt` password hashing.

---

# Guestbook – Guest Feedback Management

> *"Understand every guest's experience."*

**Guestbook** is a full-stack AI-powered guest feedback management and response platform for hospitality businesses (hotels & restaurants). It provides role-based authentication, multi-business isolation, CSV/Excel review ingestion, AI sentiment & theme analysis, executive summaries, and a mandatory **Human-in-the-Loop Approval Centre**.

## Technology Stack
- **Frontend:** React.js, Vite, Tailwind CSS, Recharts, Lucide React
- **Backend:** Python, FastAPI, Pandas, Pydantic, PyJWT, bcrypt
- **AI Layer:** Google Gemini API (`google-genai`) with a clearly labelled **Fallback Mode** when `GEMINI_API_KEY` is not configured
- **Database:** SQLite (`reviewsense.db`)

## Quick Start

### 1. Backend Setup
```powershell
cd backend
python -m venv .venv
.\.venv\Scripts\python.exe -m pip install -r requirements.txt
copy .env.example .env
# Optional: add GEMINI_API_KEY, JWT_SECRET_KEY, INITIAL_ADMIN_EMAIL, INITIAL_ADMIN_PASSWORD
.\.venv\Scripts\python.exe -m uvicorn app.main:app --host 127.0.0.1 --port 8000
```

### 2. Frontend Setup
```powershell
cd frontend
npm install
npm run dev
```
Open `http://localhost:5173` in your browser. On first launch, complete the **Initial Admin Setup** screen.
