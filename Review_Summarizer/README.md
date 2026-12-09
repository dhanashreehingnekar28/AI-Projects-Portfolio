<div align="center">

# 💬 Guestbook – AI Review Summarizer

*A full-stack AI-powered guest feedback management and response platform for hospitality businesses.*

[![Live Demo](https://img.shields.io/badge/Live%20Demo-Vercel-000000?style=for-the-badge&logo=vercel&logoColor=white)](https://review-summarizer-h7kb.vercel.app/)
[![GitHub Portfolio](https://img.shields.io/badge/Portfolio-AI--Projects--Portfolio-181717?style=for-the-badge&logo=github)](https://github.com/dhanashreehingnekar28/AI-Projects-Portfolio)

![React](https://img.shields.io/badge/React-20232A?style=flat-square&logo=react&logoColor=61DAFB)
![FastAPI](https://img.shields.io/badge/FastAPI-009688?style=flat-square&logo=fastapi&logoColor=white)
![Google Gemini](https://img.shields.io/badge/Google%20Gemini-8E75B2?style=flat-square&logo=googlegemini&logoColor=white)
![SQLite](https://img.shields.io/badge/SQLite-003B57?style=flat-square&logo=sqlite&logoColor=white)

</div>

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
