<div align="center">

# ðŸŽ“ Campus FAQ Agent

*An AI-powered Campus FAQ Assistant built with Retrieval-Augmented Generation (RAG), hybrid search, and strict refusal behavior.*

[![Live Demo](https://img.shields.io/badge/Live%20Demo-Streamlit-FF4B4B?style=for-the-badge&logo=streamlit&logoColor=white)](https://campus-faq-agents.streamlit.app/)
[![GitHub Portfolio](https://img.shields.io/badge/Portfolio-AI--Projects--Portfolio-181717?style=for-the-badge&logo=github)](https://github.com/dhanashreehingnekar28/AI-Projects-Portfolio)

![Python](https://img.shields.io/badge/Python-3.10+-3776AB?style=flat-square&logo=python&logoColor=white)
![Streamlit](https://img.shields.io/badge/Streamlit-FF4B4B?style=flat-square&logo=streamlit&logoColor=white)
![Google Gemini](https://img.shields.io/badge/Google%20Gemini-8E75B2?style=flat-square&logo=googlegemini&logoColor=white)
![Pytest](https://img.shields.io/badge/Pytest-0A9EDC?style=flat-square&logo=pytest&logoColor=white)

</div>

---

## ðŸŽ¯ Problem & Approach

- **Problem:** Students struggle to find accurate answers across scattered department documents, while generic LLMs hallucinate policies.
- **Approach:** Built a RAG assistant using **Python, Streamlit, FastEmbed, BM25, PyPDF, and Google Gemini** with hybrid search (semantic embeddings + BM25 keyword retrieval) over approved PDF, TXT, and Markdown documents.

## ðŸ§ª What Failed & How It Was Measured

- **What Failed:** Pure semantic search missed exact policy codes, dates, and form numbers; adding **BM25 hybrid retrieval** fixed keyword recall.
- **Evidence of Checking:** Verified against structured evaluation sets ([`tests/dev.csv`](./campus-faq-agent/tests/dev.csv), [`tests/fresh.csv`](./campus-faq-agent/tests/fresh.csv), [`tests/heldout.csv`](./campus-faq-agent/tests/heldout.csv)) and [`evaluate.py`](./campus-faq-agent/evaluate.py) to measure retrieval accuracy and refusal behavior (`"I don't know"` when evidence is missing).

## ðŸ›¡ï¸ Responsible Use

- Answers are strictly grounded in uploaded department documents with **source citations** (document name, section, and passage).
- **Refusal behavior** prevents guessing when evidence is unavailable.
- No personal student data is sent in prompts.

---

## ðŸ“¬ Connect

- **GitHub:** [@dhanashreehingnekar28](https://github.com/dhanashreehingnekar28)
- **LinkedIn:** [linkedin.com/in/dhanashreehingnekar](https://www.linkedin.com/in/dhanashreehingnekar/)
- **Email:** [hingnekar28@gmail.com](mailto:hingnekar28@gmail.com)


## 🎥 Demonstration Video

- **[▶ Watch Demo Video](./Campus_FAQ_Agent_Demo.mp4)**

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

 
