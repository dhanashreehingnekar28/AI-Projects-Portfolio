# 🚀 AI-Agent Engineering Portfolio

![Python](https://img.shields.io/badge/Python-3.10+-3776AB?style=for-the-badge&logo=python&logoColor=white)
![FastAPI](https://img.shields.io/badge/FastAPI-009688?style=for-the-badge&logo=fastapi&logoColor=white)
![React](https://img.shields.io/badge/React-20232A?style=for-the-badge&logo=react&logoColor=61DAFB)
![Streamlit](https://img.shields.io/badge/Streamlit-FF4B4B?style=for-the-badge&logo=streamlit&logoColor=white)
![Google Gemini](https://img.shields.io/badge/Google%20Gemini-8E75B2?style=for-the-badge&logo=googlegemini&logoColor=white)

> **Building practical, evaluated, and responsible AI-agent systems.**  
> This portfolio brings together four end-to-end AI-agent projects—each designed to solve a real problem, tested against structured evaluation sets, and built with strict source discipline and human-in-the-loop (HITL) safeguards.

---

## 📋 Portfolio Overview

| Exercise | Project | What It Proves | Demo |
| :--- | :--- | :--- | :--- |
| **Campus FAQ Agent** | [Campus-FAQ-Agent](./Campus-FAQ-Agent) | Grounding, hybrid retrieval & strict refusal behavior | [🎥 2-Min Demo](#1-campus-faq-agent) |
| **Review Summarizer** | [Review_Summarizer](./Review_Summarizer) | Prompt design, evaluation & human-in-the-loop approval | [🎥 2-Min Demo](#2-guestbook--ai-review-summarizer) |
| **Research Brief Generator** | [ResearchLens](./ResearchLens) | Source discipline, multi-agent workflow & fact-checking | [🎥 2-Min Demo](#3-researchlens--ai-research--brief-generator) |
| **Workflow Automation** | [FlowPilot-AI](./FlowPilot-AI) | Tool use, structured output, anomaly detection & error handling | [🎥 2-Min Demo](#4-flowpilot-ai--spreadsheet-workflow-assistant) |

---

## 1. Campus FAQ Agent
📂 **Folder:** [`./Campus-FAQ-Agent`](./Campus-FAQ-Agent)  
🌐 **Live Demo:** [campus-faq-agents.streamlit.app](https://campus-faq-agents.streamlit.app/)  
🎥 **2-Minute Walkthrough:** *[Add Loom / YouTube Demo Link Here]*

- **Problem:** Students struggle to find accurate answers across scattered department documents, while generic LLMs hallucinate policies.
- **Approach:** Built a Retrieval-Augmented Generation (RAG) assistant using **Python, Streamlit, FastEmbed, BM25, and Google Gemini** with hybrid search (semantic + keyword) over approved PDF, TXT, and Markdown documents.
- **What Failed & How It Was Measured:** Pure semantic search missed exact policy codes and dates; adding BM25 hybrid retrieval fixed keyword recall. Measured using automated pytest suites and evaluation datasets.
- **Evidence of Checking:** Tested against structured question sets ([`tests/dev.csv`](./Campus-FAQ-Agent/campus-faq-agent/tests/dev.csv), [`tests/fresh.csv`](./Campus-FAQ-Agent/campus-faq-agent/tests/fresh.csv), [`tests/heldout.csv`](./Campus-FAQ-Agent/campus-faq-agent/tests/heldout.csv)) and [`evaluate.py`](./Campus-FAQ-Agent/campus-faq-agent/evaluate.py) to verify retrieval accuracy and refusal behavior (`"I don't know"` when evidence is missing).
- **Responsible Use:** Answers are strictly grounded in uploaded department documents with source citations; no personal student data is sent in prompts.

---

## 2. Guestbook – AI Review Summarizer
📂 **Folder:** [`./Review_Summarizer`](./Review_Summarizer)  
🎥 **2-Minute Walkthrough:** *[Add Loom / YouTube Demo Link Here]*

- **Problem:** Hospitality teams spend hours manually reading guest reviews, spotting recurring themes, and drafting polite, consistent responses.
- **Approach:** Built a full-stack platform (**React, Vite, Tailwind CSS, FastAPI, Pandas, Google Gemini, SQLite**) that ingests CSV/Excel reviews, runs sentiment & theme analysis, generates executive summaries, and drafts guest replies.
- **What Failed & How It Was Measured:** LLM outputs can vary or fail when API keys/quotas are unavailable; implemented a deterministic **Fallback Mode** and structured JSON validation. Measured via [`evaluation_dataset.json`](./Review_Summarizer/backend/data/evaluation_dataset.json) and [`verify_e2e.py`](./Review_Summarizer/backend/verify_e2e.py).
- **Evidence of Checking:** Evaluated on 100 sample reviews ([`sample_reviews_100.csv`](./Review_Summarizer/backend/data/sample_reviews_100.csv)) and end-to-end verification scripts.
- **Responsible Use:** Includes a mandatory **Human-in-the-Loop Approval Centre**—no AI-drafted response is published without human review, and multi-business isolation protects tenant data.

---

## 3. ResearchLens – AI Research & Brief Generator
📂 **Folder:** [`./ResearchLens`](./ResearchLens)  
🌐 **Live Demo:** [frontend-drab-nu-24.vercel.app](https://frontend-drab-nu-24.vercel.app/)  
🎥 **2-Minute Walkthrough:** *[Add Loom / YouTube Demo Link Here]*

- **Problem:** Market research requires gathering data from multiple sources, verifying statistics, and avoiding unsupported claims.
- **Approach:** Built a multi-agent web application (**React, TypeScript, FastAPI, SQLite, Google Gemini, Tavily**) with specialized stages: Planning, Web Research, Information Extraction, Fact Verification, Market Analysis, and Report Generation with PDF export.
- **What Failed & How It Was Measured:** Single-pass summarization produced unverified numbers; splitting into a dedicated **Fact Verification** stage caught conflicting or unsupported claims.
- **Evidence of Checking:** Evaluated against a 20–30 question research test set checking source relevance, numerical accuracy, and conflict detection.
- **Responsible Use:** Every figure is linked to a cited source, unsupported claims are flagged, and a **human review & approval step** is required before finalizing any brief.

---

## 4. FlowPilot AI – Spreadsheet Workflow Assistant
📂 **Folder:** [`./FlowPilot-AI`](./FlowPilot-AI)  
🎥 **2-Minute Walkthrough:** *[Add Loom / YouTube Demo Link Here]*

- **Problem:** Operational teams rely on manual Excel/CSV checks that miss anomalies, duplicate IDs, and formatting errors.
- **Approach:** Built a 6-stage Python agent pipeline (`SpreadsheetReaderAgent` → `DataValidationAgent` → `ExceptionDetectionAgent` → `IntelligentAnalysisAgent` with Scikit-learn `IsolationForest` → `StatusNoteGenerationAgent` → `ReportGenerationAgent`) with a **React + FastAPI** dashboard.
- **What Failed & How It Was Measured:** Executing untrusted spreadsheet formulas/macros poses security risks; disabled formula execution and enforced strict Pydantic schema validation.
- **Evidence of Checking:** Verified with [`test_flowpilot.py`](./FlowPilot-AI/backend/tests/test_flowpilot.py) covering validation rules, anomaly detection, and report generation.
- **Responsible Use:** Role-Based Access Control (`ADMIN`, `OPERATOR`, `REVIEWER`), full audit logging, and a **Human Approval Center** before any report is approved.

---

## 📬 Connect
- **GitHub:** [@dhanashreehingnekar28](https://github.com/dhanashreehingnekar28)
- **Email:** [hingnekar28@gmail.com](mailto:hingnekar28@gmail.com)
