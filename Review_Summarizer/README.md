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

## 🎯 Problem & Approach

- **Problem:** Hospitality teams spend hours manually reading guest reviews, spotting recurring themes, and drafting polite, consistent responses.
- **Approach:** Built a full-stack platform (**React, Vite, Tailwind CSS, FastAPI, Pandas, Google Gemini, SQLite**) that ingests CSV/Excel reviews, runs sentiment & theme analysis, generates executive summaries, and drafts guest replies.

## 🧪 What Failed & How It Was Measured

- **What Failed:** LLM outputs can vary or fail when API keys/quotas are unavailable; implemented a deterministic **Fallback Mode** and structured JSON validation.
- **Evidence of Checking:** Evaluated on 100 sample reviews ([`sample_reviews_100.csv`](./backend/data/sample_reviews_100.csv)), [`evaluation_dataset.json`](./backend/data/evaluation_dataset.json), and [`verify_e2e.py`](./backend/verify_e2e.py).

## 🛡️ Responsible Use

- Mandatory **Human-in-the-Loop Approval Centre**—no AI-drafted response is published without human review.
- Multi-business isolation and role-based access control protect tenant data.

---

## 📬 Connect

- **GitHub:** [@dhanashreehingnekar28](https://github.com/dhanashreehingnekar28)
- **LinkedIn:** [linkedin.com/in/dhanashreehingnekar](https://www.linkedin.com/in/dhanashreehingnekar/)
- **Email:** [hingnekar28@gmail.com](mailto:hingnekar28@gmail.com)
