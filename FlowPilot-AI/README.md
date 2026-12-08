<div align="center">

# ⚙️ FlowPilot AI – Spreadsheet Workflow Assistant

*A full-stack AI workflow automation platform for validating, analyzing, and reporting on operational spreadsheets.*

[![Live Demo](https://img.shields.io/badge/Live%20Demo-Vercel-000000?style=for-the-badge&logo=vercel&logoColor=white)](https://flow-pilot-q2c73v20w-hingnekar28-4708.vercel.app/)
[![GitHub Portfolio](https://img.shields.io/badge/Portfolio-AI--Projects--Portfolio-181717?style=for-the-badge&logo=github)](https://github.com/dhanashreehingnekar28/AI-Projects-Portfolio)

![React](https://img.shields.io/badge/React-20232A?style=flat-square&logo=react&logoColor=61DAFB)
![FastAPI](https://img.shields.io/badge/FastAPI-009688?style=flat-square&logo=fastapi&logoColor=white)
![Scikit-Learn](https://img.shields.io/badge/Scikit--Learn-F7931E?style=flat-square&logo=scikitlearn&logoColor=white)
![SQLite](https://img.shields.io/badge/SQLite-003B57?style=flat-square&logo=sqlite&logoColor=white)

</div>

---

## 🎯 Problem & Approach

- **Problem:** Operational teams rely on manual Excel/CSV checks that miss anomalies, duplicate IDs, and formatting errors.
- **Approach:** Built a 6-stage Python agent pipeline (`SpreadsheetReaderAgent` → `DataValidationAgent` → `ExceptionDetectionAgent` → `IntelligentAnalysisAgent` with Scikit-learn `IsolationForest` → `StatusNoteGenerationAgent` → `ReportGenerationAgent`) with a React + FastAPI dashboard.

## 🧪 What Failed & How It Was Measured

- **What Failed:** Executing untrusted spreadsheet formulas/macros poses security risks; disabled formula execution and enforced strict Pydantic schema validation.
- **Evidence of Checking:** Verified with [`test_flowpilot.py`](./backend/tests/test_flowpilot.py) covering validation rules, anomaly detection, and Excel/PDF report generation.

## 🛡️ Responsible Use

- Role-Based Access Control (`ADMIN`, `OPERATOR`, `REVIEWER`) with JWT authentication and full audit logging.
- Mandatory **Human Approval Center** before any report is approved.

---

## 📬 Connect

- **GitHub:** [@dhanashreehingnekar28](https://github.com/dhanashreehingnekar28)
- **LinkedIn:** [linkedin.com/in/dhanashreehingnekar](https://www.linkedin.com/in/dhanashreehingnekar/)
- **Email:** [hingnekar28@gmail.com](mailto:hingnekar28@gmail.com)
