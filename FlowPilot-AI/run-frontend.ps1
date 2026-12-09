$p = "C:\Users\DHANASHREE\Downloads\AI-Projects-Portfolio\FlowPilot-AI"
Set-Location "$p\frontend"
& "C:\Program Files\nodejs\node.exe" "C:\Program Files\nodejs\node_modules\npm\bin\npm-cli.js" run dev -- --host 127.0.0.1 --port 5173 *>> "$p\frontend-out.log"
