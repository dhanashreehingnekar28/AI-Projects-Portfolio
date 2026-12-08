<div align="center">

# 🚀 AI-Agent & Full-Stack Engineering Portfolio

**Dhanashree Hingnekar**  
*Information Technology Student · K J Somaiya Institute of Technology, Sion*

[![GitHub](https://img.shields.io/badge/GitHub-dhanashreehingnekar28-181717?style=for-the-badge&logo=github)](https://github.com/dhanashreehingnekar28)
[![LinkedIn](https://img.shields.io/badge/LinkedIn-Dhanashree%20Hingnekar-0A66C2?style=for-the-badge&logo=linkedin&logoColor=white)](https://www.linkedin.com/in/dhanashreehingnekar/)
[![Email](https://img.shields.io/badge/Email-hingnekar28%40gmail.com-EA4335?style=for-the-badge&logo=gmail&logoColor=white)](mailto:hingnekar28@gmail.com)

![Python](https://img.shields.io/badge/Python-3.10+-3776AB?style=flat-square&logo=python&logoColor=white)
![FastAPI](https://img.shields.io/badge/FastAPI-009688?style=flat-square&logo=fastapi&logoColor=white)
![React](https://img.shields.io/badge/React-20232A?style=flat-square&logo=react&logoColor=61DAFB)
![Streamlit](https://img.shields.io/badge/Streamlit-FF4B4B?style=flat-square&logo=streamlit&logoColor=white)
![Google Gemini](https://img.shields.io/badge/Google%20Gemini-8E75B2?style=flat-square&logo=googlegemini&logoColor=white)

</div>

---

## 👋 About Me

I am an Information Technology student passionate about building **practical, evaluated, and responsible AI-agent systems** and full-stack web applications. Rather than stopping at prototypes, I focus on end-to-end engineering: grounding LLM outputs in verified sources, designing structured evaluation datasets, implementing deterministic fallbacks, and enforcing **human-in-the-loop (HITL)** approval workflows.

---

## 📋 Portfolio Overview

| Exercise | Project | What It Proves | Live Demo |
| :--- | :--- | :--- | :--- |
| **Campus FAQ Agent** | [`Campus-FAQ-Agent`](./Campus-FAQ-Agent) | Grounding, hybrid retrieval & strict refusal behavior | [🌐 Live App](https://campus-faq-agents.streamlit.app/) |
| **Review Summarizer** | [`Review_Summarizer`](./Review_Summarizer) | Prompt design, evaluation & human-in-the-loop approval | [🌐 Live App](https://review-summarizer-h7kb.vercel.app/) |
| **Research Brief Generator** | [`ResearchLens`](./ResearchLens) | Source discipline, multi-agent workflow & fact-checking | [🌐 Live App](https://frontend-drab-nu-24.vercel.app/) |
| **Workflow Automation** | [`FlowPilot-AI`](./FlowPilot-AI) | Tool use, structured output, anomaly detection & error handling | [🌐 Live App](https://flow-pilot-q2c73v20w-hingnekar28-4708.vercel.app/) |

---

## 1. 🎓 Campus FAQ Agent
> **Grounding, hybrid retrieval, and strict refusal behavior.**

- **Repository:** [`./Campus-FAQ-Agent`](./Campus-FAQ-Agent)
- **Live Demo:** [campus-faq-agents.streamlit.app](https://campus-faq-agents.streamlit.app/)
- **Tech Stack:** Python, Streamlit, FastEmbed, BM25, PyPDF, Google Gemini, Pytest

- **Problem & Approach:** Students struggle to find accurate answers across scattered department documents, while generic LLMs hallucinate policies. Built a Retrieval-Augmented Generation (RAG) assistant with hybrid search (semantic embeddings + BM25 keyword retrieval) over approved PDF, TXT, and Markdown documents.
- **What Failed & How It Was Measured:** Pure semantic search missed exact policy codes and dates; adding BM25 hybrid retrieval fixed keyword recall. Measured using automated pytest suites and evaluation datasets.
- **Evidence of Checking:** Tested against structured question sets ([`tests/dev.csv`](./Campus-FAQ-Agent/campus-faq-agent/tests/dev.csv), [`tests/fresh.csv`](./Campus-FAQ-Agent/campus-faq-agent/tests/fresh.csv), [`tests/heldout.csv`](./Campus-FAQ-Agent/campus-faq-agent/tests/heldout.csv)) and [`evaluate.py`](./Campus-FAQ-Agent/campus-faq-agent/evaluate.py) to verify retrieval accuracy and refusal behavior (`"I don't know"` when evidence is missing).
- **Responsible Use:** Answers are strictly grounded in uploaded department documents with source citations; no personal student data is sent in prompts.

---

## 2. 💬 Guestbook – AI Review Summarizer
> **Prompt design, evaluation, and human-in-the-loop approval.**

- **Repository:** [`./Review_Summarizer`](./Review_Summarizer)
- **Live Demo:** [review-summarizer-h7kb.vercel.app](https://review-summarizer-h7kb.vercel.app/)
- **Tech Stack:** React.js, Vite, Tailwind CSS, FastAPI, Pandas, Google Gemini API, SQLite

- **Problem & Approach:** Hospitality teams spend hours manually reading guest reviews, spotting recurring themes, and drafting polite responses. Built a full-stack platform that ingests CSV/Excel reviews, runs sentiment & theme analysis, generates executive summaries, and drafts guest replies.
- **What Failed & How It Was Measured:** LLM outputs can vary or fail when API keys/quotas are unavailable; implemented a deterministic **Fallback Mode** and structured JSON validation. Measured via [`evaluation_dataset.json`](./Review_Summarizer/backend/data/evaluation_dataset.json) and [`verify_e2e.py`](./Review_Summarizer/backend/verify_e2e.py).
- **Evidence of Checking:** Evaluated on 100 sample reviews ([`sample_reviews_100.csv`](./Review_Summarizer/backend/data/sample_reviews_100.csv)) and end-to-end verification scripts.
- **Responsible Use:** Includes a mandatory **Human-in-the-Loop Approval Centre**—no AI-drafted response is published without human review, and multi-business isolation protects tenant data.

---

## 3. 🔍 ResearchLens – AI Research & Brief Generator
> **Source discipline, multi-agent workflow, and fact-checking.**

- **Repository:** [`./ResearchLens`](./ResearchLens)
- **Live Demo:** [frontend-drab-nu-24.vercel.app](https://frontend-drab-nu-24.vercel.app/)
- **Tech Stack:** React, TypeScript, Python, FastAPI, SQLite, Google Gemini, Tavily

- **Problem & Approach:** Market research requires gathering data from multiple sources, verifying statistics, and avoiding unsupported claims. Built a multi-agent web application with specialized stages: Planning, Web Research, Information Extraction, Fact Verification, Market Analysis, and Report Generation with PDF export.
- **What Failed & How It Was Measured:** Single-pass summarization produced unverified numbers; splitting into a dedicated **Fact Verification** stage caught conflicting or unsupported claims.
- **Evidence of Checking:** Evaluated against a 20–30 question research test set checking source relevance, numerical accuracy, and conflict detection.
- **Responsible Use:** Every figure is linked to a cited source, unsupported claims are flagged, and a **human review & approval step** is required before finalizing any brief.

---

## 4. ⚙️ FlowPilot AI – Spreadsheet Workflow Assistant
> **Tool use, structured output, anomaly detection, and error handling.**

- **Repository:** [`./FlowPilot-AI`](./FlowPilot-AI)
- **Live Demo:** [flow-pilot-q2c73v20w-hingnekar28-4708.vercel.app](https://flow-pilot-q2c73v20w-hingnekar28-4708.vercel.app/)
- **Tech Stack:** React.js, Vite, Tailwind CSS, Python, FastAPI, Scikit-learn (`IsolationForest`), Pandas, OpenPyXL, ReportLab, SQLite

- **Problem & Approach:** Operational teams rely on manual Excel/CSV checks that miss anomalies, duplicate IDs, and formatting errors. Built a 6-stage Python agent pipeline (`SpreadsheetReaderAgent` → `DataValidationAgent` → `ExceptionDetectionAgent` → `IntelligentAnalysisAgent` → `StatusNoteGenerationAgent` → `ReportGenerationAgent`) with a React + FastAPI dashboard.
- **What Failed & How It Was Measured:** Executing untrusted spreadsheet formulas/macros poses security risks; disabled formula execution and enforced strict Pydantic schema validation.
- **Evidence of Checking:** Verified with [`test_flowpilot.py`](./FlowPilot-AI/backend/tests/test_flowpilot.py) covering validation rules, anomaly detection, and report generation.
- **Responsible Use:** Role-Based Access Control (`ADMIN`, `OPERATOR`, `REVIEWER`), full audit logging, and a **Human Approval Center** before any report is approved.

---

## 📬 Connect

- **GitHub:** [@dhanashreehingnekar28](https://github.com/dhanashreehingnekar28)
- **LinkedIn:** [linkedin.com/in/dhanashreehingnekar](https://www.linkedin.com/in/dhanashreehingnekar/)
- **Email:** [hingnekar28@gmail.com](mailto:hingnekar28@gmail.com)
