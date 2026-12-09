$p = "C:\Users\DHANASHREE\Downloads\AI-Projects-Portfolio\FlowPilot-AI"
Set-Location "$p\backend"
$env:PYTHONUNBUFFERED = "1"
& "$p\.venv\Scripts\python.exe" -m uvicorn main:app --host 127.0.0.1 --port 8001 *>> "$p\backend-out.log"
