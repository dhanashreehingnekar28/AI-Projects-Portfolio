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
- **Problem:** Hospitality businesses (hotels & restaurants) receive hundreds of guest reviews and spend hours manually categorizing feedback, identifying recurring issues, and drafting polite, on-brand responses.
- **Approach:** Built **Guestbook**, a full-stack **React + Vite + Tailwind CSS + FastAPI + SQLite** platform that ingests CSV/Excel reviews, runs **Google Gemini** sentiment & theme analysis, generates executive summaries, and drafts tailored guest responses.

### 2. What Failed & How It Was Measured
- **What Failed:** External LLM APIs can hit rate limits, quota errors, or return malformed JSON, which would break the dashboard.
- **How It Was Measured:** Implemented a clearly labelled deterministic **Fallback Mode** when `GEMINI_API_KEY` is unavailable or fails, along with strict Pydantic response validation and end-to-end verification scripts.

### 3. Evidence of Checking
- **100-Review Dataset & E2E Scripts:** Tested on 100 sample hospitality reviews ([`backend/data/sample_reviews_100.csv`](./backend/data/sample_reviews_100.csv)), evaluated against [`backend/data/evaluation_dataset.json`](./backend/data/evaluation_dataset.json), and verified with [`verify_e2e.py`](./backend/verify_e2e.py), [`verify_guestbook.py`](./backend/verify_guestbook.py), and [`verify_synthetic.py`](./backend/verify_synthetic.py).

### 4. Responsible Use
- **Human-in-the-Loop Approval Centre:** No AI-drafted guest response is ever published automatically—every draft enters the Approval Centre for human review and editing.
- **Data Isolation:** Enforces multi-business isolation and role-based JWT authentication (`bcrypt` password hashing).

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
