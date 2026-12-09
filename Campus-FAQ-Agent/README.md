<div align="center">

# 🎓 Campus FAQ Agent

*An AI-powered Campus FAQ Assistant built with Retrieval-Augmented Generation (RAG), hybrid search, and strict refusal behavior.*

[![Live Demo](https://img.shields.io/badge/Live%20Demo-Streamlit-FF4B4B?style=for-the-badge)](https://campus-faq-agents.streamlit.app/)
[![GitHub Portfolio](https://img.shields.io/badge/Portfolio-AI--Projects--Portfolio-181717?style=for-the-badge&logo=github)](https://github.com/dhanashreehingnekar28/AI-Projects-Portfolio)

![Python](https://img.shields.io/badge/Python-3.10+-3776AB?style=flat-square&logo=python&logoColor=white)
![Streamlit](https://img.shields.io/badge/Streamlit-FF4B4B?style=flat-square&logo=streamlit&logoColor=white)
![Google Gemini](https://img.shields.io/badge/Google%20Gemini-8E75B2?style=flat-square&logo=googlegemini&logoColor=white)
![Pytest](https://img.shields.io/badge/Pytest-0A9EDC?style=flat-square&logo=pytest&logoColor=white)

</div>

---

## 🌐 Live Deployment
- **Live App:** https://campus-faq-agents.streamlit.app/

## 🎥 Demonstration Video

https://github.com/dhanashreehingnekar28/AI-Projects-Portfolio/raw/main/Campus-FAQ-Agent/Campus_FAQ_Agent_Demo.mp4

---

## 🎯 Portfolio Evaluation & Requirements

### 1. Problem & Approach
- **Problem:** Students frequently struggle to find accurate answers across scattered department documents (attendance rules, examination schedules, library policies, and internship guidelines). Generic LLMs often hallucinate campus policies when queried without grounding.
- **Approach:** Built a Retrieval-Augmented Generation (RAG) assistant in **Python** and **Streamlit** that ingests approved **PDF, TXT, and Markdown** documents, chunks them into searchable sections, and retrieves evidence using **hybrid search**—combining **FastEmbed** semantic embeddings with **BM25** keyword retrieval—before optionally synthesizing a cited response with **Google Gemini**.

### 2. What Failed & How It Was Measured
- **What Failed:** Relying purely on semantic vector search missed exact policy codes, course numbers, and specific dates. Conversely, pure keyword search missed paraphrased student questions.
- **How It Was Measured:** Combined semantic and BM25 scores into a hybrid retriever and measured retrieval precision, citation accuracy, and refusal behavior across automated **Pytest** suites (`test_agent.py`, `test_retrieval.py`, `test_semantic.py`, `test_roles.py`, `test_security.py`, `test_store.py`) and [`evaluate.py`](./campus-faq-agent/evaluate.py).

### 3. Evidence of Checking
- **Structured Test Sets:** Evaluated against three separate CSV test datasets—[`tests/dev.csv`](./campus-faq-agent/tests/dev.csv), [`tests/fresh.csv`](./campus-faq-agent/tests/fresh.csv), and [`tests/heldout.csv`](./campus-faq-agent/tests/heldout.csv)—covering both answerable campus queries and out-of-scope questions.
- **Recorded Outcomes:** The evaluation suite records right and wrong answers, verifying that the agent returns source-supported answers for in-scope queries and strictly refuses (`"I don't know"`) when sufficient evidence is absent.

### 4. Responsible Use
- **Strict Grounding & Citations:** Every answer displays the exact source document name, section, and retrieved passage.
- **Refusal Behavior:** The agent is explicitly instructed to refuse rather than guess when department documents do not contain the answer.
- **Privacy:** No personal student data is sent in LLM prompts, and document management is protected behind an **Admin Dashboard** (`auth.py`).

---

# 🎓 Campus FAQ Agent

An AI-powered Campus FAQ Assistant built using Python, Streamlit, Retrieval-Augmented Generation (RAG), and optional Google Gemini integration.

The system answers student queries using approved department documents, provides source citations and refuses to answer when information is unavailable.

## 🚀 Features

- **AI-powered FAQ Chatbot:** Answers campus-related questions.
- **Document Retrieval:** Retrieves relevant information from uploaded documents.
- **Hybrid Search:** Combines semantic search and BM25 keyword retrieval.
- **Source Citations:** Displays document names, sections and relevant passages.
- **Refusal Behaviour:** Responds with "I don't know" when sufficient evidence is unavailable.
- **Admin Dashboard:** Secure document management interface.
- **Multiple File Formats:** Supports PDF, TXT and Markdown.
- **Evaluation:** Includes test datasets for checking retrieval and refusal behaviour.

## 🛠️ Tech Stack

| Technology | Purpose |
|---|---|
| Python | Backend development |
| Streamlit | User interface |
| FastEmbed | Semantic embeddings |
| BM25 | Keyword retrieval |
| PyPDF | PDF processing |
| Google Gemini | Optional AI integration |
| Pytest | Testing and evaluation |

## 🧠 How It Works

1. Administrator uploads department documents.
2. The system extracts and processes document content.
3. Documents are divided into searchable sections.
4. Students enter questions through the chatbot.
5. Hybrid retrieval identifies relevant passages.
6. The agent checks whether sufficient evidence exists.
7. It returns a source-supported answer or refuses to answer.

## Live Link :
https://campus-faq-agents.streamlit.app/

## 📂 Project Structure

```text
Campus-FAQ-Agent/
│
├── app.py
├── faq_agent.py
├── store.py
├── semantic.py
├── auth.py
├── ui.py
├── evaluate.py
│
├── views/
│   ├── admin.py
│   └── student.py
│
├── data/
│
├── tests/
│
├── docs/
│   ├── analysis.md
│   ├── project_writeup.md
│   ├── evaluation_report.md
│   ├── demo_script.md
│   └── portfolio_checklist.md
│
├── .streamlit/
├── requirements.txt
├── requirements-dev.txt
├── .gitignore
└── README.md
```

## ⚙️ Installation and Setup

### 1. Clone the repository

```bash
git clone https://github.com/YOUR_USERNAME/Campus-FAQ-Agent.git
cd Campus-FAQ-Agent
```

### 2. Create a virtual environment

```bash
python -m venv .venv
```

### 3. Activate the environment

Windows:

```bash
.venv\Scripts\activate
```

### 4. Install dependencies

```bash
pip install -r requirements.txt
pip install -r requirements-dev.txt
```

### 5. Configure environment variables

Create a `.env` file in the project root.

```env
GEMINI_API_KEY=your_actual_api_key
```

Keep `.env` private and never upload it to GitHub.

Gemini integration is optional. The application should support local retrieval-only functionality without an API key.

### 6. Configure administrator access

```bash
Copy-Item .streamlit/secrets.toml.example .streamlit/secrets.toml
python auth.py
```

Follow the instructions to generate and configure your admin password hash.

### 7. Run the application

```bash
streamlit run app.py
```

Open:

http://localhost:8501

## 🧪 Testing

Run the automated test suite:

```bash
python -m pytest -q
```

Run the evaluation:

```bash
python evaluate.py
```

The evaluation includes answerable questions, paraphrased questions and questions requiring refusal.

Refer to `docs/evaluation_report.md` for recorded results and limitations.

## 🔐 Responsible AI

- Answers are grounded in available documents.
- Sources are displayed for transparency.
- Unsupported questions trigger refusal.
- API credentials are protected.
- Personal information should not be uploaded.
- Important academic information requires human verification.

## ⚠️ Limitations

- Some paraphrased questions may not retrieve the correct information.
- Scanned PDFs are not supported because OCR is not implemented.
- The application currently supports English.
- Free hosting may not provide permanent document storage.
- Gemini integration requires an API key and appropriate configuration.

## 📊 Project Evaluation

The initial keyword-only version achieved 9/20 on a fresh paraphrased evaluation set. The improved version achieved 12/20, correctly refusing all eight unanswerable questions in that set.

These are development-stage results, not a final independent benchmark.




## 👩‍💻 Author

Developed as an AI Agent development project demonstrating document grounding, information retrieval, refusal behaviour and responsible AI.
