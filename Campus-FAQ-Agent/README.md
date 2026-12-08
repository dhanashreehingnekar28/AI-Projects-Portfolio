<div align="center">

# 🎓 Campus FAQ Agent

*An AI-powered Campus FAQ Assistant built with Retrieval-Augmented Generation (RAG), hybrid search, and strict refusal behavior.*

[![Live Demo](https://img.shields.io/badge/Live%20Demo-Streamlit-FF4B4B?style=for-the-badge&logo=streamlit&logoColor=white)](https://campus-faq-agents.streamlit.app/)
[![GitHub Portfolio](https://img.shields.io/badge/Portfolio-AI--Projects--Portfolio-181717?style=for-the-badge&logo=github)](https://github.com/dhanashreehingnekar28/AI-Projects-Portfolio)

![Python](https://img.shields.io/badge/Python-3.10+-3776AB?style=flat-square&logo=python&logoColor=white)
![Streamlit](https://img.shields.io/badge/Streamlit-FF4B4B?style=flat-square&logo=streamlit&logoColor=white)
![Google Gemini](https://img.shields.io/badge/Google%20Gemini-8E75B2?style=flat-square&logo=googlegemini&logoColor=white)
![Pytest](https://img.shields.io/badge/Pytest-0A9EDC?style=flat-square&logo=pytest&logoColor=white)

</div>

---

## 🎯 Problem & Approach

- **Problem:** Students struggle to find accurate answers across scattered department documents, while generic LLMs hallucinate policies.
- **Approach:** Built a RAG assistant using **Python, Streamlit, FastEmbed, BM25, PyPDF, and Google Gemini** with hybrid search (semantic embeddings + BM25 keyword retrieval) over approved PDF, TXT, and Markdown documents.

## 🧪 What Failed & How It Was Measured

- **What Failed:** Pure semantic search missed exact policy codes, dates, and form numbers; adding **BM25 hybrid retrieval** fixed keyword recall.
- **Evidence of Checking:** Verified against structured evaluation sets ([`tests/dev.csv`](./campus-faq-agent/tests/dev.csv), [`tests/fresh.csv`](./campus-faq-agent/tests/fresh.csv), [`tests/heldout.csv`](./campus-faq-agent/tests/heldout.csv)) and [`evaluate.py`](./campus-faq-agent/evaluate.py) to measure retrieval accuracy and refusal behavior (`"I don't know"` when evidence is missing).

## 🛡️ Responsible Use

- Answers are strictly grounded in uploaded department documents with **source citations** (document name, section, and passage).
- **Refusal behavior** prevents guessing when evidence is unavailable.
- No personal student data is sent in prompts.

---

## 📬 Connect

- **GitHub:** [@dhanashreehingnekar28](https://github.com/dhanashreehingnekar28)
- **LinkedIn:** [linkedin.com/in/dhanashreehingnekar](https://www.linkedin.com/in/dhanashreehingnekar/)
- **Email:** [hingnekar28@gmail.com](mailto:hingnekar28@gmail.com)
