<div align="center">

# ⚙️ FlowPilot AI – Spreadsheet Workflow Assistant

*A full-stack AI workflow automation platform for validating, analyzing, and reporting on operational spreadsheets.*

[![Live Demo](https://img.shields.io/badge/Live%20Demo-Vercel-000000?style=for-the-badge)](https://flow-pilot-q2c73v20w-hingnekar28-4708.vercel.app/)
[![GitHub Portfolio](https://img.shields.io/badge/Portfolio-AI--Projects--Portfolio-181717?style=for-the-badge&logo=github)](https://github.com/dhanashreehingnekar28/AI-Projects-Portfolio)

![React](https://img.shields.io/badge/React-20232A?style=flat-square&logo=react&logoColor=61DAFB)
![FastAPI](https://img.shields.io/badge/FastAPI-009688?style=flat-square&logo=fastapi&logoColor=white)
![Scikit-Learn](https://img.shields.io/badge/Scikit--Learn-F7931E?style=flat-square&logo=scikitlearn&logoColor=white)
![SQLite](https://img.shields.io/badge/SQLite-003B57?style=flat-square&logo=sqlite&logoColor=white)

</div>

---

## 🌐 Live Deployment
- **Live App:** https://flow-pilot-q2c73v20w-hingnekar28-4708.vercel.app/

## 🎥 Demonstration Video

https://github.com/dhanashreehingnekar28/AI-Projects-Portfolio/raw/main/FlowPilot-AI/FlowPilot-AI-Demo.mp4

---

## 🎯 Portfolio Evaluation & Requirements

### 1. Problem & Approach
- **Problem:** Operational teams rely on manual Excel (`.xlsx`) and CSV (`.csv`) checks that are slow, error-prone, and frequently miss duplicate identifiers, out-of-range values, and subtle numeric anomalies.
- **Approach:** Built a full-stack **React + FastAPI** workflow automation platform powered by a **6-stage Python agent pipeline** (`AgentOrchestrator` in `backend/app/agents/orchestrator.py`):
  1. `SpreadsheetReaderAgent` (safe parsing & schema detection)
  2. `DataValidationAgent` (deterministic rule-based checks)
  3. `ExceptionDetectionAgent` (severity classification)
  4. `IntelligentAnalysisAgent` (Scikit-learn `IsolationForest` anomaly detection)
  5. `StatusNoteGenerationAgent` (deterministic status note generation)
  6. `ReportGenerationAgent` (4-sheet Processed Excel, Exceptions Excel, Summary PDF, and Detailed PDF)

### 2. What Failed & How It Was Measured
- **What Failed:** Executing untrusted spreadsheet formulas or macros poses security risks, and unvalidated inputs caused downstream pipeline crashes.
- **How It Was Measured:** Disabled formula/macro execution at ingestion, enforced strict **Pydantic** schema validation, and tracked job state transitions (`Uploaded` → `Processing` → `Validation Completed` → `Analysis Completed` → `Pending Approval` → `Approved` / `Rejected`) in SQLite via SQLAlchemy.

### 3. Evidence of Checking
- **Automated Test Suite:** Verified with [`backend/tests/test_flowpilot.py`](./backend/tests/test_flowpilot.py) covering spreadsheet ingestion, validation rules (missing values, duplicate IDs, invalid dates/numbers), `IsolationForest` anomaly detection, and Excel/PDF report generation.

### 4. Responsible Use
- **Role-Based Access Control (RBAC):** Enforces `ADMIN`, `OPERATOR`, and `REVIEWER` roles at the FastAPI backend using JWT authentication and bcrypt password hashing.
- **Human-in-the-Loop Approval:** Reports enter `Pending Approval` and cannot be finalized until a `REVIEWER` or `ADMIN` explicitly approves or rejects them with a reason, backed by full audit logging.

---

# FlowPilot AI – Intelligent Spreadsheet Workflow Assistant

FlowPilot AI is a full-stack, AI-powered workflow automation web application for validating, analyzing, and reporting on operational Excel (`.xlsx`) and CSV (`.csv`) spreadsheets. It combines deterministic rule-based data validation, optional Scikit-learn Isolation Forest anomaly detection, automated status note generation, downloadable Excel/PDF reporting, and a mandatory human-in-the-loop approval workflow.

---

## Features

- **Role-Based Access Control (RBAC)**: `ADMIN`, `OPERATOR`, and `REVIEWER` roles enforced at the FastAPI backend with JWT authentication and bcrypt password hashing.
- **Spreadsheet Upload & Explorer**: Drag-and-drop `.xlsx` and `.csv` upload, multi-sheet Excel support, automatic column type detection, missing/duplicate summaries, and 20-row preview. Macros and formulas are never executed.
- **Data Validation Engine**: Detects missing values, duplicate rows, duplicate identifiers, invalid numeric values, invalid dates, unexpected text values, out-of-range values, empty rows/columns, and configurable business rules.
- **6-Stage Python Agent Pipeline**:
  1. `SpreadsheetReaderAgent`
  2. `DataValidationAgent`
  3. `ExceptionDetectionAgent`
  4. `IntelligentAnalysisAgent` (optional Scikit-learn Isolation Forest)
  5. `StatusNoteGenerationAgent` (offline deterministic template-based)
  6. `ReportGenerationAgent` (Excel & PDF)
- **Exception Center**: Filterable, searchable exception table with severity badges and review tracking.
- **Human Approval Center**: Reports enter `Pending Approval` and require a `REVIEWER` or `ADMIN` to edit/approve or reject with a reason.
- **Reports**: Downloadable Processed Excel (4 sheets), Exceptions Excel, Summary PDF, and Detailed PDF.

---

## Architecture

The AI agent system is implemented as **6 modular Python agent classes** coordinated by a central `AgentOrchestrator` (`backend/app/agents/orchestrator.py`). Each stage executes sequentially, persists structured results to SQLite via SQLAlchemy, and updates job states (`Uploaded` → `Processing` → `Validation Completed` → `Analysis Completed` → `Pending Approval` → `Approved` / `Rejected` or `Failed`).

---

## Technology Stack

- **Frontend**: React.js, Vite, Tailwind CSS, React Router, Recharts, Axios, Lucide React
- **Backend**: Python, FastAPI, Uvicorn, Pandas, NumPy, OpenPyXL, Pydantic, ReportLab
- **ML**: Scikit-learn (`IsolationForest`, `StandardScaler`, `SimpleImputer`)
- **Database**: SQLite + SQLAlchemy ORM

---

## Demo Login Credentials

| Role | Username | Password | Capabilities |
| :--- | :--- | :--- | :--- |
| **ADMIN** | `admin` | `admin123` | Manage rules/users, upload, run agent, approve/reject |
| **OPERATOR** | `operator` | `operator123` | Upload spreadsheets, preview data, run AI agent |
| **REVIEWER** | `reviewer` | `reviewer123` | Review exceptions, edit status notes, approve/reject |

---

## Installation & Running Locally

### 1. Backend Setup
```powershell
cd backend
python -m venv .venv
.\.venv\Scripts\python.exe -m pip install -r requirements.txt
.\.venv\Scripts\python.exe -m uvicorn main:app --reload --port 8000
```

### 2. Frontend Setup
```powershell
cd frontend
npm install
npm run dev
```

Open **http://localhost:5173** in your browser.

---

## Sample Datasets

Sample files are included in `sample_data/`:
- `employee_attendance_sample.csv` (33+ records with missing values, duplicates, invalid numbers/dates, and out-of-range hours)
- `inventory_sample.xlsx` (multi-sheet workbook with negative quantities, missing prices, and statistical anomalies)

You can load them directly from the **Upload Spreadsheet** page using the **Load Attendance Sample (CSV)** or **Load Inventory Sample (XLSX)** buttons.

---

## Testing

Run the backend unit and integration test suite:
```powershell
backend\.venv\Scripts\python.exe -m pytest backend\tests -v
```

---

## Optional API Key Configuration

FlowPilot AI works 100% locally without any external API keys. To optionally configure external LLM keys, copy `.env.example` to `.env` and set `GEMINI_API_KEY` or `OPENAI_API_KEY`.
